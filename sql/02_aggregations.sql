-- =============================================================================
-- 02_aggregations.sql
-- Mục đích: Tổng hợp KPIs — tỷ lệ đúng hạn, thời gian xử lý TB, khối lượng
-- =============================================================================

-- ── KPI tổng quan ─────────────────────────────────────────────────────────
SELECT
    COUNT(*)                                                AS tong_ho_so,
    SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END) AS so_dung_han,
    ROUND(
        100.0 * SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END)
              / NULLIF(COUNT(*), 0), 2
    )                                                        AS ty_le_dung_han_pct,
    ROUND(AVG(CAST(thoi_gian_xu_ly AS FLOAT)), 2)           AS tg_xu_ly_tb_ngay
FROM ho_so;

-- ── Theo đơn vị ───────────────────────────────────────────────────────────
SELECT
    don_vi,
    COUNT(*)                                                AS so_ho_so,
    ROUND(
        100.0 * SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END)
              / NULLIF(COUNT(*), 0), 2
    )                                                        AS ty_le_dung_han_pct,
    ROUND(AVG(CAST(thoi_gian_xu_ly AS FLOAT)), 2)           AS tg_xu_ly_tb
FROM ho_so
GROUP BY don_vi
ORDER BY ty_le_dung_han_pct DESC;

-- ── Theo tháng ────────────────────────────────────────────────────────────
SELECT
    YEAR(ngay_tiep_nhan)  AS nam,
    MONTH(ngay_tiep_nhan) AS thang,
    COUNT(*)               AS so_ho_so,
    ROUND(
        100.0 * SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END)
              / NULLIF(COUNT(*), 0), 2
    )                      AS ty_le_dung_han_pct
FROM ho_so
GROUP BY YEAR(ngay_tiep_nhan), MONTH(ngay_tiep_nhan)
ORDER BY nam, thang;
