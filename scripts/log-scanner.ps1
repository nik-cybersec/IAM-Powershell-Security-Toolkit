# 1. Create a fake log file
$LogFile = "$HOME/powershell-scripts/security.log"
@"
2026-04-02 10:00:01 - SUCCESS - User: Nikunj
2026-04-02 10:00:22 - FAILED - User: Anonymous
2026-04-02 10:10:45 - SUCCESS - User: Alex
2026-04-02 10:15:10 - FAILED - User: Guest123
"@ | Out-File $LogFile


# 2. Scan the file for the word "FAILED"
$Alerts = Get-Content $LogFile | Select-String "FAILED"


# 3. Logic to handle the alerts
if ($Alerts) {
    Write-Host "CRITICAL: Found $($Alerts.Count) failed login attempts!" -ForegroundColor Red
    foreach($Entry in $Alerts) {
        Write-Host "Alert Detail: $Entry" -ForegroundColor Gray

    }
}
    else {
        Write-Host "System Secure: No failures detected." -ForegroundColor Green
    }
