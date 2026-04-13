# =========================================================
# GROUP 9 RECOVERY SCRIPT
# PURPOSE:
# Restores the Group_Nine database from a chosen SQL backup.
#
# WHY THIS SCRIPT IS USEFUL:
# It gives the team a ready recovery method instead of trying
# to remember the restore command during an emergency.
# =========================================================

# Path to mysql client
$MySQLClient = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

# Database name
$DatabaseName = "Group_Nine"

# MySQL username
$MySQLUser = "root"

# Path to the backup file you want to restore
$BackupFile = "$HOME\Documents\Group9Backups\Group_Nine_2026-04-12_13-30-00.sql"

# Run restore
Get-Content $BackupFile | & $MySQLClient -u $MySQLUser -p $DatabaseName