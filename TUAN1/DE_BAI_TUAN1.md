# Đề bài thực hành SQL – Tuần 1

## Bài toán

Xây dựng cơ sở dữ liệu quản lý nhân viên cho một công ty. Công ty có nhiều phòng ban, nhân viên có thể thuộc phòng ban và có người quản lý. Nhân viên có thể tham gia nhiều đề án; mỗi đề án có thể có nhiều nhân viên tham gia. Công ty còn quản lý thân nhân và thẻ nhân viên của nhân viên.

## Yêu cầu 1 – Tạo các bảng

Tạo sáu bảng sau:

1. `PHONGBAN`: `MAPH`, `TENPH`, `DIADIEM`.
2. `NHANVIEN`: `MANV`, `HOTEN`, `NGAYSINH`, `DIACHI`, `PHAI`, `LUONG`, `MANQL`, `MAPH`.
3. `DEAN`: `MADA`, `TENDA`, `DIADIEMDA`, `NGAYBD`.
4. `PHANCONG`: `MANV`, `MADA`, `NGAYPC`.
5. `THANNHAN`: `MANV`, `TENTN`, `PHAI`, `NGAYSINH`, `QUANHE`.
6. `THENHANVIEN`: `MANV`, `NGAYCAP`.

Khai báo kiểu dữ liệu phù hợp cho từng cột. Các mã `MAPH`, `MANV`, `MADA` và tên thân nhân bắt buộc phải có dữ liệu.

## Yêu cầu 2 – Khai báo khóa

Thêm các khóa chính:

- `PHONGBAN(MAPH)`.
- `NHANVIEN(MANV)`.
- `DEAN(MADA)`.

Thêm các khóa ngoại:

- `NHANVIEN(MAPH)` tham chiếu `PHONGBAN(MAPH)`.
- `NHANVIEN(MANQL)` tham chiếu `NHANVIEN(MANV)`.
- `PHANCONG(MADA)` tham chiếu `DEAN(MADA)`.
- `PHANCONG(MANV)` tham chiếu `NHANVIEN(MANV)`.
- `THANNHAN(MANV)` tham chiếu `NHANVIEN(MANV)`.
- `THENHANVIEN(MANV)` tham chiếu `NHANVIEN(MANV)`.

## Yêu cầu 3 – Nhập dữ liệu mẫu

Thiết lập định dạng ngày là ngày/tháng/năm, sau đó nhập dữ liệu mẫu cho các bảng:

- 7 phòng ban.
- 11 nhân viên.
- 5 đề án.
- 5 dòng phân công.
- 6 thân nhân.
- 5 thẻ nhân viên.

Các chuỗi tiếng Việt phải được nhập dưới dạng Unicode. Những nhân viên chưa có người quản lý hoặc chưa thuộc phòng ban được phép nhận giá trị `NULL`.

## Yêu cầu 4 – Kiểm tra dữ liệu

Viết lệnh hiển thị toàn bộ dữ liệu của từng bảng:

```sql
SELECT * FROM PHONGBAN;
SELECT * FROM NHANVIEN;
SELECT * FROM DEAN;
SELECT * FROM PHANCONG;
SELECT * FROM THANNHAN;
SELECT * FROM THENHANVIEN;
```

Kiểm tra xem dữ liệu đã nhập có đúng số lượng và đúng mối liên hệ giữa các bảng hay chưa.

## Yêu cầu 5 – Lưu dữ liệu dạng CSV

Xuất dữ liệu của sáu bảng thành các file CSV riêng để lưu trữ và đưa lên Git. Đặt các file trong thư mục `TUAN1/data/`, đặt tên theo tên bảng và giữ nguyên tên cột ở dòng đầu tiên.

Quy ước dữ liệu:

- Lưu file bằng mã hóa UTF-8 để không mất dấu tiếng Việt.
- Lưu ngày theo định dạng `YYYY-MM-DD`.
- Ô trống trong CSV biểu thị giá trị `NULL`.
- Những trường có dấu phẩy phải được đặt trong dấu nháy kép.

## Yêu cầu 6 – Xóa cấu trúc

Viết các lệnh xóa khóa ngoại và xóa sáu bảng đã tạo. Thực hiện đúng thứ tự để không vi phạm ràng buộc tham chiếu.

## Câu hỏi ôn tập

1. Vì sao cần tạo khóa chính trước khi tạo khóa ngoại?
2. Vì sao phải xóa khóa ngoại trước khi xóa bảng?
3. `NVARCHAR` khác `VARCHAR` như thế nào khi lưu tiếng Việt?
4. Vì sao các giá trị ngày trong bài cần dùng `SET DATEFORMAT DMY`?
5. `MANQL` trong bảng `NHANVIEN` thể hiện loại quan hệ nào?
6. Bảng `PHANCONG` giải quyết quan hệ giữa nhân viên và đề án như thế nào?

