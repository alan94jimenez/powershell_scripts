# Add forms     
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import Csv
$csv = Import-Csv $FileBrowser.FileName

# Get the list of groups of the first entry in the csv, and use it as a baseline to compare
$masterList = get-adprincipalgroupmembership -Identity $csv[0].users | Select-Object name


# Loop through each user in the CSV
foreach ($user in $csv){
    # Compare the next user to the $masterList showing only the groups they both have in common, then store the data in $nextList
    $nextList = @(Compare-Object -IncludeEqual -ExcludeDifferent ($masterlist) (get-adprincipalgroupmembership -Identity $user.users) -property ‘name’)

    # Update $masterList with the data from $nextList so it can be compared to the next user
    $masterlist = $nextList
}

# Display the final comparison
$masterList

PAUSE