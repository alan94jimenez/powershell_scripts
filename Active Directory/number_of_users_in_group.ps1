# Add forms 	
Add-Type -AssemblyName System.Windows.Forms

# Initialize an object for getting the file
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog 

# Show dialog
$FileBrowser.ShowDialog()

# Import Csv
$csv = Import-Csv $FileBrowser.FileName

# Prompt for name of the group and store it in a variable
$groupName = Read-Host -Prompt "Group Name to compare: "

# Define the counter. 
$count = 0
$notInGroup = @()


# Loop through each user in the CSV
foreach ($user in $csv){


    # Get group membership
    $membership = Get-ADPrincipalGroupMembership $user.username | Select-Object name
    
    # If the membership has the group, incrament the counter. 
    if($membership.name -icontains $groupName){
        $count++
    }else {
        $notInGroup += $user.username

    }
}

Write-Host "Users with group: $count`nThe total number of users in list is: $($csv.Length)`nUsers without Group: $notInGroup"

PAUSE