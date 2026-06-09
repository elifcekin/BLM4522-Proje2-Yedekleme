-- ================================================
-- BLM4522 - Proje 1: Veritabani Yedekleme
-- Elif Meryem Cekin - 24290787
-- Point-in-Time Recovery (Belirli Zamana Geri Donme)
-- ================================================

USE master;

-- Adim 1: Tum aktif baglantilari kes
-- (Restore sirasinda baska baglantilarin
--  islemi engellemesini onlemek icin)
ALTER DATABASE AdventureWorks2019
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

-- Adim 2: Tam yedekten geri yukle
-- NORECOVERY: Veritabanini kullanima acma,
-- log uygulamasi icin beklet
RESTORE DATABASE AdventureWorks2019
FROM DISK = 'C:\Backups\AW_Full.bak'
WITH NORECOVERY, REPLACE;

-- Adim 3: Log yedegi ile belirli zamana don
-- STOPAT: Hangi ana kadar log uygulanacak
-- RECOVERY: Bu adimdan sonra veritabanini ac
RESTORE LOG AdventureWorks2019
FROM DISK = 'C:\Backups\AW_Log.bak'
WITH RECOVERY,
     STOPAT = '2026-05-27 20:05:00.000';

-- Adim 4: Eger veritabani Restoring modunda
-- kalirsa asagidaki komutla normal moda al
RESTORE DATABASE AdventureWorks2019 WITH RECOVERY;