<#
.SYNOPSIS
    Proactive IAM User Offboarding Script.
.DESCRIPTION
    1. Disables user account.
    2. Revokes OAuth2 sessions.
    3. Removes user from all groups (excluding specific required groups).
    4. Logs actions to a file.
#>

function Offboard-IAMUser {
    param(
        [Parameter(Mandatory=$true)]
        [string]$UserPrincipalName
    )

    $logFile = "C:\Temp\OffboardingLog.txt"
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    try {
        # 1. Connect to Graph (Assume already connected for this example)
        # 2. Get User Object
        $user = Get-MgUser -UserId $UserPrincipalName

        # 3. Disable User
        Update-MgUser -UserId $user.Id -AccountEnabled $false
        "$timestamp : $UserPrincipalName DISABLED." | Out-File -FilePath $logFile -Append

        # 4. Revoke Sessions
        Revoke-MgUserSignInSession -UserId $user.Id
        "$timestamp : Sessions revoked for $UserPrincipalName." | Out-File -FilePath $logFile -Append

        # 5. Remove from Groups (Except specific ones)
        $groups = Get-MgUserMemberOf -UserId $user.Id
        foreach ($group in $groups) {
            # Logic: Do not remove from 'All Users' or 'Security Admins'
            if ($group.DisplayName -ne "All Users" -and $group.DisplayName -ne "Security Admins") {
                Remove-MgGroupMemberByRef -GroupId $group.Id -DirectoryObjectId $user.Id
                "$timestamp : Removed $UserPrincipalName from Group: $($group.DisplayName)." | Out-File -FilePath $logFile -Append
            }
        }
    }
    catch {
        "$timestamp : ERROR offboarding $UserPrincipalName : $_" | Out-File -FilePath $logFile -Append
    }
}

# --- To Run the Script ---
# Offboard-IAMUser -UserPrincipalName "john.doe@yourtenant.com"
