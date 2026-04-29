# 1. Simulated Data: USer list with Role and LastLoginDays
$Users = @(
	[PSCustomObject]  @{ Identity = "nikunj_admin"; Role = "Global Admin" ; LastLoginDays = 2 }
	[PSCustomObject]  @{ Identity = "sara_dev" ; Role = "User" ; LastLoginDays = 5 }
	[PSCustomObject]  @{ Identity = "backup_svc" ; Role = "Global Admin" ; LastLoginDays = 95 }
	[PSCustomObject]  @{ Identity = "temp_auditor" ; Role = "Seccurity Reader" ; LastLoginDays = 40 }
)

Write-Host "`n ----- SCANNING PRIVILEGED IDENTITIES -----" -ForegroundColor Cyan
Write-Host "Policy: Global Admins inactive > 90 days must be flagged `n" -ForegroundColor Gray

$FlaggedForReview = foreach ($User in $Users){
#Logic: Target only high-privileged roles
if($User.Role -eq "Global Admin"){
	if($User.LastLoginDays -gt 90){
		#CRITICAL: High access and inactive
		Write-Host "[CRITICAL] $($User.Identity) is a STALE ADMIN ($($User.LastLoginDays) days inactive!)" -ForegroundColor Red
		#Add to our remediation list
		[PSCustomObject]  @{
			Account = $User.Identity
			Risk = "Critical: Stale Admin"
			Action = "   Revoke Permission Immediately"
		}
	}
	else {
		# High access but active
		Write-Host "[OK] $($User.Identity) is an active Admin." -ForegroundColor Green
		}
	}
}

# 2. Summary Output
if($null -ne $FlaggedForReview){
Write-Host "`nGenerating Remediation Report..." -ForegroundColor Yellow
$FlaggedForReview | Format-Table -AutoSize
 
} else {
Write-Host "`nNo critical risks detected in this scan." -ForegroundColor Green
}
