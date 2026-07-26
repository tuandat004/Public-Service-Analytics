# 🏛️ Public Service Analytics

> **End-to-end data analytics project** — từ dữ liệu thô đến báo cáo quản trị cho dịch vụ công.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)](requirements.txt)
[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?logo=powerbi&logoColor=black)](powerbi/)
[![Status](https://img.shields.io/badge/Status-Active-brightgreen)]()

---

## 📌 Mục tiêu dự án

Phân tích dữ liệu hoạt động dịch vụ công nhằm:

- **Đo lường hiệu quả** vận hành và chất lượng phục vụ người dân
- **Phát hiện bottleneck** trong quy trình xử lý hồ sơ / yêu cầu
- **Dự báo xu hướng** để hỗ trợ lãnh đạo ra quyết định dựa trên dữ liệu
- **Trực quan hóa** KPIs qua Power BI dashboard tương tác

---

## 🗂️ Cấu trúc thư mục

```
Public-Service-Analytics/
│
├── data/
│   ├── raw/                  # 📥 Dữ liệu gốc — single source of truth (KHÔNG chỉnh sửa)
│   └── processed/            # 🔄 Dữ liệu đã làm sạch & transform
│
├── notebooks/                # 📓 Phân tích Python theo giai đoạn (đánh số thứ tự)
│   ├── 01_Data_Loading.ipynb
│   ├── 02_EDA.ipynb
│   ├── 03_Data_Cleaning.ipynb
│   ├── 04_Feature_Engineering.ipynb
│   ├── 05_Analysis.ipynb
│   └── 06_Report.ipynb
│
├── sql/                      # 🗄️ Truy vấn tái sử dụng trong BI/DB
│   ├── 01_basic_queries.sql
│   ├── 02_aggregations.sql
│   ├── 03_joins_subqueries.sql
│   ├── 04_window_functions.sql
│   └── 05_stored_procedures.sql
│
├── powerbi/                  # 📊 Công cụ trực quan hóa
│   ├── PublicServiceAnalytics.pbix
│   └── dax_measures.txt
│
├── reports/                  # 📄 Sản phẩm cho stakeholder không biết code
│   ├── Business_Report.md
│   └── Executive_Summary.pdf
│
├── images/                   # 🖼️ Minh chứng cho README & tài liệu
│   ├── erd.png
│   └── dashboard_overview.png
│
├── docs/                     # 📚 Tài liệu nghiệp vụ & kỹ thuật
│   ├── Project_Charter.md
│   ├── Data_Model.md
│   ├── Data_Dictionary.md
│   ├── Business_Rules.md
│   └── Assumptions.md
│
├── dashboard/                # 🚀 Web dashboard tùy chọn (Streamlit / Dash)
│   └── app.py
│
├── .gitignore
├── LICENSE
├── README.md
└── requirements.txt
```

---

## 🗺️ Mục đích từng thư mục

| Thư mục | Mục đích |
|---|---|
| `data/raw/` | **Single source of truth** — lưu trữ 6 file CSV gốc, không bao giờ chỉnh sửa |
| `data/processed/` | Dữ liệu sau khi làm sạch, chuẩn hóa, sẵn sàng để phân tích |
| `notebooks/` | Phân tích Python theo từng giai đoạn, đánh số thứ tự để dễ theo dõi workflow |
| `sql/` | Các truy vấn SQL tái sử dụng được trong môi trường BI/DB |
| `powerbi/` | File Power BI (.pbix) và các DAX measures phục vụ trực quan hóa |
| `reports/` | Sản phẩm cuối dành cho stakeholder không có kỹ năng kỹ thuật |
| `images/` | ERD diagram và ảnh chụp dashboard làm minh chứng trong README |
| `docs/` | Tài liệu nghiệp vụ và kỹ thuật đầy đủ cho dự án |
| `dashboard/` | Web app tương tác tùy chọn (Streamlit hoặc Dash) |

---

## ⚡ Bắt đầu nhanh

### 1. Clone repo

```bash
git clone https://github.com/tuandat004/Public-Service-Analytics.git
cd Public-Service-Analytics
```

### 2. Tạo virtual environment & cài đặt dependencies

```bash
python -m venv .venv
# Windows
.venv\Scripts\activate
# macOS / Linux
source .venv/bin/activate

pip install -r requirements.txt
```

### 3. Chạy Jupyter Lab

```bash
jupyter lab
```

Mở các notebook theo thứ tự từ `01_` đến `06_` trong thư mục `notebooks/`.

### 4. (Tùy chọn) Chạy web dashboard

```bash
streamlit run dashboard/app.py
```

---

## 📊 Dữ liệu

| File | Mô tả | Số dòng |
|---|---|---|
| *(tên file 1)* | *(mô tả)* | *(số dòng)* |
| *(tên file 2)* | *(mô tả)* | *(số dòng)* |
| *(tên file 3)* | *(mô tả)* | *(số dòng)* |
| *(tên file 4)* | *(mô tả)* | *(số dòng)* |
| *(tên file 5)* | *(mô tả)* | *(số dòng)* |
| *(tên file 6)* | *(mô tả)* | *(số dòng)* |

> ⚠️ Dữ liệu trong `data/raw/` là nguồn gốc không thay đổi. Mọi biến đổi đều được ghi lại trong notebooks.

---

## 🔑 KPIs chính

- **Thời gian xử lý hồ sơ trung bình** (Average Processing Time)
- **Tỷ lệ hồ sơ đúng hạn** (On-Time Resolution Rate)
- **Mức độ hài lòng người dân** (Citizen Satisfaction Score)
- **Khối lượng yêu cầu theo đơn vị / kỳ** (Request Volume by Unit / Period)
- **Tỷ lệ hồ sơ trả lại / từ chối** (Return / Rejection Rate)

---

## 🛠️ Công nghệ sử dụng

| Công nghệ | Mục đích |
|---|---|
| Python 3.10+ | Xử lý & phân tích dữ liệu |
| Pandas / NumPy | Data wrangling |
| Matplotlib / Seaborn / Plotly | Trực quan hóa trong notebook |
| SQL (T-SQL / PostgreSQL) | Truy vấn cơ sở dữ liệu |
| Power BI Desktop | Dashboard doanh nghiệp |
| Streamlit / Dash | Web dashboard tùy chọn |
| Jupyter Lab | Môi trường phân tích tương tác |

---

## 👤 Tác giả

**Tuan Dat** — [@tuandat004](https://github.com/tuandat004)

---

## 📄 Giấy phép

Dự án được cấp phép theo [MIT License](LICENSE).
