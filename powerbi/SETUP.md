<!-- Power BI placeholder — commit file .pbix sau khi tạo xong trong Power BI Desktop -->
# PublicServiceAnalytics.pbix

File này cần được tạo trong **Power BI Desktop** và commit vào repo.

## Hướng dẫn

1. Mở Power BI Desktop
2. **Get Data** → Text/CSV → chọn `data/processed/features.csv`
3. Transform data nếu cần trong Power Query
4. Import các DAX measures từ `dax_measures.txt`
5. Tạo các trang report:
   - **Overview**: KPI cards + trend line
   - **By Unit**: Bar chart tỷ lệ đúng hạn theo đơn vị
   - **Time Analysis**: Line chart theo tháng/quý/năm
   - **Detail**: Table drilldown hồ sơ
6. Save và commit `PublicServiceAnalytics.pbix` vào thư mục này
