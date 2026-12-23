<p align="center"><img src="Resources/AppIcon.png" width="128" alt="GlobeSwitch icon"></p>

<h1 align="center">GlobeSwitch</h1>

<p align="center"><b>Fixes the laggy 🌐 Globe / fn key on Mac — instant keyboard language switching.</b><br>
Free and open source · macOS 14+ · Apple Silicon and Intel</p>

<p align="center">🇺🇦 <b>Made in Ukraine. Glory to Ukraine! · Слава Україні!</b> · <a href="#-support-ukraine">Support Ukraine</a></p>

<p align="center">
<a href="#українська">Українська</a> · <a href="#русский">Русский</a> · <a href="#polski">Polski</a> · <a href="#deutsch">Deutsch</a> · <a href="#español">Español</a> · <a href="#français">Français</a> · <a href="#português">Português</a> · <a href="#italiano">Italiano</a> · <a href="#türkçe">Türkçe</a> · <a href="#ελληνικά">Ελληνικά</a> · <a href="#עברית">עברית</a> · <a href="#العربية">العربية</a> · <a href="#हिन्दी">हिन्दी</a> · <a href="#tiếng-việt">Tiếng Việt</a> · <a href="#ไทย">ไทย</a> · <a href="#中文">中文</a> · <a href="#日本語">日本語</a> · <a href="#한국어">한국어</a>
</p>

<p align="center"><img src="docs/demo.gif" width="520" alt="A tap on the Globe key toggles Ukrainian and English, a double-tap selects Polish"></p>

## The problem

On MacBooks and Apple keyboards the 🌐 Globe (fn) key is supposed to change the input source, but very often it:

- switches the language **with a delay of up to several seconds**;
- **does nothing** on the first press, so you have to press it again and again;
- stops working until you restart the Mac.

Meanwhile Control-Space switches instantly. This has been reported on every macOS version since Big Sur — Monterey, Ventura, Sonoma, Sequoia and macOS 26 Tahoe — and Apple has not fixed it.

Why it happens: macOS waits until you release 🌐 to decide whether it was a tap, a hold or a shortcut (🌐+F, 🌐+E, 🌐+arrows…), and the decision is made by a background system process that is often busy.

## The fix

GlobeSwitch is a tiny menu bar app that switches the language **the moment you release 🌐**, without going through that system process.

- **Instant.** No lag, no missed presses.
- **Tap and double-tap.** A tap toggles your two main languages, a quick double-tap selects a third one. The first tap never waits, so normal switching stays instant.
- **Native switcher.** A panel in the center of the screen shows the selected language, styled like the macOS one. Can be turned off.
- **Private.** Works offline, no analytics. It only checks whether 🌐 was pressed on its own; other keys are never read, saved or sent.
- **Tiny.** Written in Swift, a few hundred lines of code.

<p align="center">
<img src="docs/welcome.png" width="400" alt="GlobeSwitch welcome guide">
<img src="docs/settings.png" width="340" alt="GlobeSwitch settings: languages, switcher, open at login">
</p>

## Install

