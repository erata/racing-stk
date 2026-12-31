# TV Racing

Android TV ve Google TV için, oyun kumandasıyla (konsolla) oynanan 3D araba yarışı. Tek kişi sanal rakiplere karşı ya da iki kişi aynı televizyonda bölünmüş ekranda oynar. İnternet gerekmez, reklam ve satın alma yoktur.

SuperTuxKart tabanlı, **resmî olmayan** bir Android TV sürümüdür. Oyunun kendisi [SuperTuxKart 1.5](https://github.com/supertuxkart/stk-code/tree/1.5)'tir; bu depo TV'ye özel değişiklikleri ve derleme betiğini içerir.

*[English summary](#english)*

| Ana menü | Tek oyuncu | İki oyuncu |
| --- | --- | --- |
| ![Ana menü](docs/menu.jpg) | ![Tek oyunculu yarış](docs/tek-oyuncu.jpg) | ![Bölünmüş ekranda iki oyuncu](docs/iki-oyuncu.jpg) |

**İçindekiler:** [Gerekenler](#gerekenler) · [Kurulum](#kurulum) · [Konsolları bağlama](#konsolları-bağlama) · [Tek kişi oynama](#tek-kişi-oynama) · [İki kişi oynama](#iki-kişi-oynama) · [Tuşlar](#tuşlar) · [Yarış ipuçları](#yarış-ipuçları) · [Ayarlar](#ayarlar) · [Sorun giderme](#sorun-giderme) · [Uyumluluk](#uyumluluk) · [Kaynaktan derleme](#kaynaktan-derleme) · [Lisans](#lisans)

## Gerekenler

- Android 5.0 veya üstü çalışan bir Android TV, Google TV ya da Android TV kutusu
- Her oyuncu için bir oyun kumandası (Bluetooth, USB ya da USB alıcılı 2.4G). TV'nin kendi kumandası yarışmak için uygun değildir.
- APK yaklaşık 180 MB'tır. İlk açılışta oyun verileri de çıkarıldığı için televizyonda daha fazla boş yer bırak.

## Kurulum

1. [Releases](../../releases/latest) sayfasından en yeni `TV-Racing-*.apk` dosyasını indir.
2. Televizyona kur:
   - **USB bellekle:** Dosyayı belleğe kopyala, belleği televizyona tak ve APK'yı bir dosya yöneticisiyle aç. TV sorarsa bu dosya yöneticisine "bilinmeyen kaynaklardan yükleme" izni ver.
   - **Bilgisayardan:** TV'nin geliştirici seçeneklerinden ağ üzerinden hata ayıklamayı aç, sonra şunları çalıştır:
     ```bash
     adb connect TV_IP_ADRESI
     adb install -r TV-Racing-1.4.0.apk
     ```
3. TV ana ekranından **TV Racing**'i aç. İlk açılışta oyun verileri bir kez hazırlanır, bu biraz sürebilir.

**Güncelleme:** Yeni APK'yı eskisinin üzerine kur. Önce kaldırma, yoksa ayarların ve puanların silinir.

## Konsolları bağlama

- **Bluetooth:** Kumandayı eşleştirme kipine al ve TV'nin Bluetooth ayarlarından ekle.
- **USB kablosu:** Televizyonun USB girişine tak.
- **2.4G alıcılı:** USB alıcısını televizyona tak, sonra kumandaları aç.

### Tek USB alıcısını paylaşan iki konsol

Android böyle bir alıcıyı çoğu zaman tek kumanda sanır. Bunun için oyun alıcıyı kendisi okur ve bir kez izin ister:

1. Ana menüden **Bölmeli Ekran Çok Oyunculu**'yu seç.
2. TV, uygulamanın USB aygıtına erişmesine izin verilsin mi diye sorar. Pencerede önce **İptal** seçili gelir; sağa basıp **Tamam**'ı seç.
3. Ekranın altında "2 konsol hazır" yazar. Yazmazsa ikinci konsolun neden bulunamadığı gösterilir.

Yanlışlıkla reddedersen bir kez daha sorulur. Sonra menüye dönüp yeniden girmen yeterlidir. Alıcı çıkarılıp takılınca izin yeniden istenir.

## Tek kişi oynama

1. Ana menüden **Tek Oyunculu**'yu seç.
2. Arabanı seç.
3. Zorluğu ve yarış türünü seç. Başlangıç için **Normal Yarış** hazır gelir.
4. Pisti ya da birkaç pistten oluşan bir **Grand Prix**'yi seç.
5. İstersen **Tur sayısı** ve **Yapay zeka araç sayısı** ayarlarını sağa/sola basarak değiştir.
6. Aşağı inip **Yarışı Başlat**'ı seç.

İlk kurulumda rastgele seçilen 5 sanal rakip vardır. Sayı 29'a kadar çıkar, yani seninle birlikte 30 araç yarışır. Seçtiğin sayı sonraki yarışlarda da geçerli kalır.

## İki kişi oynama

1. Ana menüden **Bölmeli Ekran Çok Oyunculu**'yu seç.
2. Her oyuncu **kendi kumandasında A tuşuna** basarak katılır. Markasız kumandalarda dört ana tuştan herhangi biri olur.
3. İki oyuncu da arabasını seçip onaylar.
4. Kalan menüleri **ilk katılan oyuncu** yönetir: yarış türü, pist, **Yarışı Başlat**.

Yalnızca iki oyuncu yarışır. Rakip istersen pist ekranından en çok 28 sanal araç ekleyebilirsin. Ekran üst/alt olarak bölünür.

## Tuşlar

### Xbox, PlayStation ve benzeri kumandalar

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

### Markasız 2.4G / USB kumandalar

Oyun çubuklarıyla (game stick) gelen kumandalar tuşların adını değil yalnızca numarasını bildirir, dört ana tuşun sırası da modele göre değişir. Bu yüzden düzen, sıradan etkilenmeyecek şekilde ayarlanmıştır:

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

Tuşlar **Seçenekler > Kontroller** bölümünden değiştirilebilir.

## Yarış ipuçları

- **Hediye kutuları** kullanabileceğin bir eşya verir. **Muzlardan** kaç.
- **Nitro** şişelerini topla, düz yolda kullanıp hızlan.
- **Kayma** tuşunu keskin virajlarda basılı tut. Yeterince uzun kayarsan çıkışta kısa bir hızlanma kazanırsın.
- Araç sıkışırsa kuş onu kendiliğinden piste geri koyar. Beklemek istemezsen **Select / Back / Share** tuşuna bas.
- **Start** yarışı durdurur. Oradan yarışa dönebilir, yeniden başlatabilir ya da çıkabilirsin.

## Ayarlar

Ana menünün altındaki anahtar simgesi **Seçenekler**'i açar:

| Bölüm | Ne işe yarar |
| --- | --- |
| Ekran | Kamera ve iki kişilik ekranın yatay ya da dikey bölünmesi |
| Grafik | Görüntü kalitesi. Oyun yavaşsa buradan düşür. |
| Ses ve Müzik | Ses düzeyi |
| Kontroller | Kumanda tuşları |
| Diller | Oyunun dili |

## Sorun giderme

| Sorun | Çözüm |
| --- | --- |
| Konsol hiç tepki vermiyor | Pilini ve açık olduğunu kontrol et, alıcıyı çıkarıp tak, sonra oyunu yeniden aç. |
| İki konsol aynı arabayı sürüyor ya da ikincisi çalışmıyor | **Bölmeli Ekran Çok Oyunculu**'ya yeniden gir ve USB izninde **Tamam**'ı seç. |
| "Konsol bağlantısı yenilendi" yazıyor | Alıcıyla bağlantıda bir hata oldu ve kendiliğinden düzeltildi. Sık çıkıyorsa pili değiştir, konsolu alıcıya yaklaştır ya da başka USB girişi dene. |
| Tuşlar yanlış iş yapıyor | **Seçenekler > Kontroller** bölümünden düzenle. |
| Oyun yavaş | Önce rakip sayısını azalt, sonra **Seçenekler > Grafik** bölümünden kaliteyi düşür. |
| Yarışta hiç rakip yok | Pist ekranındaki **Yapay zeka araç sayısı**'nı artır. İki kişilik yarış bilerek rakipsiz başlar. |
| APK kurulmuyor | "Bilinmeyen kaynaklar" iznini ve boş yeri kontrol et. |

Sorun sürerse [Issues](../../issues) bölümüne TV modelini, konsol modelini ve ne olduğunu yaz.

## Uyumluluk

| Konsol | Durum |
| --- | --- |
| Markasız 2.4G çift konsol, tek USB alıcısı | Gerçek televizyonda kullanılıyor |
| Xbox, PlayStation, 8BitDo ve Android'in tanıdığı diğer kumandalar | Çalışması beklenir, gerçek cihazla denenmedi |
| Diğer standart USB (HID) kumandalar | Çalışması beklenir, modele göre tuş ayarı gerekebilir |

| Cihaz | Durum |
| --- | --- |
| Android TV, Google TV, Android TV kutuları | Desteklenir (ARM ve x86, 32 ve 64 bit) |
| Amazon Fire TV (Android tabanlı modeller) | Çalışabilir, denenmedi |
| Samsung (Tizen), LG (webOS), Apple TV, Roku | Çalışmaz, Android uygulaması kuramazlar |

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

- **Kod:** SuperTuxKart [GPLv3](LICENSE) lisanslıdır (bazı bölümleri GPLv3 ile uyumlu başka lisanslar taşır). Bu depodaki yama ve betikler de GPLv3 altındadır. Kullanabilir, değiştirebilir ve paylaşabilirsin; değiştirilmiş bir APK dağıtırsan kaynağını da aynı lisansla sunmalısın.
- **Oyun varlıkları:** Pistler, araçlar, müzik ve resimler SuperTuxKart topluluğunun eserleridir ve kendi serbest lisanslarını korur (CC BY-SA, CC BY, CC0, kamu malı, GPL). Yapımcı ve lisans bilgileri APK'nın içindeki varlık klasörlerinde ve `CREDITS` dosyasındadır. Buradaki ekran görüntüleri ve TV afişi de bu varlıkları içerir.
- **APK'nın kaynağı:** `build.sh` içinde sabitlenen SuperTuxKart commit'i, bağımlılık ve varlık arşivleri ile `patches/` klasörü. Her sürümün kaynağı kendi etiketindedir.

TV Racing, SuperTuxKart ekibinin resmî bir sürümü değildir ve onlar tarafından desteklenmez. Bu sürümle ilgili sorunları SuperTuxKart'a değil buraya bildir. Yazılım garantisiz sunulur.

## English

**TV Racing** is an unofficial Android TV / Google TV build of [SuperTuxKart 1.5](https://github.com/supertuxkart/stk-code/tree/1.5), made for game controllers. It is not affiliated with or endorsed by the SuperTuxKart team. It works offline, with no ads or purchases.

- **Install:** download the latest APK from [Releases](../../releases/latest) and sideload it (USB stick with a file manager, or `adb install -r`). Requires Android 5.0 or later. Install updates over the old version.
- **Single player:** *Singleplayer* → kart → race type → track. Up to 29 AI opponents, 5 by default.
- **Two players:** *Splitscreen Multiplayer*, then each player presses **A** on their own controller. Up to 28 AI opponents, none by default.
- **Two gamepads on one 2.4G USB receiver** work as two players: select **OK** when Android asks for access to the USB device.
- **Controls (Xbox layout):** stick or D-pad to steer, A accelerate, B brake, X use item, Y look back, LB nitro, RB drift, Back rescue, Start pause. They can be changed in *Options > Controls*.
- **Tested with** an unbranded pair of 2.4G gamepads. Xbox, PlayStation and 8BitDo controllers are expected to work but have not been tested. Samsung (Tizen), LG (webOS), Apple TV and Roku are not supported.
- **Build:** run `build.sh` on Linux or WSL2; see [Kaynaktan derleme](#kaynaktan-derleme) for packages and signing variables.
- **License:** code, patch and scripts are GPLv3. Game assets keep their own free licenses, listed in the asset folders and `CREDITS` inside the APK.
