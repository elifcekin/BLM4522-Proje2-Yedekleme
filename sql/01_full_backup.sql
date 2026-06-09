USE AdventureWorks2019;

-- Yedekleme klasoru olusturuldu: C:\Backups\
-- Tam yedek aliniyor
BACKUP DATABASE AdventureWorks2019
TO DISK = 'C:\Backups\AW_Full.bak'
WITH FORMAT,
     NAME = 'AdventureWorks2019 - Tam Yedek',
     STATS = 10;

