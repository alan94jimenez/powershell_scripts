# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import Csv
$csv = Import-Csv $FileBrowser.FileName 

# Retrieve the list of users in a group for each group listed in the csv, display the respective fields, then export to csv
foreach ($line in $csv) {
Get-ADGroupMember -Identity $line.list | Get-ADUser -Properties Mail | Select-Object Name,Mail | Export-CSV -Path  C:\Temp\"$line".csv -NoTypeInformation
}

PAUSE