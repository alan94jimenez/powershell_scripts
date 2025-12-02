# Connect to Office 365
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange -ConnectionUri https://outlook.office365.com/powershell-liveid/ -Credential $UserCredential -Authentication Basic -AllowRedirection
Import-PSSession $Session

# Have user set calendar variable
$calendar = Read-Host -Prompt "Whose calendar would you like to share?"

# Have user set delegate variable
$delegate =  Read-Host -Prompt "Which user will be a delegate?"

# Loop through and add full access and Send As permissions to the mailbox
Add-MailboxFolderPermission -Identity $calendar -User $delegate -AccessRights Editor

PAUSE