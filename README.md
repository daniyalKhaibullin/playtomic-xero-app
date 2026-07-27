# Playtomic → Xero — Download

The desktop app that turns a Playtomic Manager export into ready-to-post Xero
draft invoices, reconciled to the penny. **No technical knowledge needed.**

**Русская версия ниже ↓**

---

## 🪟 Windows (for accountants)

1. Go to the **[latest release](../../releases/latest)** page.
2. Under **Assets**, click **`Playtomic.Xero.Windows.zip`** — it downloads.
3. In your Downloads folder, right-click the zip → **Extract All…** → Extract.
4. Open the extracted **Playtomic Xero** folder and double-click
   **`Playtomic Xero.exe`**.
5. *First time only:* if Windows says **"Windows protected your PC"**, click
   **More info**, then **Run anyway**. (The app is safe — this warning appears
   for any new app that isn't signed by a big vendor yet.)
6. Your browser opens the control panel. That page **is** the app.

Everything the app saves lives in `C:\Users\<your name>\PlaytomicXero`.

## 🍎 macOS

Open the **Terminal** app (⌘-Space, type "Terminal"), paste this one line, and
press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/daniyalKhaibullin/playtomic-xero-app/main/install.sh | bash
```

That downloads the app into **Applications** and opens it — no security
warnings, nothing else to do. (Downloading the zip by browser also works, but
then macOS quarantines it and you'd have to run
`xattr -cr "/Applications/Playtomic Xero.app"` yourself — the one-liner above
avoids all that.)

## 📖 How to use it

Full step-by-step guides are attached to every release under **Assets**:
- **`guide_en.html`** — English
- **`guide_ru.html`** — Русский

Download the guide, double-click it — it opens in your browser.

The short version: export the month from Playtomic Manager (**Payments**,
filter **Payment method = online**) → drop the CSV into the app's
**"Reconcile payments → Xero"** step → check everything is green → post as
**drafts** to Xero → approve them in Xero.

## ⚠️ Known Playtomic data limitations

Playtomic's API (used by every integration on the market, including this one
and BreakingPoint) is missing some data that Playtomic Manager shows:
membership purchases, racket/ball itemisation, and parts of multi-booking
checkouts. **This app therefore builds invoices from the Manager report you
upload — the complete source — and uses the API only as a cross-check.**
Every difference is shown and explained in the app, down to the penny.

---

# 🇷🇺 Playtomic → Xero — Скачать

Настольное приложение, которое превращает выгрузку из Playtomic Manager в
готовые черновики счетов Xero, со сверкой до копейки. **Технические знания не
требуются.**

## 🪟 Windows (для бухгалтеров)

1. Откройте страницу **[последнего релиза](../../releases/latest)**.
2. В разделе **Assets** нажмите **`Playtomic.Xero.Windows.zip`** — файл скачается.
3. В папке «Загрузки» щёлкните zip правой кнопкой → **Извлечь всё…** → Извлечь.
4. Откройте извлечённую папку **Playtomic Xero** и дважды щёлкните
   **`Playtomic Xero.exe`**.
5. *Только в первый раз:* если Windows сообщит **«Windows защитил ваш
   компьютер»**, нажмите **Подробнее**, затем **Выполнить в любом случае**.
   (Приложение безопасно — это предупреждение показывается любому новому
   приложению без подписи крупного издателя.)
6. Браузер откроет панель управления. Эта страница **и есть** приложение.

Все данные приложения хранятся в `C:\Users\<имя>\PlaytomicXero`.

## 🍎 macOS

Откройте программу **Терминал** (⌘-Пробел, наберите «Terminal»), вставьте одну
строку и нажмите Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/daniyalKhaibullin/playtomic-xero-app/main/install.sh | bash
```

Она скачает приложение в **Программы** и откроет его — без предупреждений
безопасности.

## 📖 Инструкция

Подробные руководства прикреплены к каждому релизу в разделе **Assets**:
**`guide_ru.html`** (русский) и **`guide_en.html`** (английский). Скачайте и
откройте двойным щелчком.

Коротко: выгрузите месяц из Playtomic Manager (**Payments**, фильтр
**Payment method = online**) → перетащите CSV в шаг **«Сверка платежей →
Xero»** → убедитесь, что всё зелёное → отправьте **черновики** в Xero →
утвердите их в Xero.

## ⚠️ Известные ограничения данных Playtomic

API Playtomic (его используют все интеграции на рынке, включая эту и
BreakingPoint) не содержит части данных, которые показывает Playtomic Manager:
покупки абонементов, детализацию ракеток/мячей и часть оплат нескольких
бронирований одним чеком. **Поэтому приложение строит счета из загружаемого
вами отчёта Manager — полного источника, — а API использует только для
перекрёстной проверки.** Каждое расхождение показывается и объясняется в
приложении, до копейки.
