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

# Prompt for user name and store it in $user
$user = Read-Host -Prompt "Please input the user name"

# Loop through each mailbox and remove 'Full Access' and 'Send As' permissions to the mailbox
foreach ($line in $csv) {
Remove-MailboxPermission -Identity $line.emailAddress -AccessRights FullAccess -Confirm:$false -User $user

Remove-RecipientPermission -Identity $line.emailAddress -AccessRights SendAs -Confirm:$false -Trustee $user
}

# Let the user know this has been completed
Write-Output "This has been completed"

PAUSE