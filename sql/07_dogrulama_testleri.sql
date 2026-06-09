-- ================================================
-- BLM4522 - Proje 1: Veritabani Yedekleme
-- Elif Meryem Cekin - 24290787
-- Yedek Dogrulama Testleri
-- ================================================

-- TEST 1: Yedek fiziksel butunluk kontrolu
-- Dosyayi geri yuklemeden gecerlilik kontrolu yapar
RESTORE VERIFYONLY
FROM DISK = 'C:\Backups\AW_Full.bak';
-- Beklenen sonuc: "The backup set on file 1 is valid."

-- TEST 2: Yedek meta bilgilerini goruntule
-- Yedegin adi, turu, tarihi, boyutu gosterilir
RESTORE HEADERONLY
FROM DISK = 'C:\Backups\AW_Full.bak';
-- BackupName: AdventureWorks2019 - Tam Yedek
-- BackupType: 1 (Full Backup)

-- TEST 3: Farkli veritabanina restore et
-- Orijinal veritabanina dokunmadan test yapilir
RESTORE DATABASE AdventureWorks2019_TEST
FROM DISK = 'C:\Backups\AW_Full.bak'
WITH MOVE 'AdventureWorks2019' TO 'C:\Backups\AW_TEST.mdf',
     MOVE 'AdventureWorks2019_log' TO 'C:\Backups\AW_TEST_log.ldf',
     REPLACE;

-- TEST 4: Iki veritabanini karsilastir
-- Ikisi de 19972 donmeli
SELECT COUNT(*) AS Orijinal
FROM AdventureWorks2019.Person.EmailAddress;

SELECT COUNT(*) AS Test
FROM AdventureWorks2019_TEST.Person.EmailAddress;