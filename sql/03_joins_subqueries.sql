-- =============================================================================
-- 03_joins_subqueries.sql
-- Mục đích: Kết hợp nhiều bảng, dùng subquery để phân tích nâng cao
-- =============================================================================

-- ── JOIN: Hồ sơ + Đơn vị + Loại dịch vụ ─────────────────────────────────
SELECT
    hs.ma_ho_so,
    hs.ngay_tiep_nhan,
    hs.ngay_tra_ket_qua,
    hs.trang_thai,
    dv.ten_don_vi,
    dv.cap_don_vi,
    dv.tinh_thanh,
    dv2.ten_dich_vu,
    dv2.nhom_dich_vu
FROM ho_so               hs
LEFT JOIN don_vi         dv  ON hs.ma_don_vi   = dv.ma_don_vi
LEFT JOIN danh_muc_dv    dv2 ON hs.ma_dich_vu  = dv2.ma_dich_vu
WHERE hs.ngay_tiep_nhan >= '2025-01-01';

-- ── Subquery: Top 5 đơn vị có tỷ lệ trễ hạn cao nhất ─────────────────────
SELECT *
FROM (
    SELECT
        don_vi,
        COUNT(*)   AS so_ho_so,
        ROUND(
            100.0 * SUM(CASE WHEN trang_thai = N'Trễ hạn' THEN 1 ELSE 0 END)
                  / NULLIF(COUNT(*), 0), 2
        ) AS ty_le_tre_han_pct,
        ROW_NUMBER() OVER (ORDER BY
            100.0 * SUM(CASE WHEN trang_thai = N'Trễ hạn' THEN 1 ELSE 0 END)
                  / NULLIF(COUNT(*), 0) DESC
        ) AS rank_tre_han
    FROM ho_so
    GROUP BY don_vi
) ranked
WHERE rank_tre_han <= 5;

-- ── CTE: Hồ sơ có thời gian xử lý trên ngưỡng trung bình ─────────────────
WITH avg_processing AS (
    SELECT AVG(CAST(thoi_gian_xu_ly AS FLOAT)) AS avg_days
    FROM ho_so
)
SELECT
    hs.*,
    ap.avg_days,
    hs.thoi_gian_xu_ly - ap.avg_days AS delta_ngay
FROM ho_so hs
CROSS JOIN avg_processing ap
WHERE hs.thoi_gian_xu_ly > ap.avg_days * 1.5
ORDER BY delta_ngay DESC;
