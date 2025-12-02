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

# Have user set mailbox variable
$mailbox = Read-Host -Prompt "Please input the mailbox"

# Loop through and remove 'Full Access' and 'Send As' permissions from each user for the mailbox
foreach ($line in $csv) {
Remove-MailboxPermission -Identity $mailbox -AccessRights FullAccess -Confirm:$false -User $line.emailAddress

Remove-RecipientPermission -Identity $mailbox -AccessRights SendAs -Confirm:$false -Trustee $line.emailAddress
}

PAUSE