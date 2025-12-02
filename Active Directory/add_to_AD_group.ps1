# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import CSV
$csv = Import-Csv $FileBrowser.FileName

# Let the user know that the csv was imported
Write-Host -Object "CSV imported..."

# Prompt user for the group name and store it in a variable
$groupID = Read-Host -Prompt "Please input the group name"

# Add the users to the AD group and ignore any errors
Add-ADGroupMember -Identity $groupID -Members $csv.emailAddress -ErrorAction Ignore

PAUSE