# 1. Simulated list of users and their MFA status

$Identities = @(
@{ Name = "User1" ; MFA_Status = "Enabled" }
@{ Name = "User2" ; MFA_Status = "Disabled" } 
@{ Name = "User3" ; MFA_Status = "Enabled" }
@{ Name = "User4" ; MFA_Status = "PEnding" }
)

Write-Host "------- MFA COMPLIANCE AUDIT ------" -ForegroundColor Cyan
foreach($User in $Identities){
	switch ($User.MFA_Status){
		"Enabled"{
			Write-Host "[PASS] $($User.Name): MFA is active." -Foregroundcolor Green
			}
		"Disabled"{
			Write-Host "[FAIL] $($User.Name): MFA IS MISSING! Sending Alert..." -ForegroundColor Red
			}
		"Pending"{
			Write-Host "[WARN] $($User.Name): MFA setup is incomplete." -Foregroundcolor Yellow
			}
}
}
