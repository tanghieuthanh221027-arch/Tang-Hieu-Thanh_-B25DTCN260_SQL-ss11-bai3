USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE CalculateHospitalFee(
    IN p_total_cost DECIMAL(18,2),
    IN p_patient_type VARCHAR(20)
)
BEGIN
    IF p_total_cost < 0 THEN
        SELECT 
            0 AS final_amount,
            'Loi: Chi phi khong hop le' AS message;
            
    ELSEIF p_patient_type = 'BHYT' THEN
        SELECT 
            p_total_cost * 0.2 AS final_amount,
            'Da tinh toan xong' AS message;
            
    ELSEIF p_patient_type = 'VIP' THEN
        SELECT 
            p_total_cost * 0.9 AS final_amount,
            'Da tinh toan xong' AS message;
    ELSE
        SELECT 
            p_total_cost AS final_amount,
            'Da tinh toan xong' AS message;
    END IF;
END //
DELIMITER ;

CALL CalculateHospitalFee(1000000, 'BHYT');
CALL CalculateHospitalFee(1000000, 'VIP');
CALL CalculateHospitalFee(1000000, 'THUONG');
CALL CalculateHospitalFee(-500000, 'VIP');

-- Input : p_total_cost , p_patient_type
-- Output : final_amount , message

-- giải pháp : dùng if...else kiểm tra chi phí âm , nếu là âm thì báo lỗi , còn hợp lệ thì bhyt đóng 20% , VIP giảm 10% , thuong giữ nguyên , sau đó trả kết quả bằng select 