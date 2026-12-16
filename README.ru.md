# Шаблон подписки PasarGuard

Адаптивный шаблон страницы подписки для PasarGuard.

<p align="center">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/en.png" alt="English UI" width="40%">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/fa.png" alt="Persian UI" width="30%">
</p>

## Возможности

- Языки: `en`, `fa`, `zh`, `ru`
- Пользователь может менять язык в интерфейсе
- Адаптивная верстка
- Темный режим
- QR-код для ссылок подключения
- Копирование ссылок и конфигов в один клик, а Base64 доступен только в QR-модальном окне
- Ссылки WireGuard можно копировать как нативный конфиг и скачивать в формате `.conf`
- [Настройка внешнего вида](#appearance-customization)

## Совместимость

| Версия шаблона подписки | Версия панели PasarGuard |
| --- | --- |
| `v2` | `v3` |
| Остальные версии | `v2`, `v1` |

## Быстрая установка (рекомендуется)

GitHub Actions заранее собирает HTML-файлы для всех языков и сохраняет их в каталоге `dist/` репозитория. Сервер только скачивает готовый файл: Bun, Node.js, исходный код и сборка на сервере не требуются.

```sh
curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/install.sh | sudo bash -s -- --lang ru
```

Поддерживаемые значения `--lang`: `en`, `fa`, `zh`, `ru`. Чтобы установить сборку из другой ветки или тега, содержащего готовые файлы, добавьте `--version <branch-or-tag>`.

## Установка вручную

```sh
sudo mkdir -p /var/lib/pasarguard/templates/subscription
sudo curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/dist/ru.html -o /var/lib/pasarguard/templates/subscription/index.html
```

Настройте PasarGuard в `/opt/pasarguard/.env`:

```dotenv
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

Перезапустите:

```sh
pasarguard restart
```

## Сборка из исходников

```sh
git clone https://github.com/dariche-vpn/pg-subscription-template.git
cd pg-subscription-template
bun install
VITE_FALLBACK_LANGUAGE=ru bun run build
```

Используйте собранный файл:

```sh
sudo cp dist/index.html /var/lib/pasarguard/templates/subscription/index.html
```

<a id="appearance-customization"></a>

## Настройка внешнего вида

Укажите это в `.env` и соберите заново:

```dotenv
VITE_PRIMARY_COLOR_LIGHT=oklch(0.48 0.11 250)
VITE_PRIMARY_COLOR_DARK=oklch(0.60 0.12 250)
VITE_BORDER_RADIUS=0.65rem
```

## Другие языки

- [English](README.md)
- [فارسی (Persian)](README.fa.md)
- [中文 (Chinese)](README.zh.md)
