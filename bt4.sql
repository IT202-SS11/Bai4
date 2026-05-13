	DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_PatientID INT,
    IN p_Phone VARCHAR(15),
    OUT p_TotalDebt DECIMAL(18,2),
    OUT p_Message VARCHAR(100)
)
BEGIN
    DECLARE v_Count INT;
    IF p_PatientID IS NULL AND p_Phone IS NULL THEN
        SET p_TotalDebt = 0;
        SET p_Message = 'Vui long nhap ID hoac Phone';
    ELSEIF p_PatientID IS NOT NULL THEN
        SELECT COUNT(*)
        INTO v_Count
        FROM Patients
        WHERE patient_id = p_PatientID;
        IF v_Count = 0 THEN
            SET p_TotalDebt = 0;
            SET p_Message = 'Khong tim thay benh nhan';
        ELSE
            SELECT total_due
            INTO p_TotalDebt
            FROM Patient_Invoices
            WHERE patient_id = p_PatientID;
            SET p_Message = 'Tra cuu thanh cong';
        END IF;
    ELSE
        SELECT COUNT(*)
        INTO v_Count
        FROM Patients
        WHERE phone = p_Phone;
        IF v_Count = 0 THEN
            SET p_TotalDebt = 0;
            SET p_Message = 'Khong tim thay benh nhan';
        ELSE
            SELECT pi.total_due
            INTO p_TotalDebt
            FROM Patient_Invoices pi
            JOIN Patients p
                ON pi.patient_id = p.patient_id
            WHERE p.phone = p_Phone;
            SET p_Message = 'Tra cuu thanh cong';
        END IF;
    END IF;
END //

DELIMITER ;