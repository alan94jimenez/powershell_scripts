# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import Csv
$csv = Import-Csv $FileBrowser.FileName


# Prompt user for the name of the AD group and store it in $group
$group = Read-Host -Prompt "What is the name of the group?"

# Loop through each user in the csv and remove them from the group
foreach ($line in $csv){
   Remove-ADGroupMember -Identity $group -Members $line.emailAddress -Confirm:$false
}

PAUSE