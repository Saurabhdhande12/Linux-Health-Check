Write-Host "================================="
Write-Host "NETWORK HEALTH CHECK"
Write-Host "================================="

Write-Host "`nHostname:"
hostname

Write-Host "`nIP Configuration:"
ipconfig

Write-Host "`nDefault Gateway & Routes:"
route print

Write-Host "`nDNS Servers:"
Get-DnsClientServerAddress

Write-Host "`nListening Ports:"
Get-NetTCPConnection -State Listen |
Select-Object LocalAddress, LocalPort

Write-Host "`nActive Connections:"
Get-NetTCPConnection |
Select-Object LocalAddress,
LocalPort,
RemoteAddress,
RemotePort

Write-Host "`nNetwork Adapters:"
Get-NetAdapter

Write-Host "`nInternet Connectivity:"
Test-NetConnection google.com

Write-Host "`nDNS Lookup:"
Resolve-DnsName google.com

Write-Host "`nNetwork Check Completed"