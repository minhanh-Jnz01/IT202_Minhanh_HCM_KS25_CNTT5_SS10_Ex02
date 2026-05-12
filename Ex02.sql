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
            CONCAT('090', LPAD(i,8,'0')),
            FLOOR(RAND() * 100) + 1,
            'Ho Chi Minh City'
        );

        SET i = i + 1;

    END WHILE;

    COMMIT;

END //

DELIMITER ;

CALL SeedPatients();

select * from patients
limit 20;

explain
select * from patients
where phone = '0901';

create index idx_phone
on patients(phone);

explain
select * from patients
where phone = '0901';

CALL SeedPatients();
-- Nhận xét
-- Có Index	SELECT nhanh nhưng INSERT chậm hơn và tốn thêm bộ nhớ
-- Không Index	INSERT nhanh hơn và ít tốn bộ nhớ nhưng SELECT chậm



