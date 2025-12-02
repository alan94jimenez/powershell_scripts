
# Prompt user for name of distribution list and store it in a variable
$list = Read-Host -Prompt "Please input the AD group"

# Get the group members using the variable, and display the respective fields, then store the results into a csv
Get-ADGroupMember -Identity $list | Get-ADUser -Properties Mail, Department, samAccountName | Where { $_.Enabled -eq $True} | Select-Object Name, Mail, Department, samAccountName | Export-CSV -Path C:\Temp\"$list".csv -NoTypeInformation

PAUSE