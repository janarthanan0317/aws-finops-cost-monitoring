$Start = (Get-Date).AddDays(-7).ToString("yyyy-MM-dd")
$End = (Get-Date).ToString("yyyy-MM-dd")

aws ce get-cost-and-usage `
 --time-period Start=$Start,End=$End `
 --granularity DAILY `
 --metrics "UnblendedCost" `
 --group-by Type=DIMENSION,Key=SERVICE `
 > reports\weekly-cost.json

$data = Get-Content reports\weekly-cost.json | ConvertFrom-Json
$total = 0

foreach ($day in $data.ResultsByTime) {
    foreach ($group in $day.Groups) {
        $total += [decimal]$group.Metrics.UnblendedCost.Amount
    }
}

Write-Host "Total cost (last 7 days): $" $total

if ($total -gt 1) {
    Write-Host "WARNING: Cost exceeded threshold"
}
