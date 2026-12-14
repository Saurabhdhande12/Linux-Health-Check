# Service Down Incident

## Investigation

```powershell
Get-Service
```

## Root Cause

Service stopped unexpectedly.

## Resolution

```powershell
Start-Service ServiceName
```