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

# Prompt for the user name 
$user = Read-Host -Prompt "Please input the user name"

# Loop through and add "Full Access" and "Send As" permissions to the mailbox
foreach ($line in $csv) {
Add-MailboxPermission -Identity $line.emailAddress -AccessRights FullAccess -InheritanceType All -AutoMapping:$true -User $user

Add-RecipientPermission -Identity $line.emailAddress -AccessRights SendAs -Confirm:$false -Trustee $user
}

PAUSE