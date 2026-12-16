# PasarGuard 订阅模板

PasarGuard 的响应式订阅页面模板。

<p align="center">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/en.png" alt="English UI" width="40%">
  <img src="https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/refs/heads/main/screenshots/fa.png" alt="Persian UI" width="30%">
</p>

## 功能

- 语言：`en`、`fa`、`zh`、`ru`
- 用户可在界面中切换语言
- 响应式布局
- 深色模式
- 连接链接 QR 码
- 一键复制链接和配置，Base64 复制仅在 QR 弹窗中提供
- WireGuard 链接可复制为原生配置，也可下载为 `.conf`
- [外观自定义](#appearance-customization)

## 兼容性

| 订阅模板版本 | PasarGuard 面板版本 |
| --- | --- |
| `v2` | `v3` |
| 其他版本 | `v2`、`v1` |

## 快速安装（推荐）

GitHub Actions 会预先构建所有语言版本，并将可直接安装的 HTML 文件提交到仓库的 `dist/` 目录。服务器只需下载对应文件，无需安装 Bun、Node.js、下载源码或在服务器上构建。

```sh
curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/install.sh | sudo bash -s -- --lang zh
```

`--lang` 支持：`en`、`fa`、`zh`、`ru`。如需安装其他分支或标签中的构建版本，请添加 `--version <branch-or-tag>`，且该版本必须包含已构建的文件。

## 手动安装

```sh
sudo mkdir -p /var/lib/pasarguard/templates/subscription
sudo curl -fsSL https://raw.githubusercontent.com/dariche-vpn/pg-subscription-template/main/dist/zh.html -o /var/lib/pasarguard/templates/subscription/index.html
```

在 `/opt/pasarguard/.env` 中配置 PasarGuard：

```dotenv
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/pasarguard/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

重启：

```sh
pasarguard restart
```

## 从源码构建

```sh
git clone https://github.com/dariche-vpn/pg-subscription-template.git
cd pg-subscription-template
bun install
VITE_FALLBACK_LANGUAGE=zh bun run build
```

使用生成的文件：

```sh
sudo cp dist/index.html /var/lib/pasarguard/templates/subscription/index.html
```

<a id="appearance-customization"></a>

## 外观自定义

在 `.env` 中设置下面的值，然后重新构建：

```dotenv
VITE_PRIMARY_COLOR_LIGHT=oklch(0.48 0.11 250)
VITE_PRIMARY_COLOR_DARK=oklch(0.60 0.12 250)
VITE_BORDER_RADIUS=0.65rem
```

## 其他语言

- [English](README.md)
- [فارسی (Persian)](README.fa.md)
- [Русский (Russian)](README.ru.md)
