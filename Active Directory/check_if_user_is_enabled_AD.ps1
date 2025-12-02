# Connect to AD
Import-Module ActiveDirectory
 
# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import Csv
$csv = Import-Csv $FileBrowser.FileName

# Loop through and check if the user is enabled/disabled in Active Directory and append to respective csv
foreach ($line in $csv) {
    Try{
    Get-ADUser -Identity $line.emailAddress -Properties samAccountName, Name, Department, Manager, Title, Company, Country, City  | Where { $_.Enabled -eq $True}  | Select-Object samAccountName, Name, Department, @{n='Manager';e={(Get-ADUser $_.manager).name}}, Title, Company, Country, City | Export-CSV -Append -Path C:\Temp\enabledUsers.csv  -NoTypeInformation

    Get-ADUser -Identity $line.emailAddress -Properties samAccountName, Name, Department, Manager, Title, Company, Country, City  | Where { $_.Enabled -eq $False} | Select-Object samAccountName, Name, Department, @{n='Manager';e={(Get-ADUser $_.manager).name}}, Title, Company, Country, City | Export-CSV -Append -Path C:\Temp\disabledUsers.csv -NoTypeInformation
     }
     Catch{
     $line.emailAddress | Add-Content -Path C:\Temp\disabledUsers.csv
     }
}