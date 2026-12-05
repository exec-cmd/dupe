<div align="center">
  <img src="assets/logo.svg" alt="Логотип dupe" width="128" />
  <h1>dupe</h1>
  <p>Поиск и удаление дубликатов файлов по содержимому. Быстро, компактно, один бинарник.</p>

  <p>
    <a href="https://github.com/exec-cmd/dupe/actions/workflows/ci.yml"><img src="https://github.com/exec-cmd/dupe/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
    <a href="https://github.com/exec-cmd/dupe/releases"><img src="https://img.shields.io/github/v/release/exec-cmd/dupe" alt="Release" /></a>
    <a href="https://go.dev"><img src="https://img.shields.io/badge/Go-1.27-00ADD8?logo=go&logoColor=white" alt="Go 1.27" /></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT" /></a>
  </p>

  <p>
    <a href="README.md">English</a> · <strong>Русский</strong>
    &nbsp;|&nbsp;
    <a href="#установка">Установка</a> · <a href="#использование">Использование</a> · <a href="https://github.com/exec-cmd/dupe/releases">Релизы</a>
  </p>
</div>

## О программе

`dupe` сканирует каталог, считает SHA-256 для каждого файла и удаляет все файлы, содержимое которых уже встречалось. Первый найденный файл сохраняется.

- **Сравнение по содержимому** — файлы сопоставляются по SHA-256 независимо от имён.
- **Управляемая рекурсия** — глубина обхода задаётся через `-d` / `--depth` (`0` = только целевой каталог).
- **Один бинарник** — без внешних зависимостей, готовые сборки для Linux, macOS и Windows.

> [!WARNING]
> Удаление **необратимо**. Нет режима пробного запуска и корзины. Сделайте резервную копию перед запуском.

## Скриншоты

<p align="center">
  <img src="assets/screenshots/dedup.png" alt="Удаление дубликатов в dupe" width="820" />
</p>

<p align="center">
  <img src="assets/screenshots/help.png" alt="Справка CLI dupe" width="820" />
</p>

## Установка

### Linux / macOS

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/dupe/main/install.sh | sh
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/exec-cmd/dupe/main/install.ps1 | iex
```

Интерактивный установщик определяет платформу, позволяет подтвердить или изменить каталог установки (`~/.local/bin` на Linux/macOS, `%LOCALAPPDATA%\dupe` на Windows) и скачивает актуальный бинарник.

### Другие способы

**GitHub Releases:** скачайте готовый бинарник со страницы [релизов](https://github.com/exec-cmd/dupe/releases).

**Go install:**

```sh
go install github.com/exec-cmd/dupe/cmd/dupe@latest
```

**Сборка из исходников:**

```sh
git clone https://github.com/exec-cmd/dupe.git
cd dupe
make build        # -> build/bin/dupe
```

## Использование

```sh
dupe dedup <dir> [flags]
```

| Флаг | По умолчанию | Описание |
| --- | --- | --- |
| `-d`, `--depth` | `0` | Глубина обхода подкаталогов (`0` = только целевой каталог). |

```sh
dupe dedup ~/Downloads        # только верхний уровень
dupe dedup ~/Photos -d 3      # до трёх уровней вглубь
```
