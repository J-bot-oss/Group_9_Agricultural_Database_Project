USE Group_Nine;

-- Check tables
SHOW TABLES;

-- Check views
SHOW FULL TABLES IN Group_Nine WHERE TABLE_TYPE = 'VIEW';

-- Check procedures
SHOW PROCEDURE STATUS WHERE Db = 'Group_Nine';

-- Check triggers
SHOW TRIGGERS FROM Group_Nine;


SHOW CREATE VIEW vw_farmer_profiles;
SHOW CREATE VIEW vw_production_summary;
SHOW CREATE VIEW vw_distribution_audit;


SHOW PROCEDURE STATUS WHERE Db = 'Group_Nine';
SHOW TRIGGERS FROM Group_Nine;








-- =========================================================
-- MILESTONE 3 AUDIT SCRIPT
-- PURPOSE:
-- This script is used to verify that Milestone 3 was
-- implemented correctly.
--
-- It checks:
-- 1. Whether the required tables exist
-- 2. Whether the structure of the tables is correct
-- 3. Whether sample data was inserted
-- 4. Whether relationships between tables are working
-- 5. Whether useful SQL functions can be applied
-- 6. Whether validation constraints can reject bad data
--
-- This helps confirm that the database is not only created,
-- but also functioning meaningfully.
-- =========================================================

USE Group_Nine;

-- =========================================================
-- SECTION 1: CHECK THAT ALL TABLES EXIST
--
-- Why this section is important:
-- Before testing anything else, we must confirm that the
-- tables required by Milestone 3 are actually present in the
-- database.
-- =========================================================
SHOW TABLES;

-- =========================================================
-- SECTION 2: CHECK TABLE STRUCTURE
--
-- Why this section is important:
-- DESCRIBE shows the columns, data types, null settings, and
-- key information for each table.
-- This helps verify that the schema was created correctly.
-- =========================================================
DESCRIBE District;
DESCRIBE Role;
DESCRIBE Cooperative;
DESCRIBE Season;
DESCRIBE Person;
DESCRIBE Farmer;
DESCRIBE ExtensionWorker;
DESCRIBE MinistryStaff;
DESCRIBE Farm;
DESCRIBE ProductionRecord;
DESCRIBE Product;
DESCRIBE Distribution;
DESCRIBE SupportSession;
DESCRIBE TrainingSession;
DESCRIBE TrainingAttendance;

-- =========================================================
-- SECTION 3: CHECK FULL TABLE DEFINITIONS
--
-- Why this section is important:
-- SHOW CREATE TABLE is more detailed than DESCRIBE.
-- It shows:
-- - primary keys
-- - foreign keys
-- - check constraints
-- - enum definitions
-- - default values
--
-- This is useful when confirming that operational rules were
-- enforced at schema level.
-- =========================================================
SHOW CREATE TABLE District;
SHOW CREATE TABLE Role;
SHOW CREATE TABLE Cooperative;
SHOW CREATE TABLE Season;
SHOW CREATE TABLE Person;
SHOW CREATE TABLE Farmer;
SHOW CREATE TABLE ExtensionWorker;
SHOW CREATE TABLE MinistryStaff;
SHOW CREATE TABLE Farm;
SHOW CREATE TABLE ProductionRecord;
SHOW CREATE TABLE Product;
SHOW CREATE TABLE Distribution;
SHOW CREATE TABLE SupportSession;
SHOW CREATE TABLE TrainingSession;
SHOW CREATE TABLE TrainingAttendance;

