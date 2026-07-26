# Data Dictionary — Public Service Analytics

> Mô tả chi tiết từng cột trong các bảng dữ liệu

---

## Bảng: HoSo

| Cột | Kiểu dữ liệu | Mô tả | Giá trị hợp lệ | Nullable |
|---|---|---|---|---|
| `ma_ho_so` | VARCHAR(20) | Mã định danh duy nhất hồ sơ | HS-YYYYNNNNN | Không |
| `ma_don_vi` | VARCHAR(20) | Mã đơn vị tiếp nhận | FK → DonVi | Không |
| `ma_dich_vu` | VARCHAR(20) | Mã loại dịch vụ | FK → DanhMucDV | Không |
| `ngay_tiep_nhan` | DATE | Ngày tiếp nhận hồ sơ | yyyy-mm-dd | Không |
| `han_xu_ly` | INT | Thời hạn xử lý theo quy định (ngày) | > 0 | Không |
| `ngay_tra_ket_qua` | DATE | Ngày trả kết quả thực tế | yyyy-mm-dd | Có |
| `trang_thai` | NVARCHAR(20) | Trạng thái hồ sơ | Đúng hạn, Trễ hạn, Đang xử lý | Không |
| `thoi_gian_xu_ly` | INT | Số ngày xử lý thực tế | ≥ 0 | Có |
| `ma_nguoi_dung` | VARCHAR(20) | Mã cán bộ xử lý | FK → NguoiDung | Có |
| `ghi_chu` | NVARCHAR(500) | Ghi chú bổ sung | Free text | Có |

---

## Bảng: DonVi

| Cột | Kiểu dữ liệu | Mô tả | Giá trị hợp lệ | Nullable |
|---|---|---|---|---|
| `ma_don_vi` | VARCHAR(20) | Mã định danh đơn vị | — | Không |
| `ten_don_vi` | NVARCHAR(200) | Tên đầy đủ đơn vị | — | Không |
| `cap_don_vi` | NVARCHAR(50) | Cấp hành chính | Tỉnh, Huyện, Xã | Không |
| `tinh_thanh` | NVARCHAR(100) | Tỉnh/Thành phố trực thuộc | — | Không |

---

## Bảng: DanhMucDV

| Cột | Kiểu dữ liệu | Mô tả | Giá trị hợp lệ | Nullable |
|---|---|---|---|---|
| `ma_dich_vu` | VARCHAR(20) | Mã định danh dịch vụ | — | Không |
| `ten_dich_vu` | NVARCHAR(300) | Tên dịch vụ công | — | Không |
| `nhom_dich_vu` | NVARCHAR(100) | Nhóm/Lĩnh vực dịch vụ | — | Không |
| `han_chuan_ngay` | INT | Thời hạn chuẩn theo quy định | > 0 | Không |
| `cap_thu_tuc` | NVARCHAR(50) | Cấp thực hiện | Tỉnh, Huyện, Xã | Không |

---

## Cột phái sinh (sau Feature Engineering)

| Cột | Công thức | Mô tả |
|---|---|---|
| `thang` | `MONTH(ngay_tiep_nhan)` | Tháng tiếp nhận |
| `quy` | `QUARTER(ngay_tiep_nhan)` | Quý tiếp nhận |
| `nam` | `YEAR(ngay_tiep_nhan)` | Năm tiếp nhận |
| `dung_han` | `1 nếu trang_thai = 'Đúng hạn'` | Cờ đúng hạn (0/1) |
| `so_ngay_tre` | `MAX(0, thoi_gian_xu_ly - han_xu_ly)` | Số ngày trễ |
| `nhom_thoi_gian` | Binning theo ngưỡng | Nhóm thời gian xử lý |
