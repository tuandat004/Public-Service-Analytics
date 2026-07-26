# Data Model — Public Service Analytics

## Entity Relationship Diagram

```
┌─────────────────┐       ┌─────────────────┐
│    HoSo         │       │    DonVi        │
├─────────────────┤       ├─────────────────┤
│ ma_ho_so (PK)   │──┐    │ ma_don_vi (PK)  │
│ ma_don_vi (FK)  │  └───>│ ten_don_vi      │
│ ma_dich_vu (FK) │       │ cap_don_vi      │
│ ngay_tiep_nhan  │       │ tinh_thanh      │
│ han_xu_ly       │       └─────────────────┘
│ ngay_tra_kq     │
│ trang_thai      │       ┌─────────────────┐
│ thoi_gian_xu_ly │       │  DanhMucDV      │
│ ma_nguoi_dung   │       ├─────────────────┤
└─────────────────┘──┐    │ ma_dich_vu (PK) │
                     └───>│ ten_dich_vu     │
                          │ nhom_dich_vu    │
                          │ han_chuan_ngay  │
                          └─────────────────┘
```

## Danh sách bảng

| Bảng | Mô tả | Primary Key |
|---|---|---|
| `HoSo` | Bảng chính — từng hồ sơ | `ma_ho_so` |
| `DonVi` | Danh mục đơn vị hành chính | `ma_don_vi` |
| `DanhMucDV` | Danh mục loại dịch vụ công | `ma_dich_vu` |
| `NguoiDung` | Thông tin cán bộ xử lý | `ma_nguoi_dung` |
| `DimDate` | Bảng ngày tháng (Power BI) | `Date` |

## Quan hệ

| Từ | Tới | Kiểu | Mô tả |
|---|---|---|---|
| `HoSo.ma_don_vi` | `DonVi.ma_don_vi` | N:1 | Mỗi hồ sơ thuộc 1 đơn vị |
| `HoSo.ma_dich_vu` | `DanhMucDV.ma_dich_vu` | N:1 | Mỗi hồ sơ thuộc 1 loại dịch vụ |
| `HoSo.ma_nguoi_dung` | `NguoiDung.ma_nguoi_dung` | N:1 | Cán bộ xử lý hồ sơ |

## Ghi chú thiết kế

- `DimDate` là bảng dimension cho Power BI time intelligence
- Tất cả cột date ở định dạng `DATE` (yyyy-mm-dd)
- `thoi_gian_xu_ly` = `ngay_tra_ket_qua - ngay_tiep_nhan` (tính bằng ngày)
