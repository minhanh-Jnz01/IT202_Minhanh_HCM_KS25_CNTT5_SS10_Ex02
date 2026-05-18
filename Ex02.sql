USE customers;

ALTER TABLE Patients
ADD COLUMN Phone VARCHAR(15);

ALTER TABLE Patients
ADD COLUMN Address VARCHAR(255);

ALTER TABLE Patients
MODIFY patient_id INT NOT NULL AUTO_INCREMENT;

DROP PROCEDURE IF EXISTS SeedPatients;

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    START TRANSACTION;

    WHILE i <= 10000 DO

        INSERT INTO Patients
        (Full_Name, Phone, Age, Address)
        VALUES
        (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(RAND() * 100) + 1,
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;

    COMMIT;

END //

DELIMITER ;

CALL SeedPatients();

SELECT *
FROM Patients
LIMIT 20;

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900000001';

CREATE INDEX idx_phone
ON Patients(Phone);

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900000001';

-- Nhận xét:
-- Có INDEX:
-- + SELECT nhanh hơn
-- + Nhưng INSERT/UPDATE/DELETE chậm hơn
-- + Tốn thêm bộ nhớ để lưu index

-- Không có INDEX:
-- + INSERT nhanh hơn
-- + Ít tốn bộ nhớ hơn
-- + Nhưng SELECT chậm hơn