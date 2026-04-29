$RawNames = "Nikunj Shah", "John Doe", " sara Conor", "ALEX Murphy"

$CorporateEmails = foreach($Name in $RawNames){

    #1. Clean up whitespace and make lowercase
    $CleanName = $Name.Trim().ToLower()

    # 2. Split the name into first and last 
    $SplitName = $CleanName -split " "
    $FirstName = $SplitName[0]
    $LastName = $SplitName[1]

    # 3. Create initial first letter of first name + last name
     $Initial = $FirstName.Substring(0,1)
     $Email = "$Initial$Lastname@apex37.onmicrosoft.com"
    
    
    
    
    # 4. Create the object for a report
    [PSCustomObject]@{
        OriginalName = $Name
        CleanedEmail = $Email
        Status = "Provisioned"
    }
}

# Display the final list
$CorporateEmails | Format-Table -AutoSize