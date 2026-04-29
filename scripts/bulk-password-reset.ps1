# Scenario: After a security breach, you are ordered to generate new temporary passwords for a specific department and force them to change it at next login.


$TargetDept = "Sales"
$Employees = @(
    [PSCustomobject]@{ Name = "Mike" ; Dept = "Sales" ; Email = "mike@co.com" }
    [PSCustomObject]@{ Name = "Sara" ; Dept = "IT" ; Email = "sara@co.com" }
    [PSCustomObject]@{ Name = "Pete" ; Dept = "Sales" ; Email = "pete@co.com" }
)
Write-Host "----- GENERATING EMERGENCY TEMP PASSWORDS -----" -ForegroundColor Magenta
foreach($Emp in $Employees){
    if($Emp.Dept -eq $TargetDept) {
        
        # Generate a random 12-character password
        $TempPass = -join ((65..90) + (97..122) + (48..57) | Get-Random -Count 12 | ForEach-Object{[char]$_})

        Write-Host "USER: $($Emp.Name)" -ForegroundColor White
        Write-Host "Action: ForcePasswordChangeOnLogon = True"  -ForegroundColor Gray
        Write-Host "Temp Password: $TempPass" -ForegroundColor Cyan
        Write-Host "------------------------------------------------------"
    }
}
    

