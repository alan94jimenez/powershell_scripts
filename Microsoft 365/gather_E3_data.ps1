# Declare variables to set the date and sku
$CurrentDate = Get-Date
$CurrentDate = $CurrentDate.ToString('dd-MM-yyyy_hh-mm')
$sku = "ENTERPRISEPACK"

# Log into Azure AD
Connect-AzureAD 

# Declare variables for E3 and the plans included
$e3 = Get-AzureADSubscribedSku | ? {$_.SkuPartNumber -like "*$sku*"} | select -expand SkuPartnumber
$planE3 = Get-AzureADSubscribedSku | ? {$_.SkuPartNumber -like "*$sku*"} | select -expand Serviceplans | select -expand ServicePlanId

# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import Csv
$csv = Import-Csv $FileBrowser.FileName

# Declare variable for the report
$report = @()

# for loop to loop through every user in the csv
foreach ($line in $csv)
{

    $userName = $line.emailAddress
    $user = Get-AzureADUser -ObjectId $userName
    $upn = $user.UserPrincipalName
    $plans = $user | select -expand AssignedPlans
    $plans1 = foreach ($p in $planE3){ $plans | ? {$_.ServicePlanId -like "*$p*"} }

    if ($?)
    {
    foreach ($plan in $plans1)
    {
            $when = $plan | select -expand AssignedTimeStamp
            $service = $plan.Service
            $servicePlanId = $plan.ServicePlanId
            $report += New-Object psobject -Property @{UserPrincipalName = $upn; AssignedTimestamp = $when; `
            Service = $service; SkuPartnumber = $e3; ServicePlanId = $servicePlanId}            
    }
    }
}

# Select the variables desired to be in report and save to a csv
$report | select UserPrincipalName,AssignedTimestamp,SkuPartnumber, Service, ServicePlanId| Export-CSV C:\temp\licences_$CurrentDate.csv –noType -Encoding:UTF8 -Delimiter ";"

PAUSE