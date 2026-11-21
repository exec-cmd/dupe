<div align="center">
  <img src="assets/logo.svg" alt="dupe" width="360">

  **Find and remove duplicate files by content. Fast, tiny, one binary.**

  [![CI](https://github.com/exec-cmd/dupe/actions/workflows/ci.yml/badge.svg)](https://github.com/exec-cmd/dupe/actions/workflows/ci.yml)
  [![Release](https://img.shields.io/github/v/release/exec-cmd/dupe)](https://github.com/exec-cmd/dupe/releases)
  [![Go](https://img.shields.io/badge/Go-1.27-00ADD8?logo=go&logoColor=white)](https://go.dev)
  [![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

  **English** · [Русский](README.RU.md)
</div>

---

## About

`dupe` scans a directory, hashes every file with SHA-256, and deletes every file whose content was already seen. The first file found is kept.

> [!WARNING]
> Deletion is **permanent**. There is no dry run and no trash. Back up the directory first.

## Install

```sh
go install github.com/exec-cmd/dupe/cmd/dupe@latest
```

Or download a binary from [Releases](https://github.com/exec-cmd/dupe/releases).

Build from source:

```sh
git clone https://github.com/exec-cmd/dupe && cd dupe
make build        # -> build/bin/dupe
```

## Usage

```sh
dupe dedup <dir> [-d <depth>]
```

| Flag | Default | Meaning |
|------|---------|---------|
| `-d`, `--depth` | `0` | How many levels of subdirectories to descend into. `0` = only `<dir>` itself. |

```sh
dupe dedup ~/Downloads        # top level only
dupe dedup ~/Photos -d 3      # three levels down
```

## Development

```sh
make test   # fmt + vet + test
make build
```

## License

[MIT](LICENSE)
