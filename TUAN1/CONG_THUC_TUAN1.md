# Công thức SQL – Tuần 1

## 1. Chọn cơ sở dữ liệu

```sql
USE TenCoSoDuLieu;
GO
```

- `USE` chuyển sang cơ sở dữ liệu cần thao tác.
- `GO` kết thúc một batch lệnh trong SQL Server.

## 2. Tạo bảng

```sql
CREATE TABLE TenBang(
    TenCot1 KieuDuLieu [NOT NULL],
    TenCot2 KieuDuLieu [NULL]
);
```

Các kiểu dữ liệu xuất hiện trong bài:

```sql
CHAR(n)       -- chuỗi có độ dài cố định
NCHAR(n)      -- chuỗi Unicode có độ dài cố định
NVARCHAR(n)   -- chuỗi Unicode có độ dài thay đổi
DATE          -- ngày tháng
MONEY         -- tiền tệ
```

`NOT NULL` bắt buộc cột phải có dữ liệu. Nếu không ghi `NOT NULL`, cột mặc định cho phép nhận `NULL`.

Ví dụ:

```sql
CREATE TABLE PHONGBAN(
    MAPH CHAR(6) NOT NULL,
    TENPH NVARCHAR(30) NOT NULL,
    DIADIEM NVARCHAR(40)
);
```

## 3. Thêm khóa chính bằng `ALTER TABLE`

```sql
ALTER TABLE TenBang
ADD CONSTRAINT TenKhoaChinh PRIMARY KEY (TenCot);
```

Khóa chính dùng để định danh duy nhất mỗi dòng và không được chứa `NULL`.

Ví dụ:

```sql
ALTER TABLE PHONGBAN
ADD CONSTRAINT PK_PHONGBAN PRIMARY KEY (MAPH);
```

## 4. Thêm khóa ngoại bằng `ALTER TABLE`

```sql
ALTER TABLE BangCon
ADD CONSTRAINT TenKhoaNgoai
    FOREIGN KEY (CotBangCon)
    REFERENCES BangCha(CotKhoaChinh);
```

Có thể thêm nhiều ràng buộc trong cùng một lệnh:

```sql
ALTER TABLE NHANVIEN
ADD CONSTRAINT PK_NHANVIEN PRIMARY KEY (MANV),
    CONSTRAINT FK_NHANVIEN FOREIGN KEY (MAPH)
        REFERENCES PHONGBAN(MAPH),
    CONSTRAINT FK_QUANLY FOREIGN KEY (MANQL)
        REFERENCES NHANVIEN(MANV);
```

`FK_QUANLY` là khóa ngoại tự tham chiếu: `MANQL` của nhân viên tham chiếu đến `MANV` của một nhân viên khác trong cùng bảng.

## 5. Định dạng ngày tháng

```sql
SET DATEFORMAT DMY;
```

Sau lệnh trên, các giá trị ngày dạng `'ngày/tháng/năm'` được SQL Server hiểu theo thứ tự ngày–tháng–năm.

Ví dụ:

```sql
SET DATEFORMAT DMY;
INSERT INTO DEAN VALUES
    ('DA001', N'Đền bù giải toả', N'Phường 12, Q. Tân Bình', '01/01/2015');
```

## 6. Chèn một hoặc nhiều dòng dữ liệu

```sql
INSERT INTO TenBang (Cot1, Cot2, Cot3)
VALUES (GiaTri1, GiaTri2, GiaTri3);
```

Chèn nhiều dòng:

```sql
INSERT INTO TenBang (Cot1, Cot2, Cot3)
VALUES
    (GiaTri1, GiaTri2, GiaTri3),
    (GiaTri4, GiaTri5, GiaTri6);
```

Khi chèn dữ liệu Unicode, đặt tiền tố `N` trước chuỗi:

```sql
N'Nguyễn Văn Nam'
```

Giá trị không có dữ liệu dùng `NULL`, không đặt trong dấu nháy:

```sql
INSERT INTO NHANVIEN
VALUES ('NV0010', N'Trần Khánh An', '13/11/1987',
        N'Khánh Hòa', N'Nữ', 12000000, NULL, NULL);
```

## 7. Xem dữ liệu

```sql
SELECT * FROM TenBang;
```

`*` lấy tất cả các cột của bảng. Có thể chỉ định cột cần xem:

```sql
SELECT MANV, HOTEN, LUONG
FROM NHANVIEN;
```

## 8. Xóa ràng buộc và bảng

Muốn xóa bảng đang có khóa ngoại liên quan, cần xóa các khóa ngoại trước:

```sql
ALTER TABLE TenBang DROP CONSTRAINT TenKhoaNgoai;
```

Sau đó xóa bảng:

```sql
DROP TABLE TenBang;
```

Có thể xóa nhiều bảng trong một lệnh:

```sql
DROP TABLE PHONGBAN, NHANVIEN, DEAN,
           PHANCONG, THANNHAN, THENHANVIEN;
```

Thứ tự xóa cần phù hợp với quan hệ khóa ngoại: xóa bảng chứa khóa ngoại trước, rồi mới xóa bảng được tham chiếu.

## 9. Mô hình bảng trong bài

- `PHONGBAN`: danh sách phòng ban.
- `NHANVIEN`: thông tin nhân viên, thuộc phòng ban và có thể có người quản lý.
- `DEAN`: danh sách đề án.
- `PHANCONG`: phân công nhân viên tham gia đề án.
- `THANNHAN`: thân nhân của nhân viên.
- `THENHANVIEN`: thẻ nhân viên.

Quan hệ chính:

```text
PHONGBAN 1 --- n NHANVIEN
NHANVIEN 1 --- n THANNHAN
NHANVIEN 1 --- n THENHANVIEN
NHANVIEN n --- n DEAN (thông qua PHANCONG)
NHANVIEN 1 --- n NHANVIEN (quan hệ quản lý)
```