-- =========================================================
-- SECTION 4: CHECK THAT SAMPLE DATA EXISTS
--
-- Why this section is important:
-- The sample data supports testing and demonstrates that the
-- tables are populated.
-- COUNT(*) helps confirm how many records exist in each table.
-- =========================================================
SELECT COUNT(*) AS district_count FROM District;
SELECT COUNT(*) AS role_count FROM Role;
SELECT COUNT(*) AS cooperative_count FROM Cooperative;
SELECT COUNT(*) AS season_count FROM Season;
SELECT COUNT(*) AS person_count FROM Person;
SELECT COUNT(*) AS farmer_count FROM Farmer;
SELECT COUNT(*) AS extensionworker_count FROM ExtensionWorker;
SELECT COUNT(*) AS ministrystaff_count FROM MinistryStaff;
SELECT COUNT(*) AS farm_count FROM Farm;
SELECT COUNT(*) AS product_count FROM Product;
SELECT COUNT(*) AS productionrecord_count FROM ProductionRecord;
SELECT COUNT(*) AS distribution_count FROM Distribution;
SELECT COUNT(*) AS supportsession_count FROM SupportSession;
SELECT COUNT(*) AS trainingsession_count FROM TrainingSession;
SELECT COUNT(*) AS trainingattendance_count FROM TrainingAttendance;

-- =========================================================
-- SECTION 5: VIEW ACTUAL SAMPLE RECORDS
--
-- Why this section is important:
-- These queries allow direct inspection of the inserted data
-- to confirm that the records look realistic and were stored
-- correctly.
-- =========================================================
SELECT * FROM District;
SELECT * FROM Role;
SELECT * FROM Cooperative;
SELECT * FROM Season;
SELECT * FROM Person;
SELECT * FROM Farmer;
SELECT * FROM ExtensionWorker;
SELECT * FROM MinistryStaff;
SELECT * FROM Farm;
SELECT * FROM Product;
SELECT * FROM ProductionRecord;
SELECT * FROM Distribution;
SELECT * FROM SupportSession;
SELECT * FROM TrainingSession;
SELECT * FROM TrainingAttendance;

-- =========================================================
-- SECTION 6: TEST RELATIONSHIPS USING JOIN QUERIES
--
-- Why this section is important:
-- These queries prove that the foreign key relationships are
-- working by combining related tables and producing meaningful
-- results.
-- =========================================================

-- ---------------------------------------------------------
-- QUERY 1: Show farmers together with their person details
--
-- Why this query is useful:
-- It confirms that Farmer is properly linked to Person.
-- ---------------------------------------------------------
SELECT 
    f.Farmer_ID,
    p.First_Name,
    p.Last_Name,
    f.Coffee_Reg_Number,
    f.Cooperative_ID
FROM Farmer f
JOIN Person p ON f.Person_ID = p.Person_ID;

-- ---------------------------------------------------------
-- QUERY 2: Show farms with the names of the farmers who own them
--
-- Why this query is useful:
-- It confirms that Farm is properly linked to Farmer and
-- Farmer is properly linked to Person.
-- ---------------------------------------------------------
SELECT
    fm.Farm_ID,
    fm.FarmName,
    p.First_Name,
    p.Last_Name,
    fm.CoffeeType,
    fm.Acreage
FROM Farm fm
JOIN Farmer f ON fm.Farmer_ID = f.Farmer_ID
JOIN Person p ON f.Person_ID = p.Person_ID;

-- ---------------------------------------------------------
-- QUERY 3: Show production records with farm names and seasons
--
-- Why this query is useful:
-- It confirms that ProductionRecord is properly linked to both
-- Farm and Season.
-- ---------------------------------------------------------
SELECT
    pr.Production_ID,
    fm.FarmName,
    s.Season_Name,
    pr.QuantityHarvestedKG,
    pr.SellingStatus
FROM ProductionRecord pr
JOIN Farm fm ON pr.Farm_ID = fm.Farm_ID
JOIN Season s ON pr.Season_ID = s.Season_ID;

-- ---------------------------------------------------------
-- QUERY 4: Show distributions with farmer, product, and worker
--
-- Why this query is useful:
-- It confirms that Distribution correctly links Farmer,
-- Product, and ExtensionWorker.
-- ---------------------------------------------------------
SELECT
    d.Distribution_ID,
    pf.First_Name AS Farmer_First_Name,
    pf.Last_Name AS Farmer_Last_Name,
    prd.ProductName,
    d.QuantityIssued,
    pe.First_Name AS Worker_First_Name,
    pe.Last_Name AS Worker_Last_Name,
    d.DistributionDate
