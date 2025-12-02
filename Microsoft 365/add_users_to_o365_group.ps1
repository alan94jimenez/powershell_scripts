# Connect to Office 365
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange -ConnectionUri https://outlook.office365.com/powershell-liveid/ -Credential $UserCredential -Authentication Basic -AllowRedirection
Import-PSSession $Session

# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import CSV
$csv = Import-Csv $FileBrowser.FileName

# Have user set group variable
$group = Read-Host -Prompt "Please input the group"

# Loop through the users in the CSV and add them to the O365 group
foreach ($line in $csv) {
Add-UnifiedGroupLinks -Identity $group -LinkType Members -Links $line.emailAddress
}

PAUSE