<div align="center">
  <img src="assets/logo.svg" alt="dupe logo" width="128" />
  <h1>dupe</h1>
  <p>Find and remove duplicate files by content. Fast, tiny, one binary.</p>

  <p>
    <a href="https://github.com/exec-cmd/dupe/actions/workflows/ci.yml"><img src="https://github.com/exec-cmd/dupe/actions/workflows/ci.yml/badge.svg" alt="CI" /></a>
    <a href="https://github.com/exec-cmd/dupe/releases"><img src="https://img.shields.io/github/v/release/exec-cmd/dupe" alt="Release" /></a>
    <a href="https://go.dev"><img src="https://img.shields.io/badge/Go-1.27-00ADD8?logo=go&logoColor=white" alt="Go 1.27" /></a>
    <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT" /></a>
  </p>

  <p>
    <strong>English</strong> · <a href="README.RU.md">Русский</a>
    &nbsp;|&nbsp;
    <a href="#install">Install</a> · <a href="#usage">Usage</a> · <a href="https://github.com/exec-cmd/dupe/releases">Releases</a>
  </p>
</div>

## About

`dupe` scans a directory, hashes every file with SHA-256, and deletes every file whose content was already seen. The first file found is kept.

- **Content-based matching** — compares files by SHA-256 hash, ignoring filenames.
- **Controlled recursion** — set traversal depth with `-d` / `--depth` (`0` = target directory only).
- **Single binary** — zero runtime dependencies, prebuilt for Linux, macOS, and Windows.

> [!WARNING]
> Deletion is **permanent**. There is no dry run and no trash. Back up the directory first.

## Screenshots

<p align="center">
  <img src="assets/screenshots/dedup.png" alt="dupe deduplication" width="820" />
</p>

<p align="center">
  <img src="assets/screenshots/help.png" alt="dupe CLI help" width="820" />
</p>

## Install

### Linux / macOS

```sh
curl -fsSL https://raw.githubusercontent.com/exec-cmd/dupe/main/install.sh | sh
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/exec-cmd/dupe/main/install.ps1 | iex
```

The interactive installer detects your platform, lets you confirm or change the target directory (`~/.local/bin` on Linux/macOS, `%LOCALAPPDATA%\dupe` on Windows), and downloads the latest release binary.

### Other methods

**GitHub Releases:** download a prebuilt binary from [Releases](https://github.com/exec-cmd/dupe/releases).

**Go install:**

```sh
go install github.com/exec-cmd/dupe/cmd/dupe@latest
```

**Build from source:**

```sh
git clone https://github.com/exec-cmd/dupe.git
cd dupe
make build        # -> build/bin/dupe
```

## Usage

```sh
dupe dedup <dir> [flags]
```

| Flag | Default | Description |
| --- | --- | --- |
| `-d`, `--depth` | `0` | Subdirectory depth to descend into (`0` = target directory only). |

```sh
dupe dedup ~/Downloads        # top level only
dupe dedup ~/Photos -d 3      # three levels down
```
