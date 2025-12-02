# Get a list of every AD user in the domain, and store it in a csv
Get-ADUser -Filter 'Company -like "*"' | Where { $_.Enabled -eq $True} | Get-ADUser -Properties SamAccountName | Select-Object SamAccountName | Export-CSV -Path  C:\Temp\allUsers.csv -NoTypeInformation

PAUSE