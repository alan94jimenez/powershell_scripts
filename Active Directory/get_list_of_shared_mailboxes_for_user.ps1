# Connect to Office 365
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange -ConnectionUri https://outlook.office365.com/powershell-liveid/ -Credential $UserCredential -Authentication Basic -AllowRedirection
Import-PSSession $Session

# Prompt for username
$user = Read-Host -Prompt "Which user are you looking for?"

# Show a list of all the mailboxes the user has 'Full Access' to
Write-Output "This is a list of mailboxes the user has 'Full Access' to: "

# Retrieve the list of the mailboxes with 'Full Access' and format the data
$userMailboxes = Get-Mailbox -ResultSize Unlimited | Get-MailboxPermission -User $user 
$userMailboxes | Format-Table -AutoSize Identity 
 
# Show a list of all the mailboxes the user has 'Send As' access to
Write-Output "This is a list of mailboxes the user has 'Send As' access to: "

# Retrieve the list of the mailboxes with 'Full Access' and format the data
Get-Mailbox -ResultSize Unlimited | Get-RecipientPermission -Trustee $user | Format-Table -AutoSize Identity