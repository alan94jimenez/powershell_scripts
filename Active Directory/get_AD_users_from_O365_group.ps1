# Prompt user for name of O365 group and store it in a variable
$list = Read-Host -Prompt "Please input the O365 group"

# Get the group members using the variable, and display the respective fields, then store the results into a csv
Get-UnifiedGroup -Identity $list | Get-UnifiedGroupLinks -LinkType Member | Select DisplayName,PrimarySmtpAddress | Export-CSV -Path C:\Temp\"$list".csv -NoTypeInformation

PAUSE