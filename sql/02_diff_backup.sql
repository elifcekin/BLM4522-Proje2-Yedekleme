-- ================================================
-- BLM4522 - Proje 1: Veritabani Yedekleme
-- Elif Meryem Cekin - 24290787
-- Fark Yedekleme (Differential Backup)
-- ================================================

USE AdventureWorks2019;

-- Adim 1: Veri degisikligi olustur
-- (Fark yedeğinin anlamlı veri içermesi için)
UPDATE Person.Person
SET FirstName = 'Degistirildi2'
WHERE BusinessEntityID = 2;

INSERT INTO Production.ProductCategory (Name, rowguid, ModifiedDate)
VALUES ('Test Kategori 2', NEWID(), GETDATE());

-- Degisikligi dogrula
SELECT BusinessEntityID, FirstName, LastName
FROM Person.Person
WHERE BusinessEntityID = 2;

-- Adim 2: Fark yedegi al
BACKUP DATABASE AdventureWorks2019
TO DISK = 'C:\Backups\AW_Diff.bak'
WITH DIFFERENTIAL,
     NAME = 'AdventureWorks2019 - Fark Yedek',
     STATS = 10;