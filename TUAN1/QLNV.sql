USE QLNV
GO

--TAO TABLE VOI KHONG KHOA
CREATE TABLE PHONGBAN(
    MAPH CHAR(6) NOT NULL,
    TENPH NVARCHAR(30) NOT NULL,
    DIADIEM NVARCHAR(40)
)
CREATE TABLE NHANVIEN(
    MANV CHAR(6) NOT NULL,
    HOTEN NVARCHAR(30),
    NGAYSINH DATE,
    DIACHI NVARCHAR(40),
    PHAI NCHAR(3),
    LUONG MONEY,
    MANQL CHAR(6),
    MAPH CHAR(6)
)
CREATE TABLE DEAN(
    MADA CHAR(5) NOT NULL,
    TENDA NVARCHAR(50),
    DIADIEMDA NVARCHAR(30),
    NGAYBD DATE
)
CREATE TABLE PHANCONG(
    MANV CHAR(6) NOT NULL,
    MADA CHAR(5) NOT NULL,
    NGAYPC DATE
)
CREATE TABLE THANNHAN(
    MANV CHAR(6) NOT NULL,
    TENTN NVARCHAR(40) NOT NULL,
    PHAI CHAR(3),
    NGAYSINH DATE,
    QUANHE NVARCHAR(15)
)
CREATE TABLE THENHANVIEN(
    MANV CHAR(6) NOT NULL,
    NGAYCAP DATE
)
--TAO CAC KHOA CHINH VA NGOAI
ALTER TABLE PHONGBAN ADD CONSTRAINT PK_PHONGBAN PRIMARY KEY(MAPH)
ALTER TABLE NHANVIEN ADD CONSTRAINT PK_NHANVIEN PRIMARY KEY(MANV), 
                        CONSTRAINT FK_NHANVIEN FOREIGN KEY(MAPH) REFERENCES PHONGBAN(MAPH),
                        CONSTRAINT FK_QUANLY FOREIGN KEY(MANQL) REFERENCES NHANVIEN(MANV)
ALTER TABLE DEAN ADD CONSTRAINT PK_DEAN PRIMARY KEY(MADA)
ALTER TABLE PHANCONG ADD CONSTRAINT FK_PHANCONG_MADA FOREIGN KEY(MADA) REFERENCES DEAN(MADA),
                        CONSTRAINT FK_PHANCONG_MANV FOREIGN KEY(MANV) REFERENCES NHANVIEN(MANV),
                        CONSTRAINT PK_PHANCONG PRIMARY KEY(MANV, MADA)
ALTER TABLE THANNHAN ADD CONSTRAINT FK_THANNHAN FOREIGN KEY(MANV) REFERENCES NHANVIEN(MANV),
                       CONSTRAINT PK_THANNHAN PRIMARY KEY(MANV, TENTN)
ALTER TABLE THENHANVIEN ADD CONSTRAINT FK_THENHANVIEN FOREIGN KEY(MANV) REFERENCES NHANVIEN(MANV),
                           CONSTRAINT PK_THENHANVIEN PRIMARY KEY(MANV)
--INSERT DU LIEU VAO CAC BANG
--INSERT PHONGBAN
SET DATEFORMAT DMY
INSERT INTO PHONGBAN VALUES ('PH001', N'Kế hoạch', N'Tầng 1 nhà A'),
                            ('PH002', N'Quản trị', N'Tầng 1 nhà B'),
                            ('PH003', N'Nhân sự', N'Tầng 2 nhà A'),
                            ('PH004', N'Tài vụ', N'Tầng 3 nhà A'),
                            ('PH005', N'Đầu tư', N'Tầng 2 nhà B'),
                            ('PH006', N'Vật tư', N'Tầng 3 nhà B'),
                            ('PH007', N'Tư vấn', N'Tầng 3 nhà B')
