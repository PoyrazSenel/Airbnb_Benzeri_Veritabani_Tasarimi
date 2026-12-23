# Airbnb Benzeri Veritabanı Tasarımı

Bu projede Airbnb benzeri bir konaklama ve rezervasyon sistemi
için Microsoft SQL Server üzerinde ilişkisel bir veritabanı
tasarladım.

Veritabanını tasarlarken normalizasyon kurallarına dikkat ederek
veri tekrarını en aza indirmeyi ve veri bütünlüğünü sağlamayı
amaçladım. Aynı zamanda mantıksız veri girişlerini engellemek
amacıyla çeşitli kısıtlar kullandım.

## Kullanılan Teknolojiler

- **Microsoft SQL Server:** Veritabanının oluşturulması ve yönetilmesi
- **T-SQL:** Tabloların oluşturulması, verilerin eklenmesi ve sorgulanması
- **SQL Server Management Studio (SSMS):** SQL sorgularının yazılması ve çalıştırılması
- **Draw.io:** Chen ve Crow's Foot diyagramlarının hazırlanması

## Veritabanı Yapısı

Veritabanı içerisinde toplam 15 tablo, 16 yabancı anahtar (Foreign Key)
ve 83 örnek kayıt bulunmaktadır.

| Tablo Adı | Açıklama |
| --- | --- |
| Kullanıcılar | Kullanıcı bilgileri |
| İlanlar | Konaklama ilanlarına ait bilgiler |
| İller | İl bilgileri |
| İlçeler | İlçe bilgileri |
| KonaklamaTürleri | Konaklama türleri |
| İlanFotoğrafları | İlanlara ait fotoğraf adresleri |
| Olanaklar | Konaklama yerlerinde sunulan olanaklar |
| İlanOlanakları | İlanlar ile olanaklar arasındaki ilişkiler |
| Rezervasyonlar | Rezervasyon bilgileri |
| RezervasyonDurumları | Rezervasyonların alabileceği durumlar |
| Ödemeler | Rezervasyonlara ait ödeme bilgileri |
| Değerlendirmeler | Kullanıcıların puan ve yorumları |
| Favoriler | Kullanıcıların favorilerine eklediği ilanlar |
| EvKuralları | Konaklama yerlerinde uygulanabilecek kurallar |
| İlanKuralları | İlanlar ile ev kuralları arasındaki ilişkiler |

### Tasarım Kararları

- Bir kullanıcı hem ev sahibi hem de misafir olabileceği için kullanıcı
  bilgilerini tek bir tabloda tutmayı tercih ettim.

- Bir ilana ait fotoğraf sayısını sınırlandırmamak amacıyla ilan
  fotoğraflarını ayrı bir tabloda tuttum.

- Çoka çok ilişkileri ara tablolar oluşturarak yönettim. Aynı
  eşleşmenin birden fazla kez eklenmesini engellemek amacıyla
  bileşik anahtar kullandım.

- Bir rezervasyon için birden fazla ödeme yapılabilmesine olanak
  sağlarken aynı rezervasyonun yalnızca bir kez değerlendirilmesini
  sağladım.

- Tarih, fiyat ve puan gibi alanlarda geçersiz veri girişlerini
  engellemek amacıyla CHECK kısıtları kullandım.

## ER Diyagramları

### Chen Notasyonu

![Chen Notasyonu](Diyagramlar/ChenNotasyonu.png)

### Crow's Foot Notasyonu

![Crow's Foot Notasyonu](Diyagramlar/CrowsFootNotasyonu.png)

## Dosya Yapısı

| Dosya | Açıklama |
| --- | --- |
| [01_VeritabaniOlusturma.sql](SQL/01_VeritabaniOlusturma.sql) | Veritabanı, tablolar, ilişkiler ve kısıtlar |
| [02_OrnekVeriler.sql](SQL/02_OrnekVeriler.sql) | Tablolara ait örnek veriler |
| [03_Sorgular.sql](SQL/03_Sorgular.sql) | Verilerin görüntülenmesi ve örnek SQL sorguları |

## Kurulum

1. Projeyi bilgisayarınıza indirin veya klonlayın.
2. SQL Server Management Studio (SSMS) üzerinden sunucunuza bağlanın.
3. SQL klasöründeki dosyaları numaralandırma sırasına göre çalıştırın.

## Örnek SQL Sorguları

### İllere ve İlçelere Göre İlanların Listelenmesi

Henüz ilan eklenmemiş il ve ilçelerin de sorgu sonucunda
görüntülenebilmesi amacıyla LEFT JOIN ve RIGHT JOIN kullandım.

```sql
SELECT İller.İlAdı, İlçeler.İlçeAdı, İlanlar.Başlık
FROM İlçeler
LEFT JOIN İlanlar ON İlçeler.İlçeNo = İlanlar.İlçeNo
RIGHT JOIN İller ON İlçeler.İlNo = İller.İlNo
ORDER BY İller.İlNo, İlçeler.İlçeNo;
```

### En Az İki Olanağa Sahip İlanların Listelenmesi

İlanları ilan numaralarına göre gruplandırarak sahip oldukları
olanak sayılarını hesapladım. HAVING ile en az iki olanağa sahip
ilanları filtreledim.

```sql
SELECT İlanNo, COUNT(*) AS OlanakSayısı
FROM İlanOlanakları
GROUP BY İlanNo
HAVING COUNT(*) >= 2;
```