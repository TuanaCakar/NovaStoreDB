# NovaStoreDB

## Proje Hakkında

NovaStoreDB, bir e-ticaret işletmesinin müşteri,
ürün, kategori, sipariş ve satış bilgilerinin
yönetilmesi amacıyla geliştirilmiş ilişkisel
bir veritabanı projesidir.

Proje kapsamında veritabanı tasarımı, tablo
ilişkileri, SQL sorguları, satış analizleri,
VIEW oluşturma ve veritabanı yedekleme
işlemleri gerçekleştirilmiştir.

## Kullanılan Teknolojiler

- Microsoft SQL Server
- T-SQL
- Docker
- Visual Studio Code
- SQLCMD

## Veritabanı Tabloları

| Tablo | Açıklama |
|---|---|
| Categories | Ürün kategorileri |
| Products | Ürün bilgileri |
| Customers | Müşteri bilgileri |
| Orders | Sipariş bilgileri |
| OrderDetails | Sipariş detayları |

## Veritabanı İçeriği

- 5 kategori
- 10 ürün
- 5 müşteri
- 8 sipariş
- 16 sipariş detayı

## Proje Özellikleri

- İlişkisel veritabanı tasarımı
- Primary Key ve Foreign Key kullanımı
- IDENTITY ile otomatik numaralandırma
- INNER JOIN işlemleri
- GROUP BY ve ORDER BY kullanımı
- SUM ve COUNT fonksiyonları
- Ürün ve kategori analizleri
- Sipariş tutarlarının hesaplanması
- VIEW ile sipariş özetlerinin oluşturulması
- Veritabanı yedekleme ve doğrulama

## Proje Dosyaları

- NovaStoreDB.sql: SQL kaynak kodları
- NovaStoreDB.bak: Veritabanı yedek dosyası
- SQL_Testleri: SQL sorgularına ait ekran görüntüleri
- README.md: Proje açıklama dosyası

## Kurulum

Microsoft SQL Server ortamında NovaStoreDB.sql
dosyası kullanılarak veritabanı oluşturulabilir.
Kurulum için mevcut veritabanından ayrı, temiz
bir SQL Server ortamı kullanılmalıdır.

Alternatif olarak NovaStoreDB.bak dosyası
kullanılarak veritabanı geri yüklenebilir.

## Proje Ekran Görüntüleri

SQL sorgularının sonuçları, veritabanı yedekleme işlemleri ve SQL kaynak dosyasının test sonucuna ait 8 ekran görüntüsü SQL_Testleri klasöründe bulunmaktadır.
## Geliştirici

Tuana Çakar

Yönetim Bilişim Sistemleri

2026
