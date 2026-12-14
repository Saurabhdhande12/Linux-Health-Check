# Application Unreachable

## Investigation

```powershell
Get-NetTCPConnection -State Listen
Get-Service
```

## Root Cause

Application not listening on expected port.

## Resolution

Restarted application.