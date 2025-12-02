# Start the print spooler service if it isn't running
Get-Service -Name Spooler | Restart-Service