--INSERT NHANVIEN
INSERT INTO NHANVIEN VALUES ('NV0001', N'Nguyễn Văn Nam', '12/7/1988', N'Tây Ninh', N'Nam', 15000000, NULL, 'PH003'),
                            ('NV0002', N'Nguyễn Kim Ánh', '10/2/1990', N'TP. HCM', N'Nữ', 8000000, NULL, 'PH003'),
                            ('NV0003', N'Nguyễn Thị Châu', '12/10/1979', N'Vũng Tàu', N'Nữ', 12000000, NULL, 'PH003'),
                            ('NV0004', N'Trần Văn Út', '23/8/1977', N'Hà Nội', N'Nam', 7000000, NULL, 'PH002'),
                            ('NV0005', N'Trần Lệ Quyên', '22/12/1987', N'Hà Nội', N'Nữ', 9000000, NULL, 'PH002'),
                            ('NV0006', N'Bùi Đức Chí', '10/11/1987', N'TP. HCM', N'Nam', 10000000, NULL, 'PH003'),
                            ('NV0007', N'Nguyễn Tuấn Anh', '06/09/1991', N'Tây Ninh', N'Nam', 35000000, NULL, 'PH003'),
                            ('NV0008', N'Đỗ Xuân Thuỷ', '14/05/1985', N'TP. HCM', N'Nam', 21000000, NULL, 'PH002'),
                            ('NV0009', N'Trần Minh Tú', '17/09/1985', N'Đồng Nai', N'Nam', 18000000, NULL, 'PH001'),
                            ('NV0010', N'Trần Khánh An', '13/11/1987', N'Khánh Hòa', N'Nữ', 12000000, NULL, NULL),
                            ('NV0011', N'Nguyễn Ngọc Phan', '02/06/1995', N'Đồng Nai', N'Nam', 13000000, NULL, NULL)

-- Cap nhat quan ly sau khi da co du tat ca MANV tham chieu
UPDATE NHANVIEN SET MANQL = CASE MANV
    WHEN 'NV0001' THEN 'NV0009'
    WHEN 'NV0002' THEN 'NV0009'
    WHEN 'NV0003' THEN 'NV0006'
    WHEN 'NV0004' THEN 'NV0005'
    WHEN 'NV0005' THEN 'NV0005'
    WHEN 'NV0006' THEN 'NV0008'
    WHEN 'NV0007' THEN 'NV0002'
    WHEN 'NV0008' THEN 'NV0002'
    ELSE NULL
END
--INSERT DEAN
INSERT INTO DEAN VALUES ('DA001', N'Đền bù giải toả', N'Phường 12, Q. Tân Bình', '01/01/2015'),
                        ('DA002', N'Giải phóng mặt bằng', N'Phường 12, Q. Tân Bình', '01/06/2015'),
                        ('DA003', N'Cải tạo mặt đường số 9', N'Phường Tây Thạnh, Q. Tân Phú', '01/01/2016'),
                        ('DA004', N'Bắt đầu thi công', N'Phường 26, Q. Bình Thạnh', '04/05/2016'),
                        ('DA005', N'Hoàn thiện mặt bằng', N'Phường Tân Quy, Quận 7', '10/12/2016')
--INSERT PHANCONG
INSERT INTO PHANCONG VALUES ('NV0001', 'DA001', '05/02/2015'),
                            ('NV0001', 'DA003', '17/03/2016'),
                            ('NV0003', 'DA003', '01/01/2016'),
                            ('NV0005', 'DA004', '10/05/2016'),
                            ('NV0007', 'DA005', '20/12/2016')
--INSERT THANNHAN
INSERT INTO THANNHAN VALUES ('NV0001', N'Nguyễn Văn Bình', N'Nam', '22/05/1983', N'Anh'),
                            ('NV0002', N'Nguyễn Chính Nghĩa', N'Nam', '07/03/1998', N'Em'),
                            ('NV0005', N'Lê Anh Hùng', N'Nam', '05/04/1978', N'Chồng'),
                            ('NV0006', N'Bùi Đại An', N'Nam', '03/12/1976', N'Anh'),
                            ('NV0008', N'Lê Thảo Nguyên', N'Nữ', '12/06/1985', N'Vợ'),
                            ('NV0009', N'Trần Thanh Nhàn', N'Nữ', '30/05/1979', N'Chị')
--INSERT THENHANVIEN
INSERT INTO THENHANVIEN VALUES ('NV0001', '05/03/2018'),
                                ('NV0002', '17/03/2019'),
                                ('NV0003', '01/01/2020'),
                                ('NV0004', '10/05/2020'),
                                ('NV0005', '20/12/2021')
/*
    ALTER TABLE NHANVIEN DROP CONSTRAINT FK_NHANVIEN
ALTER TABLE NHANVIEN DROP CONSTRAINT FK_QUANLY
ALTER TABLE PHANCONG DROP CONSTRAINT FK_PHANCONG_MADA
ALTER TABLE PHANCONG DROP CONSTRAINT FK_PHANCONG_MANV
ALTER TABLE THANNHAN DROP CONSTRAINT FK_THANNHAN
ALTER TABLE THENHANVIEN DROP CONSTRAINT FK_THENHANVIEN
DROP TABLE PHONGBAN, NHANVIEN, DEAN, PHANCONG, THANNHAN, THENHANVIEN
*/
SELECT * FROM PHONGBAN
SELECT * FROM NHANVIEN
SELECT * FROM DEAN
SELECT * FROM PHANCONG
SELECT * FROM THANNHAN
SELECT * FROM THENHANVIEN
