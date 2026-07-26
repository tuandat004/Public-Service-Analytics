# Processed Data

Thư mục này chứa dữ liệu đã qua các bước làm sạch và biến đổi từ `../raw/`.

## Quy trình sinh ra

Mỗi file được sinh ra bởi notebook tương ứng:

| File output | Sinh ra bởi | Mô tả |
|---|---|---|
| `cleaned_master.csv` | `03_Data_Cleaning.ipynb` | Dataset tổng hợp sau làm sạch |
| `features.csv` | `04_Feature_Engineering.ipynb` | Dataset với các cột phái sinh |
| `kpi_summary.csv` | `05_Analysis.ipynb` | Bảng tổng hợp KPI theo kỳ |

## Lưu ý

- File trong thư mục này **có thể bị ghi đè** khi chạy lại notebook.
- Không commit file lớn (>50MB). Dùng Git LFS nếu cần.
