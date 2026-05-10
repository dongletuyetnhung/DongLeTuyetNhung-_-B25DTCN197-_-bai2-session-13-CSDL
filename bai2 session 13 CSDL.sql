DELIMITER / /
CREATE TRIGGER PreventStatusRevert BEFORE UPDATE 
ON Appointments
 FOR EACH ROW BEGIN
 IF OLD. status = 'Completed' THEN 
 SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lôi: Không được phép thao tác trên lịch khám này!'
 END IF;
 END / /
DELIMITER ;

drop trigger PreventStatusRevert;

update Appointments
set status = 'completed'
where  appointment_id = 104;

-- phải dùng OLD , vì kiểm tra lịch khám cũ (đã tồn tại trước thao tác UPDATE/DELETE), 
-- cần lấy giữ liệu trước khi thay đổi
-- NEW chỉ chứa giá trị mới sau khi cập nhật hoặc thêm giữ liệu