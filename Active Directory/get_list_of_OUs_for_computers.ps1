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

# Loop through each computer and export the OU into a CSV
foreach ($line in $csv) {
(Get-ADComputer $line.hostname -Properties CanonicalName) | Select-Object CanonicalName | Export-CSV -Append -Path  C:\Temp\computerOUs.csv -NoTypeInformation
}