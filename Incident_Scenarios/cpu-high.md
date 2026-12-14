# High CPU Incident

## Alert

CPU above 90%

## Commands Used

```powershell
Get-Process | Sort CPU -Descending
```

## Root Cause

Google Chrome consuming excessive CPU.

## Resolution

Closed unnecessary browser tabs.