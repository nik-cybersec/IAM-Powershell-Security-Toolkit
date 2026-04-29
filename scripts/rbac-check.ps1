# 1. Define the hash table ("Database" of roles)
$JobTitle = @{
    "ID001" = "Cloud Architect"
    "ID002" = "Security Analyst"
    "ID003" = "IAM Engineer"
}

# 2. List of the users attempting to access the system
$UsersToVerify = "ID001", "ID002","ID003","ID004","ID005"

Write-Host "`n--- STARTING IDENTITY ACCESS CHECK ---`n" -ForegroundColor Cyan

foreach($ID in $UsersToVerify){
    #check if the ID exists in our "Database"
    if($JobTitle.ContainsKey($ID)){

        #retrieve the role assigned to that ID

        $Role = $JobTitle[$ID]
        Write-Host "[SUCCESS] User $ID identified as: $Role" -ForegroundColor Green
    }
        else{
            # ID is not in the hash table
            Write-Host "[DENIED] User $ID has no assigned role. Blocking access."


        }
    
}
Write-Host "`n--- AUDIT COMPLETE ---" -ForegroundColor Cyan