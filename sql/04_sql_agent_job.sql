-- ================================================
-- BLM4522 - Proje 1: Veritabani Yedekleme
-- Elif Meryem Cekin - 24290787
-- SQL Server Agent - Otomatik Zamanlayici Job Kodu
-- NOT: Bu kod SSMS arabirimindeki Job Steps
--      bolumune yazilmistir.
-- ================================================

-- Job Adi: Gunluk_Tam_Yedek
-- Zamanlama: Her gece 02:00
-- Hedef: AdventureWorks2019

DECLARE @DosyaAdi NVARCHAR(256)
SET @DosyaAdi = 'C:\Backups\Otomatik\AW_Full_'
    + CONVERT(VARCHAR, GETDATE(), 112)
    + '_'
    + REPLACE(CONVERT(VARCHAR(8), GETDATE(), 108), ':', '')
    + '.bak'

-- Ornek cikti dosya adi: AW_Full_20260527_020000.bak
BACKUP DATABASE AdventureWorks2019
TO DISK = @DosyaAdi
WITH FORMAT, NAME = 'Otomatik Tam Yedek', STATS = 10;