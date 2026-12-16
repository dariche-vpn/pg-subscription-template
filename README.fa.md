# قالب اشتراک PasarGuard

قالب صفحه اشتراک واکنش‌گرا برای PasarGuard.

<p align="center">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/en.png" alt="English UI" width="40%">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/fa.png" alt="Persian UI" width="30%">
</p>

## نسخه اختصاصی دریچه: داشبورد فشرده

در نسخه دریچه، اولویت با اطلاعاتی است که کاربر برای دیدن آن‌ها صفحه اشتراک را باز می‌کند: وضعیت حساب، زمان باقی‌مانده، حجم کل و مصرف‌شده و حجم باقی‌مانده، به‌همراه دسترسی سریع به لینک اشتراک، کپی و QR. نمودار مصرف و فهرست اپلیکیشن‌ها در بخش‌های ثانویه قرار می‌گیرند تا محتوای اصلی در همان نمایش اول قابل مشاهده باشد.

چیدمان برای موبایل، تبلت و دسکتاپ واکنش‌گرا شده و فاصله‌گذاری فشرده، کنترل‌های مناسب لمس و پشتیبانی RTL را در کنار امکانات فعلی زبان‌ها، پوسته و مدیریت کانفیگ‌ها حفظ می‌کند.

## امکانات

- زبان‌ها: `en`، `fa`، `zh`، `ru`
- امکان تغییر زبان توسط کاربر
- طراحی واکنش‌گرا
- حالت تاریک
- QR برای لینک‌های اتصال
- کپی لینک و کانفیگ با یک کلیک، با امکان کپی Base64 فقط در مودال QR
- لینک‌های WireGuard به صورت کانفیگ اصلی هم قابل کپی و دانلود با فرمت `.conf` هستند
- [شخصی‌سازی ظاهر](#appearance-customization)

## سازگاری

| نسخه قالب اشتراک | نسخه پنل PasarGuard |
| --- | --- |
| `v2` | `v3` |
| سایر نسخه‌ها | `v2`، `v1` |

## نصب یک‌خطی (پیشنهادی)

GitHub Actions همه زبان‌ها را از قبل build می‌کند و فایل‌های HTML آماده را در پوشه `dist/` مخزن قرار می‌دهد. سرور فقط فایل آماده را دانلود و جایگزین می‌کند؛ بنابراین نیازی به Bun، Node.js، دریافت سورس یا build روی سرور نیست.

برای نصب یا به‌روزرسانی آخرین نسخه قالب دریچه با زبان پیش‌فرض فارسی:

```bash
curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/install.sh | sudo bash -s -- --lang fa
```

برای زبان دیگر، `fa` را با `en`، `zh` یا `ru` جایگزین کنید. برای نصب از شاخه یا تگی که فایل‌های buildشده را دارد، گزینه `--version <branch-or-tag>` را اضافه کنید.

## نصب دستی

برای نسخه فارسی:

```sh
sudo mkdir -p /var/lib/pasarguard/templates/subscription
sudo curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/dist/fa.html -o /var/lib/pasarguard/templates/subscription/index.html
```

تنظیم PasarGuard در فایل `/opt/pasarguard/.env`:

```dotenv
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

راه‌اندازی مجدد:

```sh
pasarguard restart
```

## ساخت از سورس

```sh
git clone https://github.com/dariche-vpn/pg-subscription-template.git
cd pg-subscription-template
bun install
VITE_FALLBACK_LANGUAGE=fa bun run build
```

استفاده از فایل ساخته‌شده:

```sh
sudo cp dist/index.html /var/lib/pasarguard/templates/subscription/index.html
```

<a id="appearance-customization"></a>

## شخصی‌سازی ظاهر

این مقادیر را در `.env` تنظیم کنید و دوباره build بگیرید:

```dotenv
VITE_PRIMARY_COLOR_LIGHT=oklch(0.48 0.11 250)
VITE_PRIMARY_COLOR_DARK=oklch(0.60 0.12 250)
VITE_BORDER_RADIUS=0.65rem
```

## زبان‌های دیگر

- [English](README.md)
- [Русский (Russian)](README.ru.md)
- [中文 (Chinese)](README.zh.md)
