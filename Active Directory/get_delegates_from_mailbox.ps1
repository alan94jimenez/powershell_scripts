# Connect to Office 365
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange -ConnectionUri https://outlook.office365.com/powershell-liveid/ -Credential $UserCredential -Authentication Basic -AllowRedirection
Import-PSSession $Session

# Prompt for the user name 
$mailbox = Read-Host -Prompt "Please input the email address"

Get-Mailbox -Identity $mailbox| Get-MailboxPermission | Where {$_.AccessRights -contains "FullAccess"} | 
Select Identity, User, AccessRights | Export-Csv -Append -Path  C:\Temp\FullAccess.csv -NoTypeInformation

Get-Mailbox -Identity $mailbox | Get-RecipientPermission | Where {$_.AccessRights -eq "SendAs" } | 
Select Identity, AccessRights, Trustee | Export-Csv -Append -Path  C:\Temp\SendAs.csv -NoTypeInformation

Get-Mailbox -Identity $mailbox | Where {$_.GrantSendOnBehalfTo -ne ""} | Select Identity, GrantSendOnBehalfTo | Export-Csv -Append -Path  C:\Temp\SendOnBehalf.csv -NoTypeInformation