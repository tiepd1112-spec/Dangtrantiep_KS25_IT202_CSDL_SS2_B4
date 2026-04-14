-- Bài 4:
-- Do để int nên mất đi số 0 đầu gây mất mát dữ liệu người dùng 
-- sửa theo 2 cách
-- cách 1 : sửa trực tiếp
ALTER TABLE Users
MODIFY Phone VARCHAR(15);
-- cách 2: tạo mới rồi chuyển dữ liệu cũ vào :
-- B1: Thêm cột mới
ALTER TABLE Users ADD Phone_new VARCHAR(15);

-- B2: copy dữ liệu 
UPDATE Users SET Phone_new = Phone;

-- B3: Xóa cột cũ
ALTER TABLE Users DROP COLUMN Phone;

-- B4: Đổi tên cột
ALTER TABLE Users RENAME COLUMN Phone_new TO Phone;