# TV Racing

[Türkçe](README.md) | [English](README.en.md) | **Deutsch**

Ein 3D-Kartrennspiel für Android TV und Google TV, gespielt mit Gamecontrollern. Eine Person fährt gegen Computergegner, oder zwei Personen spielen am selben Fernseher im geteilten Bildschirm. Das Spiel braucht kein Internet und enthält weder Werbung noch Käufe.

Dies ist eine **inoffizielle** Android-TV-Version auf Basis von SuperTuxKart. Das Spiel selbst ist [SuperTuxKart](https://github.com/supertuxkart/stk-code/tree/1.5) (Grundlage ist SuperTuxKart-Version 1.5; TV Racing hat eigene Versionsnummern). Dieses Repository enthält die Anpassungen für Fernseher und das Build-Skript.

| Hauptmenü | Einzelspieler | Zwei Spieler |
| --- | --- | --- |
| ![Hauptmenü](docs/menu.jpg) | ![Rennen im Einzelspieler](docs/tek-oyuncu.jpg) | ![Zwei Spieler im geteilten Bildschirm](docs/iki-oyuncu.jpg) |

**Inhalt:** [Voraussetzungen](#voraussetzungen) · [Installation](#installation) · [Controller verbinden](#controller-verbinden) · [Allein spielen](#allein-spielen) · [Zu zweit spielen](#zu-zweit-spielen) · [Tastenbelegung](#tastenbelegung) · [Renntipps](#renntipps) · [Einstellungen](#einstellungen) · [Problemlösung](#problemlösung) · [Kompatibilität](#kompatibilität) · [Aus dem Quellcode bauen](#aus-dem-quellcode-bauen) · [Lizenz](#lizenz)

## Voraussetzungen

- Ein Fernseher oder eine TV-Box mit Android TV oder Google TV, ab Android 5.0
- Ein Gamecontroller pro Person (Bluetooth, USB oder 2,4 GHz mit USB-Empfänger). Die Fernbedienung des Fernsehers eignet sich nicht zum Fahren.
- Die APK ist etwa 180 MB groß. Beim ersten Start werden zusätzlich die Spieldaten entpackt, also sollte deutlich mehr Speicher frei sein.

## Installation

1. Lade die neueste `TV-Racing-*.apk` von der Seite [Releases](../../releases/latest) herunter.
2. Installiere sie auf dem Fernseher:
   - **Mit einem USB-Stick:** Kopiere die Datei auf den Stick, stecke ihn in den Fernseher und öffne die APK mit einem Dateimanager. Falls der Fernseher fragt, erlaube diesem Dateimanager die Installation unbekannter Apps.
   - **Vom Computer aus:** Schalte in den Entwickleroptionen des Fernsehers das Debugging über das Netzwerk ein und führe dann aus:
     ```bash
     adb connect TV_IP_ADRESSE
     adb install -r TV-Racing-1.4.1.apk
     ```
3. Öffne **TV Racing** auf dem Startbildschirm. Beim ersten Start werden die Spieldaten einmalig vorbereitet, das kann etwas dauern.

**Aktualisieren:** Installiere die neue APK über die alte. Deinstalliere vorher nichts, sonst gehen Einstellungen und Bestzeiten verloren.

## Controller verbinden

- **Bluetooth:** Versetze den Controller in den Kopplungsmodus und füge ihn in den Bluetooth-Einstellungen des Fernsehers hinzu.
- **USB-Kabel:** Schließe ihn an einen USB-Anschluss des Fernsehers an.
- **2,4 GHz mit Empfänger:** Stecke den USB-Empfänger in den Fernseher und schalte danach die Controller ein.

### Zwei Controller an einem USB-Empfänger

Android erkennt einen solchen Empfänger oft nur als einen Controller. Deshalb liest das Spiel den Empfänger selbst aus und bittet um Erlaubnis:

1. Wähle im Hauptmenü **Splitscreen-Mehrspieler**.
2. Der Fernseher fragt, ob die App auf das USB-Gerät zugreifen darf. Zuerst ist **Abbrechen** ausgewählt; drücke nach rechts und wähle **OK**.
3. Unten auf dem Bildschirm erscheint „2 Controller bereit“. Falls nicht, steht dort, warum der zweite Controller nicht gefunden wurde.

Lehnst du versehentlich ab, wirst du noch einmal gefragt. Danach genügt es, ins Menü zurückzugehen und den Punkt erneut zu öffnen. Wird der Empfänger abgezogen und wieder eingesteckt, fragt der Fernseher erneut.

## Allein spielen

1. Wähle im Hauptmenü **Einzelspieler**.
2. Wähle dein Kart.
3. Wähle Schwierigkeitsgrad und Rennart. **Normales Rennen** ist bereits ausgewählt.
4. Wähle eine Strecke oder einen **Grand Prix** aus mehreren Strecken.
5. Ändere bei Bedarf **Anzahl der Runden** und **Anzahl der KI-Karts** mit links/rechts.
6. Gehe nach unten und wähle **Rennen starten**.

Nach der ersten Installation gibt es 5 zufällig ausgewählte Gegner. Die gewählte Anzahl bleibt für spätere Rennen gespeichert.

## Zu zweit spielen

1. Wähle im Hauptmenü **Splitscreen-Mehrspieler**.
2. Jede Person tritt mit **A auf dem eigenen Controller** bei. Bei markenlosen Controllern geht jede der vier Haupttasten.
3. Beide wählen und bestätigen ihr Kart.
4. **Wer zuerst beigetreten ist**, bedient die übrigen Menüs: Rennart, Strecke und **Rennen starten**.

Normalerweise fahren nur die beiden Personen. Auf der Streckenseite lassen sich Computergegner hinzufügen. Der Bildschirm wird in eine obere und eine untere Hälfte geteilt.

## Tastenbelegung

### Xbox, PlayStation und ähnliche Controller

| Taste (Xbox / PlayStation) | Im Rennen | Im Menü |
| --- | --- | --- |
| Linker Stick oder Steuerkreuz | Lenken | Navigieren |
| A / ✕ | Gas | Auswählen, beitreten |
| B / ○ | Bremsen, rückwärts | Zurück |
| X / □ | Gegenstand benutzen | |
| Y / △ | Nach hinten schauen | |
| LB / L1 | Nitro | |
| RB / R1 | Driften | |
| Back / Share | Kart retten | |
| Start / Options | Pause | |

### Markenlose 2,4-GHz- und USB-Controller

Controller, die mit Game-Sticks geliefert werden, melden statt Tastennamen nur Nummern, und die Reihenfolge der vier Haupttasten ist je nach Modell verschieden. Die Belegung funktioniert deshalb unabhängig von der Reihenfolge:

| Taste | Im Rennen | Im Menü |
| --- | --- | --- |
| Linker Stick oder Steuerkreuz | Lenken | Navigieren |
| Vier Haupttasten | Zwei geben Gas, zwei benutzen den Gegenstand | Alle wählen aus |
| R2 | Gas | |
| L2 | Bremsen, rückwärts | |
| L1 | Nitro | Zurück |
| R1 | Driften | |
| Select | Kart retten | Zurück |
| Start | Pause | Auswählen |
| R3 (rechten Stick drücken) | Nach hinten schauen | |

Die Tasten lassen sich unter **Einstellungen > Steuerung** ändern.

## Renntipps

- **Geschenkboxen** geben dir einen Gegenstand. Weiche den **Bananen** aus.
- Sammle **Nitro**-Flaschen und nutze sie auf Geraden, um schneller zu werden.
- Halte in scharfen Kurven die Taste zum **Driften** gedrückt. Wer lange genug driftet, bekommt am Ausgang einen kurzen Schub.
- Bleibt ein Kart stecken, setzt der Vogel es von selbst zurück auf die Strecke. Wer nicht warten will, drückt **Select / Back / Share**.
- **Start** hält das Rennen an. Von dort kannst du es fortsetzen, neu starten oder verlassen.

## Einstellungen

Das Schraubenschlüssel-Symbol unten im Hauptmenü öffnet die **Einstellungen**:

| Bereich | Zweck |
| --- | --- |
| Anzeige | Kamera sowie waagerechte oder senkrechte Teilung für zwei Spieler |
| Grafik | Bildqualität. Verringere sie, wenn das Spiel ruckelt. |
| Ton | Lautstärke |
| Steuerung | Tasten der Controller |
| Sprache | Sprache des Spiels |

## Problemlösung

| Problem | Lösung |
| --- | --- |
| Der Controller reagiert nicht | Prüfe, ob er eingeschaltet und die Batterie voll ist, stecke den Empfänger neu ein und starte das Spiel neu. |
| Zwei Controller steuern dasselbe Kart oder der zweite geht nicht | Öffne **Splitscreen-Mehrspieler** erneut und wähle bei der USB-Abfrage **OK**. |
| „Controller-Verbindung erneuert“ erscheint | Die Verbindung zum Empfänger war gestört und wurde automatisch wiederhergestellt. Passiert das oft, wechsle die Batterie, geh näher an den Empfänger oder nimm einen anderen USB-Anschluss. |
| Die Tasten machen das Falsche | Ändere sie unter **Einstellungen > Steuerung**. |
| Das Spiel ruckelt | Verringere zuerst die Zahl der Gegner, dann die Qualität unter **Einstellungen > Grafik**. |
| Es gibt keine Gegner | Erhöhe auf der Streckenseite die **Anzahl der KI-Karts**. Rennen zu zweit starten absichtlich ohne Gegner. |
| Die APK lässt sich nicht installieren | Prüfe die Erlaubnis für unbekannte Apps und den freien Speicher. |

Bleibt das Problem bestehen, beschreibe es unter [Issues](../../issues) und nenne das Modell von Fernseher und Controller.

## Kompatibilität

| Controller | Status |
| --- | --- |
| Markenloses 2,4-GHz-Doppelset mit einem USB-Empfänger | Auf einem echten Fernseher im Einsatz |
| Xbox, PlayStation, 8BitDo und andere von Android erkannte Controller | Sollten funktionieren, nicht mit echten Geräten getestet |
| Andere USB-Controller nach Standard (HID) | Sollten funktionieren, je nach Modell müssen Tasten eingestellt werden |

| Gerät | Status |
| --- | --- |
| Android TV, Google TV, Android-TV-Boxen | Unterstützt (ARM und x86, 32 und 64 Bit) |
| Amazon Fire TV (Modelle auf Android-Basis) | Könnte funktionieren, nicht getestet |
| Samsung (Tizen), LG (webOS), Apple TV, Roku | Nicht möglich, dort laufen keine Android-Apps |

## Unterschiede zu SuperTuxKart

- Kindgerechte Standardbelegung für Controller; auch das Steuerkreuz funktioniert.
- Controller erhalten auch dann eine Standardbelegung, wenn Android einige ihrer Tasten nicht meldet.
- Markenlose Controller, die keine Tastennamen melden, werden erkannt.
- Zwei Controller an einem gemeinsamen USB-Empfänger funktionieren als zwei Spieler.
- Schlägt das Lesen eines gemeinsamen USB-Empfängers fehl, werden gedrückte Tasten losgelassen und die Verbindung automatisch erneuert (es erscheint „Controller-Verbindung erneuert“).
- Einzelrennen starten mit 5 zufälligen Gegnern, die gewählte Anzahl wird gespeichert. Rennen zu zweit starten ohne Gegner. Das normale Rennen ist immer vorausgewählt.
- Die Zahl der Runden und Gegner ändert sich direkt mit links/rechts.
- Festgefahrene Karts werden automatisch gerettet: Versucht jemand zu fahren, aber das Kart bewegt sich etwa 2,5 Sekunden lang nicht oder kommt 12 Sekunden lang nicht auf die Straße zurück, setzt der Vogel es auf die Strecke. **Select** macht das sofort.
- Eine vor dem Start gehaltene Gastaste gilt, sobald das Rennen beginnt; man muss sie nicht neu drücken.
- Das Suchfeld und die Favoritenbearbeitung, in denen man mit dem Controller hängen blieb, sind ausgeblendet.
- Das Hauptmenü zeigt nur, was am Fernseher gebraucht wird.
- Beim ersten Start gibt es keine Fragen zu Internet, Tutorial oder Touch-Steuerung; das Internet ist anfangs ausgeschaltet.
- Behoben: Der erste Druck auf das Gas nach dem Start wurde nicht erkannt.
- Auf Fernsehern mit weniger als 4 GB Speicher ist die erweiterte Beleuchtung anfangs aus.
- Controller-Meldungen erscheinen in der Sprache des Spiels (Deutsch, Englisch, Türkisch; sonst Englisch).
- Eigene App-ID (`org.tvracing.stk`), eigener Name und eigenes TV-Banner.

## Aus dem Quellcode bauen

Benötigt wird Linux oder WSL2 (Ubuntu 22.04). Der Quellcode sollte auf einem Linux-Dateisystem liegen.

```bash
sudo apt install git python3 openjdk-17-jdk-headless make cmake gettext imagemagick \
    unzip nasm pkg-config build-essential autoconf automake libtool curl vorbis-tools
# Android SDK: platforms;android-35  build-tools;35.0.0  ndk;28.1.13356709
keytool -genkeypair -keystore release.jks -alias tvracing -keyalg RSA -keysize 3072 -validity 10950

export ANDROID_SDK=$HOME/Android/Sdk
export STK_KEYSTORE=$PWD/release.jks STK_STOREPASS=DEIN_PASSWORT
bash build.sh        # Ergebnis: dist/TV-Racing-1.4.1.apk
```

Windows-Ordner im `PATH` von WSL machen CMake sehr langsam, deshalb setzt das Skript einen eigenen `PATH`.

Ein Update lässt sich nur dann über eine ältere Version installieren, wenn beide APKs mit demselben Schlüssel signiert sind. Sichere den Schlüssel und sein Passwort und lege sie nicht im Repository ab.

## Lizenz

- **Code:** SuperTuxKart steht unter der [GPLv3](LICENSE) (einige Teile unter anderen, mit der GPLv3 vereinbaren Lizenzen). Patch und Skripte in diesem Repository stehen ebenfalls unter der GPLv3. Du darfst sie nutzen, ändern und weitergeben; wer eine geänderte APK verbreitet, muss auch deren Quellcode unter derselben Lizenz anbieten.
- **Spielinhalte:** Strecken, Karts, Musik und Bilder sind Werke der SuperTuxKart-Community und behalten ihre eigenen freien Lizenzen (CC BY-SA, CC BY, CC0, gemeinfrei, GPL). Urheber und Lizenzen stehen in den Inhaltsordnern und in der Datei `CREDITS` in der APK. Auch die Screenshots und das TV-Banner hier enthalten solche Inhalte.
- **Quellcode der APK:** der in `build.sh` festgelegte SuperTuxKart-Commit samt Archiven für Abhängigkeiten und Inhalte sowie der Ordner `patches/`. Der Quellcode jeder Version liegt unter ihrem eigenen Tag.

TV Racing ist keine offizielle Version des SuperTuxKart-Teams und wird von ihm nicht unterstützt. Bitte melde Probleme mit dieser Version hier und nicht bei SuperTuxKart. Die Software wird ohne jede Gewährleistung bereitgestellt.
