-- =========================================================
-- PROCEDURE 1: AddSupportSession
--
-- Why this procedure is needed:
-- Support sessions are part of the agricultural advisory
-- process. Instead of rewriting the same INSERT statement
-- every time a support record is added, this procedure allows
-- the action to be reused in a standard way.
--
-- Operational benefit:
-- Every new support session inserted through this procedure
-- automatically starts with an OutcomeStatus of 'Pending'.
-- This supports follow-up and consistency.
-- =========================================================
DELIMITER $$

CREATE PROCEDURE AddSupportSession(
    IN p_Farmer_ID INT,
    IN p_ExtensionWorkerID INT,
    IN p_SessionType VARCHAR(50),
    IN p_SessionDate DATE,
    IN p_TopicCovered VARCHAR(150),
    IN p_ProblemIdentified VARCHAR(255),
    IN p_RecommendationGiven VARCHAR(255),
    IN p_FollowUpDate DATE
)
BEGIN
    INSERT INTO SupportSession
    (Farmer_ID, ExtensionWorkerID, SessionType, SessionDate, TopicCovered,
     ProblemIdentified, RecommendationGiven, FollowUpDate, OutcomeStatus)
    VALUES
    (p_Farmer_ID, p_ExtensionWorkerID, p_SessionType, p_SessionDate, p_TopicCovered,
     p_ProblemIdentified, p_RecommendationGiven, p_FollowUpDate, 'Pending');
END$$

DELIMITER ;




-- =========================================================
-- PROCEDURE 2: DistributeProduct
--
-- Why this procedure is needed:
-- Product distribution is a repeated activity in this system.
-- Instead of manually inserting distribution records each time,
-- this procedure provides a reusable and consistent method.
--
-- Operational benefit:
-- It standardizes distribution records and ensures every
-- record entered through this procedure starts with the status
-- 'Issued'.
-- =========================================================
DELIMITER $$

CREATE PROCEDURE DistributeProduct(
    IN p_Farmer_ID INT,
    IN p_Product_ID INT,
    IN p_ExtensionWorkerID INT,
    IN p_DistributionDate DATE,
    IN p_QuantityIssued INT,
    IN p_DistributionPurpose VARCHAR(150),
    IN p_Remarks VARCHAR(255)
)
BEGIN
    INSERT INTO Distribution
    (Farmer_ID, Product_ID, ExtensionWorkerID, DistributionDate,
     QuantityIssued, DistributionPurpose, DistributionStatus, Remarks)
    VALUES
    (p_Farmer_ID, p_Product_ID, p_ExtensionWorkerID, p_DistributionDate,
     p_QuantityIssued, p_DistributionPurpose, 'Issued', p_Remarks);
END$$

DELIMITER ;



-- =========================================================
-- PROCEDURE 3: RecordTrainingAttendance
--
-- Why this procedure is needed:
-- Training attendance may be recorded many times after
-- different training sessions. This procedure supports code
-- reuse by making attendance entry easier and more consistent.
--
-- Operational benefit:
-- It allows attendance records to be inserted in a standard
-- format and reduces repetitive SQL writing.
-- =========================================================
DELIMITER $$

CREATE PROCEDURE RecordTrainingAttendance(
    IN p_Training_ID INT,
    IN p_Farmer_ID INT,
    IN p_AttendanceStatus VARCHAR(50),
    IN p_DateRecorded DATE,
    IN p_Remarks VARCHAR(255)
)
BEGIN
    INSERT INTO TrainingAttendance
    (Training_ID, Farmer_ID, AttendanceStatus, DateRecorded, Remarks)
    VALUES
    (p_Training_ID, p_Farmer_ID, p_AttendanceStatus, p_DateRecorded, p_Remarks);
END$$

DELIMITER ;


SHOW GRANTS FOR 'group9_admin'@'localhost';
SHOW GRANTS FOR 'group9_clerk'@'localhost';
SHOW GRANTS FOR 'group9_extension'@'localhost';
SHOW GRANTS FOR 'group9_report'@'localhost';



SHOW GRANTS FOR 'admin_role';
SHOW GRANTS FOR 'data_entry_role';
SHOW GRANTS FOR 'extension_role';
SHOW GRANTS FOR 'report_role';