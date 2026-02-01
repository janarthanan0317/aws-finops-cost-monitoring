$json = Get-Content reports\weekly-cost.json | ConvertFrom-Json
$rows = @()

foreach ($day in $json.ResultsByTime) {
    foreach ($group in $day.Groups) {
        $rows += [PSCustomObject]@{
            Date    = $day.TimePeriod.Start
            Service = $group.Keys[0]
            CostUSD = [decimal]$group.Metrics.UnblendedCost.Amount
        }
    }
}

$rows | Export-Csv reports\weekly-cost.csv -NoTypeInformation
