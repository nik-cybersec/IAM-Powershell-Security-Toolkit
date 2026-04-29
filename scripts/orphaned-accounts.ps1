# 1. Simulated Data (Disabled users still in sensitive groups)
$UserReport = @(
    [PSCustomObject]@{ SamAccName = "jdoe"; Enabled = $false ; Groups = "Doamin Admins, Finance"}
    [PSCustomObject]@{ SamAccName = "nshah" ; Enabled = $true; Groups = "IT-Ops"    }
    [PSCustomObject]@{ SamAccName = "amurphy" ; Enabled =$false ; Groups = "VPN-Users, Remote-Desktop" }

)

Write-Host "        ---- SEARCHING FOR ORPHANED PERSMISSIONS ---- " -ForegroundColor Yellow

$RemediationList = foreach ($User in $UserReport) {
    # Logic : If Account is disabled and has group membership
    if($User.Enabled -eq $false -and $User.Groups -ne ""){
        Write-Host "[ALERT] Disabled User $($User.SamAccName) stil has access to: $($User.Groups)" -ForegroundColor Red

        #create a 'To-Do' object for the security team
        [PSCustomObject]@{
            Identity = $User.SamAccName
            Action = "Remove-All-Groups"
            Priority = "High"
        }
    }

}

# Export the cleanup list to your Kali Desktop
$RemediationList | Export-Csv -Path "$HOME/Desktop/Cleanup_Task.csv"