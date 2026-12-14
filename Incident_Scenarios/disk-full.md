# Disk Full Incident

## Investigation

```powershell
Get-PSDrive
Get-ChildItem C:\ -Recurse
```

## Root Cause

Old log files consuming disk space.

## Resolution

Deleted unnecessary files.