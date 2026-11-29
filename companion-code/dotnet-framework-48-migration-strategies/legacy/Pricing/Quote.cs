using System.Runtime.Serialization;

namespace Pricing
{
    [DataContract]
    public class Quote
    {
        [DataMember] public string Reference { get; set; }
        [DataMember] public double Total { get; set; }
    }
}
