-- =========================================================
-- SECURITY CHECKS
-- PURPOSE:
-- These checks confirm that MySQL users, roles, and grants
-- were created for the database security part of Milestone 4.
-- =========================================================

SHOW GRANTS FOR 'group9_admin'@'localhost';
SHOW GRANTS FOR 'group9_clerk'@'localhost';
SHOW GRANTS FOR 'group9_extension'@'localhost';
SHOW GRANTS FOR 'group9_report'@'localhost';

SHOW GRANTS FOR 'admin_role';
SHOW GRANTS FOR 'data_entry_role';
SHOW GRANTS FOR 'extension_role';
SHOW GRANTS FOR 'report_role';