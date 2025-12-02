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
    $displayName = $line.displayName
    Get-ADUser -Filter "DisplayName -eq '$displayName'" | Select-Object SamAccountName, Name | Export-CSV -Append -Path C:\Temp\usernames.csv  -NoTypeInformation
     }
     Catch{
     $line.displayName | Add-Content -Path C:\Temp\erroredOut.csv
     }
}