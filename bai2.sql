-- phần A
-- cập nhật trạng thái để test lỗi
update Appointments
set status = 'Completed'
where appointment_id = 104;
-- phần B
-- xóa trigger cũ
drop trigger PreventStatusRevert;

-- tạo lại trigger mới
delimiter //

create trigger PreventStatusRevert
before update
on Appointments
for each row
begin

	if OLD.status = 'Completed' then
		signal sqlstate '45000'
        set message_text = 'Khong duoc cap nhat lich da hoan thanh';
	end if;

end //

delimiter ;