FROM Distribution d
JOIN Farmer f ON d.Farmer_ID = f.Farmer_ID
JOIN Person pf ON f.Person_ID = pf.Person_ID
JOIN Product prd ON d.Product_ID = prd.Product_ID
JOIN ExtensionWorker ew ON d.ExtensionWorkerID = ew.Worker_ID
JOIN Person pe ON ew.Person_ID = pe.Person_ID;

-- ---------------------------------------------------------
-- QUERY 5: Show support sessions with farmer and worker names
--
-- Why this query is useful:
-- It confirms that SupportSession is properly linked to Farmer
-- and ExtensionWorker.
-- ---------------------------------------------------------
SELECT
    ss.Session_ID,
    pf.First_Name AS Farmer_First_Name,
    pf.Last_Name AS Farmer_Last_Name,
    pe.First_Name AS Worker_First_Name,
    pe.Last_Name AS Worker_Last_Name,
    ss.SessionType,
    ss.TopicCovered,
    ss.OutcomeStatus
FROM SupportSession ss
JOIN Farmer f ON ss.Farmer_ID = f.Farmer_ID
JOIN Person pf ON f.Person_ID = pf.Person_ID
JOIN ExtensionWorker ew ON ss.ExtensionWorkerID = ew.Worker_ID
JOIN Person pe ON ew.Person_ID = pe.Person_ID;

-- ---------------------------------------------------------
-- QUERY 6: Show training attendance with farmer names and topics
--
-- Why this query is useful:
-- It confirms that TrainingAttendance correctly resolves the
-- relationship between Farmer and TrainingSession.
-- ---------------------------------------------------------
SELECT
    ta.Attendance_ID,
    p.First_Name,
    p.Last_Name,
    ts.Topic,
    ta.AttendanceStatus,
    ta.DateRecorded
FROM TrainingAttendance ta
JOIN Farmer f ON ta.Farmer_ID = f.Farmer_ID
JOIN Person p ON f.Person_ID = p.Person_ID
JOIN TrainingSession ts ON ta.Training_ID = ts.Training_ID;

-- =========================================================
-- SECTION 7: FUNCTION-BASED QUERIES
--
-- Why this section is important:
-- Milestone 3 requires use of relevant functions.
-- These queries demonstrate that the database can support
-- reporting and summary analysis using SQL aggregate
-- functions.
-- =========================================================

-- Total number of registered farmers
SELECT COUNT(*) AS Total_Farmers
FROM Farmer;

-- Total number of extension workers
SELECT COUNT(*) AS Total_Extension_Workers
FROM ExtensionWorker;

-- Total number of ministry staff
SELECT COUNT(*) AS Total_Ministry_Staff
FROM MinistryStaff;

-- Total number of farms
SELECT COUNT(*) AS Total_Farms
FROM Farm;

-- Total number of support sessions
SELECT COUNT(*) AS Total_Support_Sessions
FROM SupportSession;

-- Total number of training sessions
SELECT COUNT(*) AS Total_Training_Sessions
FROM TrainingSession;

-- Total quantity harvested across all production records
SELECT SUM(QuantityHarvestedKG) AS Total_Harvested_KG
FROM ProductionRecord;

-- Average quantity harvested
SELECT AVG(QuantityHarvestedKG) AS Average_Harvested_KG
FROM ProductionRecord;

-- Highest quantity harvested
SELECT MAX(QuantityHarvestedKG) AS Maximum_Harvested_KG
FROM ProductionRecord;

-- Lowest quantity harvested
SELECT MIN(QuantityHarvestedKG) AS Minimum_Harvested_KG
FROM ProductionRecord;

-- Total quantity of distributed products
SELECT SUM(QuantityIssued) AS Total_Products_Distributed
FROM Distribution;

-- Number of products by category
SELECT ProductCategory, COUNT(*) AS Number_Of_Products
FROM Product
GROUP BY ProductCategory;

