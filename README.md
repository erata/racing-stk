# TV Racing

Android TV / Google TV için, oyun kumandasıyla oynanan 3D araba yarışı. Tek kişi yapay zekâya karşı ya da iki kişi aynı televizyonda bölünmüş ekranda oynar. İnternet gerekmez, reklam ve satın alma yoktur.

Oyun, [SuperTuxKart 1.5](https://github.com/supertuxkart/stk-code/tree/1.5) üzerine kuruludur. Bu depo, TV'ye özel değişiklikleri ve derleme betiğini içerir.

## Televizyona kurma

1. [Releases](../../releases) sayfasından `TV-Racing-*.apk` dosyasını indir.
2. APK'yı televizyona aktar:
   - **USB bellekle:** Dosyayı belleğe kopyala, televizyonda bir dosya yöneticisiyle aç. TV sorarsa "bilinmeyen kaynaklardan yükleme" iznini ver.
   - **Bilgisayardan:** TV'de geliştirici seçeneklerinden ağ üzerinden hata ayıklamayı aç, sonra `adb connect TV_IP_ADRESI` ve `adb install -r TV-Racing-1.4.0.apk` çalıştır.
3. Kumandaları TV'nin Bluetooth ayarlarından eşleştir, USB ile tak ya da 2.4G kumandanın USB alıcısını televizyona tak.
4. TV ana ekranından **TV Racing**'i aç. İlk açılışta oyun verileri bir kez hazırlanır.

Yeni sürüm eskisinin üzerine kurulur; önce kaldırmak gerekmez.

## Oynama

- **Tek Oyunculu:** Arabayı, yarış türünü ve pisti seç. İlk açılışta rastgele seçilen 5 sanal rakip olur. Pist ekranındaki **Yapay zeka araç sayısı** 29'a kadar çıkarılabilir; böylece çocukla birlikte 30 araç yarışır. Sayı sağa/sola basarak değişir ve sonraki yarışlarda da geçerli kalır. Oyun çok araçla yavaşlarsa sayıyı azalt.
- **Bölmeli Ekran Çok Oyunculu:** Her oyuncu kendi kumandasında **A** tuşuna basarak katılır, sonra arabasını seçer. Yalnızca iki oyuncu yarışır; istenirse pist ekranından sanal rakip eklenebilir. Menüleri ilk katılan oyuncu yönetir.

| Tuş (Xbox / PlayStation) | Yarışta | Menüde |
| --- | --- | --- |
| Sol çubuk veya yön tuşları | Direksiyon | Gezinme |
| A / ✕ | Gaz | Seç, oyuna katıl |
| B / ○ | Fren, geri | Geri |
| X / □ | Eşyayı kullan | |
| Y / △ | Arkaya bak | |
| LB / L1 | Nitro | |
| RB / R1 | Kayma (drift) | |
| Back / Share | Aracı kurtar | |
| Start / Options | Duraklat | |

### Tek USB alıcısını paylaşan iki kumanda

Android böyle bir alıcıyı çoğu zaman tek kumanda olarak tanır. Bu yüzden **Bölmeli Ekran Çok Oyunculu** seçilince TV, "TV Racing uygulamasının USB aygıtına erişmesine izin verilsin mi?" diye sorar. **Tamam** seçilince iki kumanda ayrı oyuncu olur. Pencerede önce **İptal** seçili gelir, sağa basıp **Tamam**'a geçmek gerekir. Yanlışlıkla reddedilirse bir kez daha sorulur; sonra menüye dönüp yeniden girmek yeterlidir. Ardından ekranın altında "2 konsol hazır" ya da ikinci konsolun neden bulunamadığı yazar. Alıcı çıkarılıp takılınca izin yeniden istenir.

### Markasız 2.4G / USB kumandalar

Oyun çubuklarıyla (game stick) gelen kumandalar Android'e tuş adı yerine yalnızca tuş numarası bildirir ve dört ana tuşun sırası modele göre değişir. Bu kumandalar için düzen, sıradan etkilenmeyecek şekilde ayarlanmıştır:

| Tuş | Yarışta | Menüde |
| --- | --- | --- |
| Sol çubuk veya yön tuşları | Direksiyon | Gezinme |
| Dört ana tuş | İkisi gaz, ikisi eşya | Hepsi seçer |
| R2 | Gaz | |
| L2 | Fren, geri | |
| L1 | Nitro | Geri |
| R1 | Kayma (drift) | |
| Select | Aracı kurtar | Geri |
| Start | Duraklat | Seç |
| R3 (sağ çubuğa bas) | Arkaya bak | |

Tuşlar **Seçenekler > Kontroller** bölümünden değiştirilebilir. İki oyuncuda ekran üst/alt olarak bölünür; yan yana bölme **Seçenekler > Ekran** bölümünden seçilebilir. Oyun yavaşsa grafik düzeyini **Seçenekler > Grafik** bölümünden düşür.

## SuperTuxKart'tan farkları

- Kumandalar için çocuklara uygun hazır tuş düzeni; yön tuşları da çalışır.
- Bazı düğmelerini Android'in bildirmediği kumandalarda da hazır tuş ataması yapılır.
- Tuş adlarını bildirmeyen markasız kumandalar tanınır.
- Tek USB alıcısını paylaşan iki kumanda iki ayrı oyuncu olarak kullanılabilir.
- Paylaşılan USB alıcısında okuma hatası olursa basılı kalan tuşlar bırakılır ve bağlantı kendiliğinden yenilenir (ekranda "Konsol bağlantısı yenilendi" yazar).
- Tek oyunculu yarış 5 rastgele sanal rakiple başlar, seçilen sayı (en çok 29) hatırlanır. İki oyunculu yarış rakipsiz başlar. Oyun kipi olarak hep normal yarış seçili gelir.
- Pist ekranındaki tur ve rakip sayısı sağa/sola basınca hemen değişir.
- Sıkışan araç kendiliğinden kurtarılır: oyuncu sürmeye çalıştığı hâlde araç yaklaşık 2,5 saniye yerinden kıpırdamazsa ya da 12 saniye yola dönemezse kuş aracı piste geri koyar. **Select** tuşu bunu hemen yapar.
- Yarış başlamadan basılı tutulan gaz tuşu yarış başlayınca geçerli olur; tuşu bırakıp yeniden basmak gerekmez.
- Kumandayla takılıp kalınan arama kutusu ve favori düzenleme gizlidir.
- Ana menüde yalnızca TV'de gerekli seçenekler vardır.
- İlk açılışta internet izni, öğretici ve dokunmatik ayar soruları çıkmaz; internet kapalı başlar.
- Yarış başladıktan sonraki ilk gaz basışının algılanmaması düzeltildi.
- 4 GB'tan az bellekli TV'lerde gelişmiş ışıklandırma kapalı başlar.
- Ayrı uygulama kimliği (`org.tvracing.stk`), adı ve TV afişi vardır.

## Kaynaktan derleme

Linux veya WSL2 (Ubuntu 22.04) gerekir. Kaynağı Linux dosya sisteminde tut.

```bash
sudo apt install git python3 openjdk-17-jdk-headless make cmake gettext imagemagick \
    unzip nasm pkg-config build-essential autoconf automake libtool curl vorbis-tools
# Android SDK: platforms;android-35  build-tools;35.0.0  ndk;28.1.13356709
keytool -genkeypair -keystore release.jks -alias tvracing -keyalg RSA -keysize 3072 -validity 10950

export ANDROID_SDK=$HOME/Android/Sdk
export STK_KEYSTORE=$PWD/release.jks STK_STOREPASS=PAROLAN
bash build.sh        # sonuç: dist/TV-Racing-1.4.0.apk
```

WSL'de Windows yollarının `PATH` içinde olması CMake'i çok yavaşlatır; betik bu yüzden kendi `PATH` değerini kullanır.

Güncellemelerin eski sürümün üzerine kurulabilmesi için APK hep aynı anahtarla imzalanmalıdır. Anahtarı ve parolasını yedekle, depoya ekleme.

## Lisans

SuperTuxKart kodu GPLv3 lisanslıdır; bu depodaki yama ve betikler de GPLv3 altındadır. Oyun varlıkları kendi serbest lisanslarını korur (bkz. SuperTuxKart `COPYING` ve varlık klasörlerindeki lisans dosyaları). APK'nın karşılık gelen kaynağı: `build.sh` içinde sabitlenen SuperTuxKart commit'i, bağımlılık ve varlık arşivleri ile `patches/` klasörü. TV Racing, SuperTuxKart ekibinin resmî bir sürümü değildir.
