-- ================================================
-- BLM4522 - Proje 1: Veritabani Yedekleme
-- Elif Meryem Cekin - 24290787
-- Islem Gunlugu Yedekleme (Transaction Log Backup)
-- ================================================

USE AdventureWorks2019;

-- Adim 1: Recovery modunu FULL yap
-- (SIMPLE modda log yedegi alinamaz)
ALTER DATABASE AdventureWorks2019
SET RECOVERY FULL;

-- Adim 2: Simdi ki zamani not al
-- (Point-in-Time Recovery icin kullanilacak)
SELECT GETDATE() AS SimdikiZaman;
-- Sonuc: 2026-05-27 14:54:25.680

-- Adim 3: Log yedegi al
BACKUP LOG AdventureWorks2019
TO DISK = 'C:\Backups\AW_Log.bak'
WITH NAME = 'AdventureWorks2019 - Log Yedek',
     STATS = 10;