-- Number of farmers in each cooperative
SELECT
    c.Cooperative_Name,
    COUNT(f.Farmer_ID) AS Number_Of_Farmers
FROM Cooperative c
LEFT JOIN Farmer f ON c.Cooperative_ID = f.Cooperative_ID
GROUP BY c.Cooperative_ID, c.Cooperative_Name;

-- Total harvest per farm
SELECT
    fm.FarmName,
    SUM(pr.QuantityHarvestedKG) AS Total_Harvest_Per_Farm
FROM Farm fm
JOIN ProductionRecord pr ON fm.Farm_ID = pr.Farm_ID
GROUP BY fm.Farm_ID, fm.FarmName;

-- Total harvest by coffee type
SELECT
    fm.CoffeeType,
    SUM(pr.QuantityHarvestedKG) AS Total_Harvest_By_Type
FROM Farm fm
JOIN ProductionRecord pr ON fm.Farm_ID = pr.Farm_ID
GROUP BY fm.CoffeeType;

-- Number of training attendees per training session
SELECT
    ts.Topic,
    COUNT(ta.Attendance_ID) AS Number_Of_Attendees
FROM TrainingSession ts
LEFT JOIN TrainingAttendance ta ON ts.Training_ID = ta.Training_ID
GROUP BY ts.Training_ID, ts.Topic;

-- =========================================================
-- SECTION 8: OPTIONAL VALIDATION TESTS
--
-- Why this section is important:
-- These statements are meant to test whether the database
-- constraints reject invalid data.
--
-- Important:
-- Run them one at a time only if you want to demonstrate
-- constraint enforcement. Some are expected to FAIL.
-- =========================================================

-- ---------------------------------------------------------
-- TEST 1: Invalid distribution quantity
--
-- Why this should fail:
-- QuantityIssued is not supposed to be zero.
-- ---------------------------------------------------------
-- INSERT INTO Distribution
-- (Farmer_ID, Product_ID, ExtensionWorkerID, DistributionDate, QuantityIssued, DistributionPurpose, DistributionStatus, Remarks)
-- VALUES
-- (1, 1, 1, '2025-05-01', 0, 'Invalid test', 'Issued', 'This should fail');

-- ---------------------------------------------------------
-- TEST 2: Invalid farm acreage
--
-- Why this should fail:
-- Acreage must be greater than zero.
-- ---------------------------------------------------------
-- INSERT INTO Farm
-- (Farmer_ID, FarmName, DistrictID, Village, Acreage, FarmType, CoffeeType, ProductionSystem, PlantingYear, GPSLocation, SoilType)
-- VALUES
-- (1, 'Invalid Farm', 1, 'Test Village', -2.00, 'Smallholding', 'Robusta', 'Monocrop', 2025, '0.0000,0.0000', 'Loam');

-- ---------------------------------------------------------
-- TEST 3: Duplicate phone number
--
-- Why this should fail:
-- Phone numbers are meant to be unique in the Person table.
-- ---------------------------------------------------------
-- INSERT INTO Person
-- (First_Name, Last_Name, Gender, DateOfBirth, Phone_Number, Email, NIN, Village, Parish, SubCounty, DistrictID)
-- VALUES
-- ('Test', 'Duplicate', 'Male', '1990-01-01', '0772000001', 'duplicate@example.com', 'TEST12345', 'Test', 'Test', 'Test', 1);

-- ---------------------------------------------------------
-- TEST 4: Invalid foreign key reference
--
-- Why this should fail:
-- Farmer must reference an existing Person_ID.
-- ---------------------------------------------------------
-- INSERT INTO Farmer
-- (Person_ID, Coffee_Reg_Number, RegistrationDate, FarmerCategory, Cooperative_ID, FarmingExperienceYears, MainIncomeSource, IsActive)
-- VALUES
-- (999, 'INVALID001', '2025-01-01', 'Smallholder', 1, 2, 'Coffee Farming', TRUE);



select * FROM vw_farmer_profiles;