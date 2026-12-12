# Çeyiz Defterim: Bilgi Dosyası

## Amaç
Çeyiz hazırlayan kişilerin ve ailelerinin eşyaları tek bir defterde toplaması. Eşya adı, bölüm, adet ve kısa bir not yazılır. Site, sayfaları çevrilen çevrimiçi bir kitap gibi görünür.

## Hedef kitle
Çeyiz hazırlığı yapan genç kadınlar, anneler ve büyükanneler. Çoğunlukla telefondan kullanılacak; sade ve okunaklı olmalı.

## Sayfa planı (kitap yapısı)
1. Kapak: site adı, söz, toplam kalem ve parça sayısı, "Defteri aç" düğmesi
2. Deftere yaz: ekleme formu (eşya, bölüm, adet, not, yazan kişi, isteğe bağlı eşya fotoğrafı)
3. Eşya sayfaları: her sayfada 4 eşya, fotoğraflar yapıştırılmış resim gibi, tıklayınca büyür, sayfa numaralı
4. Gezinme: Önceki/Sonraki düğmeleri, ok tuşları, telefonda kaydırma
5. Bölüm ayraçları: Hepsi, Mutfak, Yatak Odası, Banyo, Salon, El Emeği, Diğer
Masaüstünde iki sayfa yan yana (açık kitap), telefonda tek sayfa.

## Supabase
Tablo: `ceyiz` (id, esya, kategori, adet, notu, ekleyen, foto, created_at)
Fotoğraflar: Storage bucket `ceyiz-foto` (herkese açık okuma, anon ekleme). Yüklemeden önce tarayıcıda küçültülür.

## Ton ve tasarım
Sıcak, zarif, geleneksel el emeğine saygılı. Mürdüm renkli kapak, altın çerçeve, isteğe bağlı kapak fotoğrafı, kâğıt sayfalar, sayfa çevirme hareketi. Başlıklarda ve defter metninde Cormorant Garamond, düğme ve etiketlerde Jost.

## Olmayacaklar
- Giriş/üyelik sistemi
- Silme ve düzenleme
- Fiyat ve alışveriş bağlantıları
- Kişi fotoğrafı (yalnızca eşya fotoğrafı)
- Gerçek kişisel veri (ad-soyad, telefon, adres)

## Bilinmeyenler
- Sitenin gerçek canlı adresi [EKSİK]
