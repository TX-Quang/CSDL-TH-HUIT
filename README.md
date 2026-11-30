# Cơ sở dữ liệu – HUIT

Kho lưu trữ các bài thực hành môn Cơ sở dữ liệu, được sắp xếp theo từng tuần học.

## Nội dung hiện có

### Tuần 1 – Quản lý nhân viên

Chủ đề chính:

- Tạo bảng bằng `CREATE TABLE`.
- Tạo khóa chính và khóa ngoại bằng `ALTER TABLE`.
- Nhập dữ liệu bằng `INSERT INTO`.
- Thiết lập định dạng ngày bằng `SET DATEFORMAT DMY`.
- Xem dữ liệu bằng `SELECT`.
- Xóa ràng buộc và bảng bằng `DROP`.

Các bảng trong bài gồm phòng ban, nhân viên, đề án, phân công, thân nhân và thẻ nhân viên.

## Cấu trúc thư mục

```text
.
├── README.md
└── TUAN1/
    ├── QLNV.sql
    ├── CONG_THUC_TUAN1.md
    └── DE_BAI_TUAN1.md
```

## Tài liệu tuần 1

- [File SQL tạo cơ sở dữ liệu quản lý nhân viên](./TUAN1/QLNV.sql)
- [Công thức SQL tuần 1](./TUAN1/CONG_THUC_TUAN1.md)
- [Đề bài thực hành tuần 1](./TUAN1/DE_BAI_TUAN1.md)

## Cách thực hiện bài SQL

1. Mở SQL Server Management Studio hoặc công cụ SQL Server tương ứng.
2. Chọn và kết nối đến SQL Server.
3. Mở file [`TUAN1/QLNV.sql`](./TUAN1/QLNV.sql).
4. Chọn cơ sở dữ liệu `QLNV` rồi chạy từng phần của file theo thứ tự.
5. Kiểm tra kết quả bằng các câu lệnh `SELECT` ở cuối file.

> Lưu ý: Cơ sở dữ liệu `QLNV` cần được tạo sẵn trước khi chạy lệnh `USE QLNV`.
