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

# Import Csv
$csv = Import-Csv $FileBrowser.FileName

# Have user set distribution list variable
$distList = Read-Host -Prompt "Please input the distribution list"

# Loop through and each user to the distribution list
foreach ($line in $csv) {

Add-DistributionGroupMember -Identity $distList -Member $line.emailAddress
}

PAUSE