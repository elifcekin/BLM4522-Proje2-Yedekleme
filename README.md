# BLM4522 — Proje 1: Veritabanı Yedekleme ve Felaketten Kurtarma Planı

**Öğrenci:** Elif Meryem Çekin  
**Numara:** 24290787  
**Ders:** Ağ Tabanlı Paralel Dağıtım Sistemleri  
**Hoca:** Enver Bağcı  
**Platform:** Microsoft SQL Server 2019 (MSSQL) — SSMS  
**Veritabanı:** AdventureWorks2019  

---

##Proje Hakkında

Bu projede MSSQL Server üzerinde eksiksiz bir veritabanı yedekleme
ve felaketten kurtarma sistemi tasarlanmış ve uygulanmıştır.
Tam yedekleme, fark yedekleme ve işlem günlüğü yedeklemesi olmak
üzere üç katmanlı bir strateji hayata geçirilmiş, SQL Server Agent
ile yedekleme süreci otomatik hale getirilmiştir. Felaketten
kurtarma senaryoları test edilmiş ve yedek doğrulama testleriyle
altyapının güvenilirliği kanıtlanmıştır.

---

##Yapılan İşlemler

- [x] Tam Yedekleme (Full Backup)
- [x] Fark Yedekleme (Differential Backup)
- [x] İşlem Günlüğü Yedekleme (Transaction Log Backup)
- [x] Otomatik Zamanlayıcı (SQL Server Agent Job)
- [x] Felaket Senaryosu — Kazara Veri Silme ve Geri Yükleme
- [x] Point-in-Time Recovery (PITR)
- [x] Yedek Doğrulama Testleri (VERIFYONLY, HEADERONLY)

---

##Çalışma Günlüğü

| Tarih | Yapılan İş |
|-------|-----------|
| 25.04.2026 | AdventureWorks2019 kurulumu, klasör yapısı oluşturuldu |
| 26.04.2026 | Tam yedekleme ve fark yedekleme tamamlandı |
| 27.04.2026 | Log yedekleme ve SQL Agent Job kuruldu |
| 28.04.2026 | Felaket senaryosu ve Point-in-Time Recovery test edildi |
| 29.04.2026 | Yedek doğrulama testleri tamamlandı |
| 30.04.2026 | Rapor tamamlandı, video çekildi |

---

## Kullanılan Araçlar

- Microsoft SQL Server 2019
- SQL Server Management Studio (SSMS)
- SQL Server Agent
- T-SQL

---

## Karşılaşılan Sorunlar ve Çözümleri

| Sorun | Çözüm |
|-------|-------|
| Log backup alınamıyor | Recovery modu FULL yapılarak çözüldü |
| Restore sırasında "database in use" hatası | USE master komutuyla geçiş yapılarak çözüldü |
| Veritabanı Restoring modunda kaldı | RESTORE DATABASE ... WITH RECOVERY komutu çalıştırıldı |
| Take tail-log backup hatası | Restore öncesi bu seçenek devre dışı bırakıldı |