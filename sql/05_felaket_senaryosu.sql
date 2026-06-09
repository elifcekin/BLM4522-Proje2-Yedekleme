-- ================================================
-- BLM4522 - Proje 1: Veritabani Yedekleme
-- Elif Meryem Cekin - 24290787
-- Felaket Senaryosu: Veri Silme ve Geri Yukleme
-- ================================================

USE AdventureWorks2019;

-- *** FELAKET ONCESI ***
-- Adim 1: Mevcut kayit sayisini kontrol et
SELECT COUNT(*) AS ToplamKayit FROM Person.EmailAddress;
-- Beklenen sonuc: 19972

-- *** FELAKET ***
-- Adim 2: Tum verileri sil (kazara silme senaryosu)
DELETE FROM Person.EmailAddress;

-- Adim 3: Silindi mi dogrula
SELECT COUNT(*) AS ToplamKayit FROM Person.EmailAddress;
-- Beklenen sonuc: 0

-- *** KURTARMA ***
-- Adim 4: Restore islemi SSMS arabiriminden yapildi
-- Tasks > Restore > Database > AW_Full.bak
-- Options: WITH REPLACE, Close existing connections
-- Take tail-log backup: KAPALI

-- Adim 5: Kurtarma sonrasi dogrula
SELECT COUNT(*) AS ToplamKayit FROM Person.EmailAddress;
-- Beklenen sonuc: 19972