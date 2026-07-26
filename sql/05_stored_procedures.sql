-- =============================================================================
-- 05_stored_procedures.sql
-- Mục đích: Stored procedures tái sử dụng cho báo cáo và Power BI
-- =============================================================================

-- ── SP 1: Báo cáo KPI tổng hợp theo kỳ ───────────────────────────────────
CREATE OR ALTER PROCEDURE sp_KPI_TongHop
    @nam       INT  = NULL,
    @quy       INT  = NULL,
    @ma_don_vi NVARCHAR(50) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        don_vi,
        COUNT(*)                                            AS tong_ho_so,
        SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END) AS dung_han,
        SUM(CASE WHEN trang_thai = N'Trễ hạn'  THEN 1 ELSE 0 END) AS tre_han,
        ROUND(
            100.0 * SUM(CASE WHEN trang_thai = N'Đúng hạn' THEN 1 ELSE 0 END)
                  / NULLIF(COUNT(*), 0), 2
        )                                                    AS ty_le_dung_han_pct,
        ROUND(AVG(CAST(thoi_gian_xu_ly AS FLOAT)), 2)       AS tg_xu_ly_tb
    FROM ho_so
    WHERE
        (@nam       IS NULL OR YEAR(ngay_tiep_nhan)                = @nam)
        AND (@quy   IS NULL OR DATEPART(QUARTER, ngay_tiep_nhan)   = @quy)
        AND (@ma_don_vi IS NULL OR don_vi                          = @ma_don_vi)
    GROUP BY don_vi
    ORDER BY ty_le_dung_han_pct DESC;
END;
GO

-- Cách dùng:
-- EXEC sp_KPI_TongHop @nam = 2025, @quy = 1;
-- EXEC sp_KPI_TongHop @nam = 2025, @ma_don_vi = N'UBND_Q1';

-- ── SP 2: Chi tiết hồ sơ trễ hạn ─────────────────────────────────────────
CREATE OR ALTER PROCEDURE sp_HoSoTreHan
    @nam INT,
    @thang INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ma_ho_so,
        don_vi,
        ten_dich_vu,
        ngay_tiep_nhan,
        han_xu_ly,
        ngay_tra_ket_qua,
        thoi_gian_xu_ly,
        thoi_gian_xu_ly - han_xu_ly AS so_ngay_tre
    FROM ho_so
    WHERE trang_thai = N'Trễ hạn'
      AND YEAR(ngay_tiep_nhan) = @nam
      AND (@thang IS NULL OR MONTH(ngay_tiep_nhan) = @thang)
    ORDER BY (thoi_gian_xu_ly - han_xu_ly) DESC;
END;
GO

-- Cách dùng:
-- EXEC sp_HoSoTreHan @nam = 2025, @thang = 6;
