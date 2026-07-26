# Business Rules — Public Service Analytics

> Tài liệu này mô tả các quy tắc nghiệp vụ chi phối việc tính toán KPIs và phân loại dữ liệu.

---

## 1. Phân loại trạng thái hồ sơ

| Trạng thái | Điều kiện |
|---|---|
| `Đúng hạn` | `ngay_tra_ket_qua ≤ ngay_tiep_nhan + han_xu_ly` |
| `Trễ hạn` | `ngay_tra_ket_qua > ngay_tiep_nhan + han_xu_ly` |
| `Đang xử lý` | `ngay_tra_ket_qua IS NULL` |

> ⚠️ Ngày lễ / cuối tuần: **Tính theo ngày dương lịch liên tục** (trừ khi có quy định riêng).

---

## 2. Tính thời gian xử lý

```
thoi_gian_xu_ly = ngay_tra_ket_qua - ngay_tiep_nhan (ngày)
```

- Nếu `ngay_tra_ket_qua IS NULL` → `thoi_gian_xu_ly = NULL` (chưa xử lý xong)
- Giá trị âm không được chấp nhận → kiểm tra lỗi nhập liệu

---

## 3. Tỷ lệ đúng hạn

```
ty_le_dung_han = COUNT(dung_han = 1) / COUNT(total) * 100
```

- **Mẫu số:** Chỉ tính hồ sơ đã có `ngay_tra_ket_qua` (loại "Đang xử lý")
- **Mục tiêu:** ≥ 95%

---

## 4. Phân nhóm thời gian xử lý

| Nhóm | Khoảng ngày |
|---|---|
| Nhanh | 1–3 ngày |
| Bình thường | 4–7 ngày |
| Lâu | 8–15 ngày |
| Rất lâu | 16–30 ngày |
| Vượt ngưỡng | > 30 ngày |

---

## 5. Loại trừ dữ liệu

Các bản ghi sau bị loại khỏi phân tích:
- `ngay_tiep_nhan` nằm ngoài kỳ báo cáo
- `thoi_gian_xu_ly < 0` (lỗi nhập liệu)
- Hồ sơ bị hủy (nếu có cột `trang_thai = 'Hủy'`)
- Duplicate `ma_ho_so`

---

## 6. Thống nhất đơn vị

- Tất cả cột date: `YYYY-MM-DD` (ISO 8601)
- Mã đơn vị: theo bảng `DonVi` — không tự thêm
- Encoding: `UTF-8` với BOM cho file CSV (`utf-8-sig`)
