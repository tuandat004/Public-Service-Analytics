-- =============================================================================
-- 01_basic_queries.sql
-- Mục đích: Các truy vấn cơ bản để khám phá dữ liệu ban đầu
-- =============================================================================

-- ── Xem cấu trúc bảng ──────────────────────────────────────────────────────
SELECT TOP 10 * FROM ho_so;

-- ── Đếm tổng số bản ghi ────────────────────────────────────────────────────
SELECT COUNT(*) AS tong_ho_so FROM ho_so;

-- ── Kiểm tra NULL ──────────────────────────────────────────────────────────
SELECT
    SUM(CASE WHEN ngay_tiep_nhan IS NULL THEN 1 ELSE 0 END) AS null_ngay_tiep_nhan,
    SUM(CASE WHEN don_vi       IS NULL THEN 1 ELSE 0 END) AS null_don_vi,
    SUM(CASE WHEN trang_thai   IS NULL THEN 1 ELSE 0 END) AS null_trang_thai
FROM ho_so;

-- ── Xem các giá trị distinct ───────────────────────────────────────────────
SELECT DISTINCT trang_thai, COUNT(*) AS so_luong
FROM ho_so
GROUP BY trang_thai
ORDER BY so_luong DESC;

-- ── Lọc hồ sơ theo khoảng thời gian ───────────────────────────────────────
SELECT *
FROM ho_so
WHERE ngay_tiep_nhan BETWEEN '2025-01-01' AND '2025-12-31'
ORDER BY ngay_tiep_nhan DESC;
