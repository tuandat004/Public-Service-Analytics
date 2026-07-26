-- =============================================================================
-- 04_window_functions.sql
-- Mục đích: Dùng Window Functions để tính ranking, running total, YoY
-- =============================================================================

-- ── Ranking đơn vị theo tỷ lệ đúng hạn trong từng quý ────────────────────
SELECT
    YEAR(ngay_tiep_nhan)                                    AS nam,
    DATEPART(QUARTER, ngay_tiep_nhan)                       AS quy,
    don_vi,
    COUNT(*)                                                AS so_ho_so,
    ROUND(
        100.0 * SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END)
              / NULLIF(COUNT(*), 0), 2
    )                                                        AS ty_le_dung_han,
    RANK() OVER (
        PARTITION BY YEAR(ngay_tiep_nhan), DATEPART(QUARTER, ngay_tiep_nhan)
        ORDER BY
            100.0 * SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END)
                  / NULLIF(COUNT(*), 0) DESC
    )                                                        AS rank_trong_quy
FROM ho_so
GROUP BY YEAR(ngay_tiep_nhan), DATEPART(QUARTER, ngay_tiep_nhan), don_vi;

-- ── Running total hồ sơ theo tháng ────────────────────────────────────────
WITH monthly AS (
    SELECT
        YEAR(ngay_tiep_nhan)  AS nam,
        MONTH(ngay_tiep_nhan) AS thang,
        COUNT(*)               AS so_ho_so
    FROM ho_so
    GROUP BY YEAR(ngay_tiep_nhan), MONTH(ngay_tiep_nhan)
)
SELECT
    nam, thang, so_ho_so,
    SUM(so_ho_so) OVER (PARTITION BY nam ORDER BY thang) AS luy_ke
FROM monthly;

-- ── So sánh YoY (Year-over-Year) ─────────────────────────────────────────
WITH yearly AS (
    SELECT
        YEAR(ngay_tiep_nhan) AS nam,
        COUNT(*)              AS so_ho_so
    FROM ho_so
    GROUP BY YEAR(ngay_tiep_nhan)
)
SELECT
    nam,
    so_ho_so,
    LAG(so_ho_so) OVER (ORDER BY nam) AS nam_truoc,
    ROUND(
        100.0 * (so_ho_so - LAG(so_ho_so) OVER (ORDER BY nam))
              / NULLIF(LAG(so_ho_so) OVER (ORDER BY nam), 0), 2
    ) AS tang_truong_pct
FROM yearly;
