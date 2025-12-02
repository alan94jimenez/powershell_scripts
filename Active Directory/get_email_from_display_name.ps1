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
    Get-ADUser Get-ADUser -Filter "Displayname -eq '$line.displayName'" |Select-Object -ExpandProperty 'SamAccountName', 'Name', 'Email' | Export-CSV -Append -Path C:\Temp\userEmailAddresses.csv  -NoTypeInformation
     }
     Catch{
     $line.emailAddress | Add-Content -Path C:\Temp\erroredOut.csv
     }
}