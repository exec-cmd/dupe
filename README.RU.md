<div align="center">
  <h1>dupe</h1>
  <img src="assets/logo.svg" alt="dupe" width="320" />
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

`dupe` обходит каталог, считает SHA-256 каждого файла и удаляет все файлы, содержимое которых уже встречалось. Остаётся первый найденный файл.

- **Сравнение по содержимому** — проверяет SHA-256 хеш, не зависит от имён файлов.
- **Управляемая глубина** — флаг `-d` / `--depth` задаёт глубину обхода (`0` = только сам каталог).
- **Один бинарник** — без внешних зависимостей, готовые сборки под Linux, macOS и Windows.

> [!WARNING]
> Удаление **безвозвратное**. Режима «сухого прогона» и корзины нет. Сначала сделайте резервную копию.

## Скриншоты

![Дедупликация в dupe](assets/screenshots/dedup.png)

![Справка dupe](assets/screenshots/help.png)

## Установка

### Linux / macOS

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/dupe/main/install.sh | sh
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/exec-cmd/dupe/main/install.ps1 | iex
```

Установщик позволяет подтвердить или указать каталог установки (по умолчанию `~/.local/bin` на Linux/macOS и `%LOCALAPPDATA%\dupe` на Windows) и скачивает готовый бинарник из релизов.

### Другие способы

**Go:**

```sh
go install github.com/exec-cmd/dupe/cmd/dupe@latest
```

**GitHub Releases:** скачайте готовый бинарник из [Releases](https://github.com/exec-cmd/dupe/releases).

**Сборка из исходников:**

```sh
git clone https://github.com/exec-cmd/dupe && cd dupe
make build        # -> build/bin/dupe
```

## Использование

```sh
dupe dedup <dir> [-d <depth>]
```

| Флаг | По умолчанию | Значение |
|------|--------------|----------|
| `-d`, `--depth` | `0` | На сколько уровней вложенных каталогов спускаться. `0` = только сам `<dir>`. |

Примеры:

```sh
dupe dedup ~/Downloads        # только верхний уровень
dupe dedup ~/Photos -d 3      # три уровня вглубь
```
