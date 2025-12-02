# Connect to Office 365
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange -ConnectionUri https://outlook.office365.com/powershell-liveid/ -Credential $UserCredential -Authentication Basic -AllowRedirection
Import-PSSession $Session

# Prompt user for the mailbox and store it in $mailbox
$mailbox = Read-Host -Prompt "Please input the mailbox"

# Get a list of the users who have access to the mailbox, display their access, and export data to a csv
Get-Mailbox -RecipientTypeDetails SharedMailbox -Identity $mailbox -ResultSize:Unlimited | Get-MailboxPermission | select user,accessrights | where { ($_.User -like '*@*')   } | Export-CSV -Path c:\Temp\"$mailbox".csv -NoTypeInformation

PAUSE