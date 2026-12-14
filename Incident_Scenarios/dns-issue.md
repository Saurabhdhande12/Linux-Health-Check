# DNS Down Incident

## Alert

Users unable to access websites.

## Investigation

```powershell
ping 8.8.8.8
Resolve-DnsName google.com
```

## Root Cause

DNS server unavailable.

## Resolution

Configured alternate DNS server.