With [Homebrew](https://brew.sh):

```sh
brew install --cask kirilltihonovskywork-hash/tap/globeswitch
```

Then continue from step 2. Without Homebrew:

1. Download `GlobeSwitch.zip` from [Releases](../../releases/latest), unzip it and move `GlobeSwitch.app` to **Applications**.
2. Open it. The app is not notarized by Apple, so the first time macOS will block it: go to **System Settings → Privacy & Security** and click **Open Anyway**.
   (Or run `xattr -dr com.apple.quarantine /Applications/GlobeSwitch.app` in Terminal.)
3. Follow the welcome guide:
   - allow **Input Monitoring** — GlobeSwitch adds itself to the list, you only switch it on;
   - set **System Settings → Keyboard → “Press 🌐 key to” → “Do Nothing”**, so macOS doesn't switch a second time;
   - choose your languages.

Settings are in the 🌐 menu bar icon.

## Contributing

Ideas, bug reports and pull requests are very welcome! GlobeSwitch is small and easy to dive into.

- Found a bug or have an idea? [Open an issue](../../issues/new).
- Want to fix or improve something — code, design, a new translation? Fork the repo, make your change and open a pull request.
- Translations live in `Resources/<language>.lproj/Localizable.strings` — adding your language is a great first contribution.

## Build from source

```sh
./scripts/build.sh            # build/GlobeSwitch.app and build/GlobeSwitch.zip
swift scripts/make-icon.swift # regenerate the icon
```

`SIGN_ID="Developer ID Application: …" ./scripts/build.sh` signs with your certificate (default is ad-hoc).
macOS ties the Input Monitoring permission to the signature, so after installing a new ad-hoc build switch the permission off and on again.

## Other languages

### Українська
Клавіша 🌐 (fn) на Mac перемикає мову із затримкою в кілька секунд, спрацьовує не з першого разу або взагалі перестає працювати до перезавантаження — відома проблема від macOS Big Sur до macOS 26. GlobeSwitch перемикає мову миттєво, щойно ви відпускаєте 🌐. Тап перемикає дві основні мови, швидкий подвійний тап вмикає третю, по центру екрана — нативна плашка. Безкоштовно, відкритий код, без інтернету. Долучайтеся: пропонуйте ідеї в Issues і надсилайте pull request’и!

### Русский
Клавиша 🌐 (fn) на Mac переключает язык с задержкой в несколько секунд, срабатывает не с первого раза или перестаёт работать до перезагрузки — известная проблема от macOS Big Sur до macOS 26. GlobeSwitch переключает раскладку мгновенно, как только вы отпускаете 🌐. Нажатие переключает два основных языка, быстрое двойное нажатие — третий. Бесплатно, открытый код, без интернета. Присоединяйтесь: идеи в Issues и pull request’ы приветствуются!

### Polski
Klawisz 🌐 (fn) na Macu zmienia język z opóźnieniem kilku sekund, nie reaguje za pierwszym razem albo przestaje działać do restartu — znany problem od macOS Big Sur do macOS 26. GlobeSwitch przełącza układ klawiatury natychmiast po puszczeniu 🌐. Jedno naciśnięcie przełącza dwa główne języki, szybkie podwójne — trzeci. Darmowy, open source, działa offline. Pull requesty mile widziane!

### Deutsch
Die 🌐-Taste (fn) am Mac wechselt die Eingabequelle oft mit Sekunden Verzögerung, reagiert erst beim zweiten Druck oder gar nicht mehr bis zum Neustart — ein bekanntes Problem seit macOS Big Sur bis macOS 26. GlobeSwitch wechselt die Tastatursprache sofort beim Loslassen von 🌐. Einmal tippen wechselt zwischen zwei Hauptsprachen, doppelt tippen wählt die dritte. Kostenlos, Open Source, offline. Pull Requests sind willkommen!

### Español
La tecla 🌐 (fn) del Mac cambia el idioma del teclado con segundos de retraso, no responde a la primera o deja de funcionar hasta reiniciar — un problema conocido desde macOS Big Sur hasta macOS 26. GlobeSwitch cambia la fuente de entrada al instante, en cuanto sueltas 🌐. Un toque alterna tus dos idiomas principales, un doble toque rápido elige el tercero. Gratis, código abierto y sin conexión. ¡Se agradecen los pull requests!

### Français
La touche 🌐 (fn) du Mac change la langue du clavier avec plusieurs secondes de retard, ne réagit pas du premier coup ou cesse de fonctionner jusqu’au redémarrage — un problème connu de macOS Big Sur à macOS 26. GlobeSwitch change la source de saisie instantanément dès que vous relâchez 🌐. Un appui alterne vos deux langues principales, un double appui rapide sélectionne la troisième. Gratuit, open source, hors ligne. Les pull requests sont les bienvenues !

### Português
A tecla 🌐 (fn) do Mac troca o idioma do teclado com segundos de atraso, não responde na primeira vez ou para de funcionar até reiniciar — um problema conhecido do macOS Big Sur ao macOS 26. O GlobeSwitch troca a fonte de entrada instantaneamente assim que você solta 🌐. Um toque alterna seus dois idiomas principais, um toque duplo rápido escolhe o terceiro. Gratuito, código aberto, offline. Pull requests são bem-vindos!

### Italiano
Il tasto 🌐 (fn) del Mac cambia la lingua della tastiera con secondi di ritardo, non risponde al primo colpo o smette di funzionare fino al riavvio — un problema noto da macOS Big Sur a macOS 26. GlobeSwitch cambia la sorgente di input all’istante, appena rilasci 🌐. Un tocco alterna le due lingue principali, un doppio tocco rapido sceglie la terza. Gratuito, open source, offline. Le pull request sono benvenute!

### Türkçe
Mac’teki 🌐 (fn) tuşu klavye dilini saniyelerce gecikmeyle değiştiriyor, ilk basışta tepki vermiyor ya da yeniden başlatana kadar çalışmıyor — macOS Big Sur’dan macOS 26’ya kadar bilinen bir sorun. GlobeSwitch, 🌐 tuşunu bıraktığınız anda giriş kaynağını anında değiştirir. Tek dokunuş iki ana dil arasında geçiş yapar, hızlı çift dokunuş üçüncüyü seçer. Ücretsiz, açık kaynak, çevrimdışı. Pull request’ler memnuniyetle karşılanır!

### Ελληνικά
Το πλήκτρο 🌐 (fn) στο Mac αλλάζει γλώσσα πληκτρολογίου με καθυστέρηση δευτερολέπτων, δεν ανταποκρίνεται με το πρώτο πάτημα ή σταματά να λειτουργεί μέχρι την επανεκκίνηση — γνωστό πρόβλημα από το macOS Big Sur έως το macOS 26. Το GlobeSwitch αλλάζει την πηγή εισόδου αμέσως μόλις αφήσετε το 🌐. Ένα πάτημα εναλλάσσει τις δύο κύριες γλώσσες, ένα γρήγορο διπλό πάτημα επιλέγει την τρίτη. Δωρεάν, ανοιχτού κώδικα, χωρίς internet. Τα pull requests είναι ευπρόσδεκτα!

### עברית
מקש ה־🌐 (fn) ב־Mac מחליף שפת מקלדת בעיכוב של כמה שניות, לא מגיב בלחיצה הראשונה או מפסיק לעבוד עד הפעלה מחדש — בעיה מוכרת מ־macOS Big Sur ועד macOS 26. GlobeSwitch מחליף את מקור הקלט מיד כשמשחררים את 🌐. לחיצה אחת מחליפה בין שתי השפות הראשיות, לחיצה כפולה מהירה בוחרת את השלישית. חינמי, קוד פתוח, ללא אינטרנט. Pull requests יתקבלו בברכה!

### العربية
مفتاح 🌐 (fn) في ماك يبدّل لغة لوحة المفاتيح بتأخير عدة ثوانٍ، أو لا يستجيب من الضغطة الأولى، أو يتوقف عن العمل حتى إعادة التشغيل — مشكلة معروفة من macOS Big Sur حتى macOS 26. يبدّل GlobeSwitch مصدر الإدخال فورًا لحظة رفع إصبعك عن 🌐. ضغطة واحدة تبدّل بين لغتيك الرئيسيتين، وضغطة مزدوجة سريعة تختار الثالثة. مجاني، مفتوح المصدر، يعمل دون إنترنت. نرحّب بطلبات الدمج (pull requests)!

### हिन्दी
Mac पर 🌐 (fn) कुंजी कीबोर्ड भाषा कुछ सेकंड की देरी से बदलती है, पहली बार दबाने पर काम नहीं करती या रीस्टार्ट तक बंद हो जाती है — macOS Big Sur से macOS 26 तक की जानी-मानी समस्या। GlobeSwitch 🌐 छोड़ते ही इनपुट सोर्स तुरंत बदल देता है। एक टैप दो मुख्य भाषाओं के बीच बदलता है, तेज़ डबल-टैप तीसरी भाषा चुनता है। मुफ़्त, ओपन सोर्स, ऑफ़लाइन। Pull requests का स्वागत है!

### Tiếng Việt
Phím 🌐 (fn) trên Mac chuyển ngôn ngữ bàn phím chậm vài giây, không phản hồi ở lần bấm đầu hoặc ngừng hoạt động cho đến khi khởi động lại — lỗi đã biết từ macOS Big Sur đến macOS 26. GlobeSwitch chuyển nguồn nhập ngay khi bạn nhả 🌐. Chạm một lần để đổi giữa hai ngôn ngữ chính, chạm hai lần nhanh để chọn ngôn ngữ thứ ba. Miễn phí, mã nguồn mở, không cần internet. Rất hoan nghênh pull request!

### ไทย
ปุ่ม 🌐 (fn) บน Mac เปลี่ยนภาษาแป้นพิมพ์ช้าไปหลายวินาที กดครั้งแรกไม่ติด หรือใช้งานไม่ได้จนกว่าจะรีสตาร์ท — ปัญหาที่รู้กันตั้งแต่ macOS Big Sur ถึง macOS 26 GlobeSwitch เปลี่ยนแหล่งป้อนข้อมูลทันทีที่ปล่อยปุ่ม 🌐 แตะหนึ่งครั้งสลับสองภาษาหลัก แตะสองครั้งเร็ว ๆ เลือกภาษาที่สาม ฟรี โอเพนซอร์ส ทำงานออฟไลน์ ยินดีรับ pull request!

### 中文
Mac 上的 🌐（fn）键切换输入法经常延迟几秒、按第一下没反应，甚至在重启前完全失效——这是从 macOS Big Sur 到 macOS 26 的已知问题。GlobeSwitch 在你松开 🌐 的瞬间立即切换输入源。单击在两种主要语言间切换，快速双击切换到第三种语言。免费、开源、离线运行。欢迎提交 pull request！

### 日本語
Mac の 🌐（fn）キーで入力ソースを切り替えると、数秒遅れたり、一度押しても反応しなかったり、再起動するまで効かなくなったりします。macOS Big Sur から macOS 26 まで続く既知の問題です。GlobeSwitch は 🌐 を離した瞬間に入力ソースを即座に切り替えます。1回タップで2つのメイン言語を切り替え、素早いダブルタップで3つ目の言語に。無料・オープンソース・オフライン動作。プルリクエスト歓迎！

### 한국어
Mac의 🌐(fn) 키로 입력 소스를 바꾸면 몇 초씩 지연되거나, 첫 번째 누름에 반응하지 않거나, 재시동할 때까지 작동하지 않습니다. macOS Big Sur부터 macOS 26까지 이어진 알려진 문제입니다. GlobeSwitch는 🌐 키를 떼는 순간 즉시 입력 소스를 전환합니다. 한 번 탭하면 두 주요 언어를 전환하고, 빠르게 두 번 탭하면 세 번째 언어를 선택합니다. 무료, 오픈 소스, 오프라인 작동. Pull request를 환영합니다!

## 🇺🇦 Support Ukraine

GlobeSwitch is made in Ukraine. Russia is waging a war of aggression against Ukraine: every day it kills civilians and destroys homes, hospitals and power plants. Russia is a terrorist state.

If GlobeSwitch is useful to you, please support Ukraine:

- **[UNITED24](https://u24.gov.ua)** — the official fundraising platform of Ukraine: defense, medical aid, rebuilding.
- **[Sternenko Community Foundation](https://www.sternenkofund.org/en)** (Rusoriz) — FPV and interceptor drones for Ukrainian defenders.

GlobeSwitch зроблено в Україні. Росія веде загарбницьку війну проти України, росія — держава-терорист. Якщо додаток вам корисний — підтримайте Україну через [UNITED24](https://u24.gov.ua) або [фонд «Спільнота Стерненка»](https://www.sternenkofund.org) («Русоріз»).

**Слава Україні! Героям слава!**

## License

[MIT](LICENSE)
