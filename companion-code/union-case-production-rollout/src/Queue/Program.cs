using System.Text;
using System.Text.Json;
using Contracts;
using Contracts.Dto;
using RabbitMQ.Client;
using RabbitMQ.Client.Events;
using U = Contracts.Unions;
using C = Contracts.Closed;
using T = Contracts.Tagged;

// Scenario 5: a v2 producer publishes to a queue that a v1 consumer reads.
//   publish <uri> <queue>                 v2 build: publish every sample of every kind
//   consume <uri> <queue> <ack mode>      v1 build: process until the queue is idle, then report
// Ack modes:
//   nack-requeue  manual ack; on failure BasicNack(requeue: true)
//   auto-ack      autoAck: true; the broker forgets the message on delivery
//
// Queue settings (declared identically by both sides):
//   x-queue-type quorum, x-delivery-limit 2,
//   x-dead-letter-exchange "" and x-dead-letter-routing-key "<queue>.dlq"
JsonSerializerOptions web = JsonSerializerOptions.Web;
string mode = args[0];
ConnectionFactory factory = new() { Uri = new Uri(args[1]) };
string queue = args[2];
string deadLetters = $"{queue}.dlq";

await using IConnection connection = await factory.CreateConnectionAsync();
await using IChannel channel = await connection.CreateChannelAsync();
await channel.QueueDeclareAsync(deadLetters, durable: true, exclusive: false, autoDelete: false,
    arguments: new Dictionary<string, object?> { ["x-queue-type"] = "quorum" });
await channel.QueueDeclareAsync(queue, durable: true, exclusive: false, autoDelete: false, arguments: new Dictionary<string, object?>
{
    ["x-queue-type"] = "quorum",
    ["x-delivery-limit"] = 2,
    ["x-dead-letter-exchange"] = "",
    ["x-dead-letter-routing-key"] = deadLetters,
});

if (mode == "publish")
{
    Console.WriteLine($"publisher ContractVersion={Samples.ContractVersion}");
    foreach ((string kind, string label, Func<string> json) in Messages())
    {
        string body;
        try
        {
            body = json();
        }
        catch (Exception e)
        {
            Console.WriteLine($"{kind,-7} | {label,-12} | NOT PUBLISHED, THROWS {e.GetType().Name}: {Report.OneLine(e.Message)}");
            continue;
        }
        BasicProperties props = new() { Persistent = true, Headers = new Dictionary<string, object?> { ["kind"] = kind, ["label"] = label } };
        await channel.BasicPublishAsync("", queue, mandatory: false, props, Encoding.UTF8.GetBytes(body));
        Console.WriteLine($"{kind,-7} | {label,-12} | published {body}");
    }
}
else if (mode == "consume")
{
    string ackMode = args[3];
    bool autoAck = ackMode == "auto-ack";
    Console.WriteLine($"consumer ContractVersion={Samples.ContractVersion}, ack mode={ackMode}");
    DateTime lastActivity = DateTime.UtcNow;
    AsyncEventingBasicConsumer consumer = new(channel);
    consumer.ReceivedAsync += async (_, ea) =>
    {
        lastActivity = DateTime.UtcNow;
        string kind = Header(ea.BasicProperties, "kind");
        string label = Header(ea.BasicProperties, "label");
        string deliveryCount = ea.BasicProperties.Headers?.TryGetValue("x-delivery-count", out object? n) == true ? $"{n}" : "0";
        string body = Encoding.UTF8.GetString(ea.Body.Span);
        string prefix = $"{kind,-7} | {label,-12} | redelivered={ea.Redelivered}, x-delivery-count={deliveryCount}";
        try
        {
            string result = Process(kind, body);
            Console.WriteLine($"{prefix} | handled: {result}");
            if (!autoAck)
            {
                await channel.BasicAckAsync(ea.DeliveryTag, multiple: false);
            }
        }
        catch (Exception e)
        {
            Console.WriteLine($"{prefix} | FAILED {e.GetType().Name}: {Report.OneLine(e.Message)}");
            if (!autoAck)
            {
                await channel.BasicNackAsync(ea.DeliveryTag, multiple: false, requeue: true);
            }
        }
    };
    await channel.BasicConsumeAsync(queue, autoAck, consumer);
    while (DateTime.UtcNow - lastActivity < TimeSpan.FromSeconds(3))
    {
        await Task.Delay(250);
    }
    await channel.BasicCancelAsync(consumer.ConsumerTags.Single());

    QueueDeclareOk remaining = await channel.QueueDeclarePassiveAsync(queue);
    Console.WriteLine($"left in {queue}: {remaining.MessageCount}");
    QueueDeclareOk dead = await channel.QueueDeclarePassiveAsync(deadLetters);
    Console.WriteLine($"in {deadLetters}: {dead.MessageCount}");
    while (await channel.BasicGetAsync(deadLetters, autoAck: true) is BasicGetResult message)
    {
        Console.WriteLine($"  dead-lettered: {Header(message.BasicProperties, "kind")} {Header(message.BasicProperties, "label")}");
    }
}

// Deserialize, then run the v1 consumer's switch expression. Any exception fails the message.
string Process(string kind, string body) => kind switch
{
    "union" => UnionHandlers.SwitchExpression(JsonSerializer.Deserialize<U.Decision>(body, web)),
    "closed" => ClosedHandlers.SwitchExpression(JsonSerializer.Deserialize<C.Outcome>(body, web)!),
    "dto" => DtoHandlers.StrictSwitch(JsonSerializer.Deserialize<DecisionDto>(body, web)!),
    "open" => OpenHandlers.SwitchExpression(JsonSerializer.Deserialize<T.OpenDecision>(body, web)),
    _ => throw new ArgumentOutOfRangeException(nameof(kind)),
};

IEnumerable<(string Kind, string Label, Func<string> Json)> Messages()
{
    foreach ((string label, U.Decision value) in Samples.Decisions())
    {
        yield return ("union", label, () => JsonSerializer.Serialize(value, web));
    }
    foreach ((string label, C.Outcome value) in Samples.Outcomes())
    {
        yield return ("closed", label, () => JsonSerializer.Serialize(value, web));
    }
    foreach ((string label, U.Decision value) in Samples.Decisions())
    {
        yield return ("dto", label, () => JsonSerializer.Serialize(DecisionMapper.ToDto(value), web));
    }
    foreach ((string label, T.OpenDecision value) in Samples.OpenDecisions())
    {
        yield return ("open", label, () => JsonSerializer.Serialize(value, web));
    }
}

static string Header(IReadOnlyBasicProperties props, string name) =>
    props.Headers?.TryGetValue(name, out object? value) == true && value is byte[] bytes ? Encoding.UTF8.GetString(bytes) : "?";
