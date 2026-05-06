-- Bài 3
-- Xác định dữ liệu đầu vào và đầu ra. 
-- Đề xuất loại tham số phù hợp để vừa nhận dữ liệu, vừa trả về kết quả tính toán?
-- Đầu vào: p_total_cost DECIMAL(10, 2): toàn bộ chi phí
-- 			p_patient_type VARCHAR(10): diện bệnh nhân
-- Đầu ra: p_final_amount DECIMAL(10, 2): số tiền phải trả
-- 		   p_message VARCHAR(30): thông báo

-- Đưa ra giải pháp và các bước thực hiện:
-- Kiểm tra chi phí nếu < 0 thì lỗi
-- BHYT: Giảm 80%
-- VIP: Giảm 10%
-- THUONG: Trả full p_total_cost

-- Triển khai mã nguồn theo các bước thực hiện
DELIMITER //
CREATE PROCEDURE final_money(
	IN p_total_cost DECIMAL(10, 2),
    IN p_patient_type VARCHAR(10),
    OUT p_final_amount DECIMAL(10, 2),
    OUT p_message VARCHAR(30)
)

BEGIN
	IF p_total_cost < 0 THEN 
		SET p_total_cost = 0;
		SET p_message = 'Lỗi: Chi phí không hợp lệ';
        
	ELSE 
		IF p_patient_type = 'BHYT' THEN
			SET p_final_amount = p_total_cost * 0.2;
            
		ELSEIF p_patient_type = 'VIP' THEN
			SET p_final_amount = p_total_cost * 0.9;
            
		ELSEIF p_patient_type = 'THUONG' THEN
			SET p_final_amount = p_total_cost;
            
		ELSE
			SET p_total_cost = 0;
			SET p_message = 'Nhập sai diện bệnh nhân';
            
		END IF;
        
        IF p_patient_type IN ('BHYT', 'VIP', 'THUONG') THEN
			SET p_message = 'Đã tính toán xong';
		END IF;
	END IF;
END //

DELIMITER ;

-- Kiểm thử: sử dụng 4 câu lệnh để gọi thủ tục với các dữ liệu để thực hiện kiểm thử cho các trường hợp 
-- BHYT, VIP, THUONG và chặn + thông báo lỗi đúng khi dữ liệu tổng chi phí là âm
CALL final_money(100000, 'BHYT', @p_final_amount, @p_message);
SELECT @p_final_amount, @p_message;

CALL final_money(100000, 'VIP', @p_final_amount, @p_message);
SELECT @p_final_amount, @p_message;

CALL final_money(100000, 'THUONG', @p_final_amount, @p_message);
SELECT @p_final_amount, @p_message;

CALL final_money(-100000, 'BHYT', @p_final_amount, @p_message);
SELECT @p_final_amount, @p_message;