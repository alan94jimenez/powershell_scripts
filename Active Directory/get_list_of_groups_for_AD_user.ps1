# Prompt to see what user they would like data for
$user = Read-Host -Prompt "Which user are you looking for?"

# Get a list of all the groups the user has access to and export it to a csv
Get-ADPrincipalGroupMembership $user | select name | Select-Object $user,Name | Export-CSV -Path  C:\Temp\$user.groups.csv -NoTypeInformation

PAUSE