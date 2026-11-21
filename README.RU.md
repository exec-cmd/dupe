<div align="center">
  <img src="assets/logo.svg" alt="dupe" width="360">

  **Поиск и удаление дубликатов файлов по содержимому. Быстро, компактно, один бинарник.**

  [![CI](https://github.com/exec-cmd/dupe/actions/workflows/ci.yml/badge.svg)](https://github.com/exec-cmd/dupe/actions/workflows/ci.yml)
  [![Release](https://img.shields.io/github/v/release/exec-cmd/dupe)](https://github.com/exec-cmd/dupe/releases)
  [![Go](https://img.shields.io/badge/Go-1.27-00ADD8?logo=go&logoColor=white)](https://go.dev)
  [![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

  [English](README.md) · **Русский**
</div>

---

## О проекте

`dupe` обходит каталог, считает SHA-256 каждого файла и удаляет все файлы, содержимое которых уже встречалось. Остаётся первый найденный файл.

> [!WARNING]
> Удаление **безвозвратное**. Режима «сухого прогона» и корзины нет. Сначала сделайте резервную копию.

## Установка

```sh
go install github.com/exec-cmd/dupe/cmd/dupe@latest
```

Или скачайте бинарник из [Releases](https://github.com/exec-cmd/dupe/releases).

Сборка из исходников:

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

```sh
dupe dedup ~/Downloads        # только верхний уровень
dupe dedup ~/Photos -d 3      # три уровня вглубь
```

## Разработка

```sh
make test   # fmt + vet + test
make build
```

## Лицензия

[MIT](LICENSE)
