Write-Host "================================="
Write-Host " Windows Health Check Report "
Write-Host "================================="

Write-Host ""
Write-Host "Hostname:"
hostname

Write-Host ""
Write-Host "Date:"
Get-Date

Write-Host ""
Write-Host "System Uptime:"

$os = Get-CimInstance Win32_OperatingSystem
$uptime = (Get-Date) - $os.LastBootUpTime
$uptime

Write-Host ""
Write-Host "Memory Usage:"

Get-CimInstance Win32_OperatingSystem |
Select-Object @{
    Name="Total RAM(GB)"
    Expression={[math]::Round($_.TotalVisibleMemorySize/1MB,2)}
}, @{
    Name="Free RAM(GB)"
    Expression={[math]::Round($_.FreePhysicalMemory/1MB,2)}
}

Write-Host ""
Write-Host "Disk Usage:"

Get-PSDrive -PSProvider FileSystem

Write-Host ""
Write-Host "Top CPU Processes:"

Get-Process |
Sort-Object CPU -Descending |
Select-Object -First 10 Name,Id,CPU

Write-Host ""
Write-Host "Top Memory Processes:"

Get-Process |
Sort-Object WorkingSet -Descending |
Select-Object -First 10 Name,Id,
@{Name="Memory(MB)";
Expression={[math]::Round($_.WorkingSet/1MB,2)}}

Write-Host ""
Write-Host "Listening Ports:"

Get-NetTCPConnection -State Listen |
Select-Object LocalAddress,LocalPort

Write-Host ""
Write-Host "Stopped Services:"

Get-Service |
Where-Object {$_.Status -eq "Stopped"} |
Select-Object -First 10

Write-Host ""
Write-Host "Health Check Completed"