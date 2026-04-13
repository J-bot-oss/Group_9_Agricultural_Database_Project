# =========================================================
# GROUP 9 AUTOMATED BACKUP SCRIPT
# PURPOSE:
# Creates a dated full backup of the Group_Nine database.
#
# WHAT THIS SCRIPT BACKS UP:
# - tables
# - sample data
# - views
# - stored procedures
# - triggers
#
# WHY THIS SCRIPT IS USEFUL:
# It automates the backup process so that the database can be
# restored later in case of accidental deletion, corruption,
# or system failure.
# =========================================================

# Folder where backup files will be stored
$BackupFolder = "$HOME\Documents\Group9Backups"

# Create the folder if it does not already exist
if (!(Test-Path $BackupFolder)) {
    New-Item -ItemType Directory -Path $BackupFolder | Out-Null
}

# Create a timestamp for the backup file name
$TimeStamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"

# Full path of the backup file
$BackupFile = "$BackupFolder\Group_Nine_$TimeStamp.sql"

# Path to mysqldump
$MySQLDump = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe"

# Database name
$DatabaseName = "Group_Nine"

# MySQL username
$MySQLUser = "root"

# Run mysqldump
# IMPORTANT:
# You will be prompted for the MySQL password unless you use
# a more advanced credentials setup.
& $MySQLDump -u $MySQLUser -p --routines --triggers $DatabaseName > $BackupFile

# Optional: keep only the most recent 7 days of backups
Get-ChildItem $BackupFolder -Filter "*.sql" |
Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-7) } |
Remove-Item -Force