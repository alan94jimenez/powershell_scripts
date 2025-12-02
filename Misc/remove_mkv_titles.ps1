# Inform user to select the mkvtoolsnix folder
[System.Windows.MessageBox]::Show('Select your mkvtoolsnix folder')

# Ability to select folder
$mkvtoolsnixPath = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{
    SelectedPath = 'C:\’
}

[void]$mkvtoolsnixPath.ShowDialog()
$mkvtoolsnixPath

# Store the path of the .exe in a variable
$mkv = $mkvtoolsnixPath.SelectedPath + "\mkvpropedit.exe"

# Inform user to select the folder with mkv files
[System.Windows.MessageBox]::Show('Select folder containing .mkv files')

# Ability to select folder
Add-Type -AssemblyName System.Windows.Forms
$FolderBrowser = New-Object System.Windows.Forms.FolderBrowserDialog -Property @{
    SelectedPath = 'C:\’
}
 
[void]$FolderBrowser.ShowDialog()
$FolderBrowser

# Set the location of the folder
Set-Location -Path $FolderBrowser

# A loop to get each file and remove the title property
$files = Get-ChildItem $FolderBrowser.SelectedPath
foreach ($file in $files) {
& $mkv $file --edit info --set "title="
}

PAUSE