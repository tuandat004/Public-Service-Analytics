# Assumptions & Limitations — Public Service Analytics

## 1. Giả định về dữ liệu

| # | Giả định | Tác động nếu sai |
|---|---|---|
| A1 | 6 file CSV đã đầy đủ và đại diện cho toàn bộ hồ sơ trong kỳ | KPIs bị thiếu / sai lệch |
| A2 | Mã đơn vị (`ma_don_vi`) nhất quán giữa các file | JOIN bị lỗi, mất dữ liệu |
| A3 | Ngày tháng được định dạng `DD/MM/YYYY` hoặc `YYYY-MM-DD` | Cần xử lý thêm trong cleaning |
| A4 | Không có sự thay đổi định nghĩa "đúng hạn" trong kỳ | KPI không so sánh được giữa các kỳ |
| A5 | Encoding của file CSV là `UTF-8` hoặc `UTF-8 with BOM` | Lỗi hiển thị ký tự tiếng Việt |

## 2. Giới hạn phân tích

| # | Giới hạn | Ý nghĩa |
|---|---|---|
| L1 | Phân tích chỉ dựa trên dữ liệu lịch sử, không có real-time | Báo cáo có độ trễ |
| L2 | Không có dữ liệu phản hồi / hài lòng của người dân | Không đo được chất lượng phục vụ |
| L3 | Phân tích tập trung vào KPIs định lượng | Yếu tố định tính chưa được xem xét |
| L4 | Chưa tích hợp dữ liệu từ hệ thống khác (tài chính, nhân sự) | Phân tích chưa toàn diện |

## 3. Quyết định kỹ thuật

| Quyết định | Lý do |
|---|---|
| Dùng pandas thay vì Spark | Kích thước dữ liệu < 1M dòng, không cần distributed computing |
| Dùng SQLite cho prototype | Không cần server database trong giai đoạn phân tích |
| Power BI thay vì Tableau | License sẵn có, phù hợp môi trường cơ quan nhà nước |

## 4. Cập nhật

| Ngày | Người cập nhật | Thay đổi |
|---|---|---|
| 2026-07-26 | Tuan Dat | Tạo tài liệu ban đầu |
