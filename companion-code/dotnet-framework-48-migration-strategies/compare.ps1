# Parallel run for read-only requests: ask both apps, compare the raw bodies.
param(
    [string]$Legacy = "http://localhost:5080",
    [string]$Modern = "http://localhost:8080"
)

$requests = "sku=ABC&quantity=3&unitPrice=0.1",
            "sku=XYZ&quantity=2&unitPrice=10",
            "sku=BIG&quantity=1000000&unitPrice=1234.567"
$differences = 0

foreach ($query in $requests) {
    $old = (Invoke-WebRequest "$Legacy/Quote/Get?$query" -UseBasicParsing).Content
    $new = (Invoke-WebRequest "$Modern/Quote/Get?$query" -UseBasicParsing).Content

    if ($old -ceq $new) {
        "MATCH $query"
    } else {
        $differences++
        "DIFF  $query"
        "  legacy: $old"
        "  modern: $new"
    }
}

"$differences of $($requests.Count) requests differ"
