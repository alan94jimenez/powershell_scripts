# Connect to Office 365
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange -ConnectionUri https://outlook.office365.com/powershell-liveid/ -Credential $UserCredential -Authentication Basic -AllowRedirection
Import-PSSession $Session

# Have user set mailbox variable
$mailbox = Read-Host -Prompt "Please input the mailbox"

# Start archiving for the mailbox that was given
Start-ManagedFolderAssistant -identity $mailbox

PAUSE