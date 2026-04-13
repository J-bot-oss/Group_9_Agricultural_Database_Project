-- =========================================================
-- TRIGGER 1: Check stock before distribution
--
-- Why this trigger is needed:
-- The system should not allow a product to be distributed if
-- the requested quantity is greater than the available stock.
--
-- Operational rule being enforced:
-- A distribution must not exceed available stock.
--
-- Benefit:
-- This prevents invalid distribution and protects inventory
-- integrity.
-- =========================================================
DELIMITER $$

CREATE TRIGGER trg_check_stock_before_distribution
BEFORE INSERT ON Distribution
FOR EACH ROW
BEGIN
    DECLARE current_stock INT;

    SELECT StockQuantity
    INTO current_stock
    FROM Product
    WHERE Product_ID = NEW.Product_ID;

    IF current_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product does not exist.';
    END IF;

    IF NEW.QuantityIssued > current_stock THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock for distribution.';
    END IF;
END$$

DELIMITER ;





-- =========================================================
-- TRIGGER 2: Reduce stock after distribution
--
-- Why this trigger is needed:
-- Once a valid distribution is recorded, the product stock
-- should reduce automatically.
--
-- Operational rule being enforced:
-- Product stock must always reflect quantities that have been
-- issued.
--
-- Benefit:
-- This automates stock updates and improves accountability in
-- the distribution process.
-- =========================================================
DELIMITER $$

CREATE TRIGGER trg_reduce_stock_after_distribution
AFTER INSERT ON Distribution
FOR EACH ROW
BEGIN
    UPDATE Product
    SET StockQuantity = StockQuantity - NEW.QuantityIssued
    WHERE Product_ID = NEW.Product_ID;
END$$

DELIMITER ;



-- =========================================================
-- TRIGGER 3: Prevent future employment dates for extension
-- workers
--
-- Why this trigger is needed:
-- An employment date in the future would be unrealistic for a
-- worker already stored in the system.
--
-- Operational rule being enforced:
-- Employment dates for extension workers must not be later
-- than the current date.
--
-- Benefit:
-- This improves data quality and reduces garbage-in.
-- =========================================================
DELIMITER $$

CREATE TRIGGER trg_check_extensionworker_employment_date
BEFORE INSERT ON ExtensionWorker
FOR EACH ROW
BEGIN
    IF NEW.Employment_Date > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employment date cannot be in the future.';
    END IF;
END$$

DELIMITER ;



-- =========================================================
-- TRIGGER 4: Prevent future employment dates for ministry
-- staff
--
-- Why this trigger is needed:
-- The same employment-date rule used for extension workers
-- should also apply to ministry staff.
--
-- Operational rule being enforced:
-- Ministry staff employment dates must not be in the future.
--
-- Benefit:
-- This keeps staff records realistic and consistent.
-- =========================================================
DELIMITER $$

CREATE TRIGGER trg_check_ministrystaff_employment_date
BEFORE INSERT ON MinistryStaff
FOR EACH ROW
BEGIN
    IF NEW.Employment_Date > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ministry staff employment date cannot be in the future.';
    END IF;
END$$

DELIMITER ;