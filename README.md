# PasarGuard Subscription Template

Responsive subscription page template for PasarGuard.

<p align="center">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/en.png" alt="English UI" width="40%">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/fa.png" alt="Persian UI" width="30%">
</p>

## Dariche Compact Dashboard

The Dariche edition prioritizes the information a subscriber opens the page to see. Account status, remaining validity, traffic usage, and subscription actions are grouped into a compact first-screen dashboard. Secondary content such as usage history and supported client apps stays below the primary account summary.

The layout adapts to phones, tablets, and desktop screens, with compact spacing, touch-friendly controls, RTL support, and the existing language/theme and configuration workflows preserved.

## Features

- Languages: `en`, `fa`, `zh`, `ru`
- User can switch language in UI
- Responsive layout
- Dark mode
- QR code for connection links
- Copy links/configs in one click, with Base64 copy available only in the QR modal
- WireGuard links can be copied as native config or downloaded as `.conf`
- [Appearance customization](#appearance-customization)

## Compatibility

| Subscription Template | PasarGuard Panel |
| --- | --- |
| `v2` | `v3` |
| Other versions | `v2`, `v1` |

## One-Line Install / Update

GitHub Actions builds all language variants and commits the ready-to-install HTML files into `dist/`. The server only downloads the selected HTML file; it does not need Bun, Node.js, source code, or a build step.

Install the latest Dariche subscription template in PasarGuard (Persian fallback):

```bash
curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/install.sh | sudo bash -s -- --lang fa
```

Optional: change `fa` to `en`, `zh`, or `ru`. To install from another branch or tag that already contains built files, append `--version <branch-or-tag>`.

## Manual Install

For the Persian build:

```sh
sudo mkdir -p /var/lib/pasarguard/templates/subscription
sudo curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/dist/fa.html -o /var/lib/pasarguard/templates/subscription/index.html
```

Configure PasarGuard in `/opt/pasarguard/.env`:

```dotenv
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

Restart:

```sh
pasarguard restart
```

## Build From Source

```sh
git clone https://github.com/dariche-vpn/pg-subscription-template.git
cd pg-subscription-template
bun install
VITE_FALLBACK_LANGUAGE=fa bun run build
```

Use the built file:

```sh
sudo cp dist/index.html /var/lib/pasarguard/templates/subscription/index.html
```

<a id="appearance-customization"></a>

## Appearance Customization

Set these in `.env` and build again:

```dotenv
VITE_PRIMARY_COLOR_LIGHT=oklch(0.48 0.11 250)
VITE_PRIMARY_COLOR_DARK=oklch(0.60 0.12 250)
VITE_BORDER_RADIUS=0.65rem
```

## Other Languages

- [فارسی (Persian)](README.fa.md)
- [Русский (Russian)](README.ru.md)
- [中文 (Chinese)](README.zh.md)
