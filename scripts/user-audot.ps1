function Get-UserAudit  {
    # 1. A simulated list of user data ("The Input")
    $UserList = @(
        [PSCustomObject]@{ Name = "Nikunj"; Dept = "IT"; CreatedDate = (Get-Date).AddDays(-45) }
        [PSCustomObject]@{ Name = "Sarah" ; Dept = "HR" ; CreatedDate = (Get-Date).AddDays(-10) }
        [PSCustomObject]@{ Name = "Alex" ; Dept = "IT" ; CreatedDate = (Get-Date).AddDays(-200) }
        [PSCustomObject]@{ Name = "John" ; Dept = "Sales"; CreatedDate = (Get-Date).AddDays(-5) }
    )
    $Results = foreach($User in $UserList) {
        # 2. Filter: Only process IT Department
        if($User.Dept -eq "IT") {
            try {
                # 3. Calculation: Find the difference between Today and CreatedDate
                $TimeSpan = (Get-Date) - $User.CreatedDate
                $AgeInDays = [math]::Round($TimeSpan.TotalDays)

                if($AgeInDays -gt 100){
                    $Age = "Senior"
                }
                else { 
                    $Age = "New Hire"
                }
                

                #4. Create a clean output
                [PSCustomObject]@{
                    EmployeeName = $User.Name
                    Department = $User.Dept
                    AccountAge = "$AgeInDays Days"
                    Status = "Verified"
                    SeniorityLevel = $Age
                }
            }
            catch { 
                Write-Host "Could not calculate age for $($User.Name)"
            }
        }
    }
    # 5. Output to screen and Export to CSV on Dektop
    $Results | Select-Object EmployeeName, Department, AccountAge, SeniorityLevel | Format-Table 
     # Update the path below to your actual username
     $Results | Export-Csv -Path "$Home/Desktop/IT_Audit_Report.csv" -NoTypeInformation
     Write-Host "Report exported to Desktop!" -ForegroundColor DarkMagenta
}

# Run the function
Get-UserAudit
