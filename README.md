# homebrew-tap

Personal Homebrew tap for tools maintained or mirrored by [mrasong](https://github.com/mrasong).

## Usage

```bash
# Add this tap once
brew tap mrasong/tap

# Install a formula
brew install mrasong/tap/<formula>

# Upgrade installed formulas
brew update && brew upgrade mrasong/tap/<formula>
```

## Supported Platforms

- macOS (Apple Silicon / Intel)
- Linux (ARM64 / AMD64)

## Formulas

| Formula | Description | Install |
| --- | --- | --- |
| [temo](https://github.com/mrasong/temo) | Minimal CLI and server for temporary HTML and Markdown pages with true deletion | `brew install mrasong/tap/temo` |
| [godns](https://github.com/TimothyYe/godns) | Self-hosted dynamic DNS (DDNS) client with multi-provider support and a built-in web panel | `brew install mrasong/tap/godns` |

## Formula Notes

### temo

- Quick start: `temo --help` (CLI client) or `temo serve` (self-hosted SQLite server).
- `Formula/temo.rb` is automatically updated by GoReleaser when a new release of [mrasong/temo](https://github.com/mrasong/temo) is published.

### godns

Configure:

- Apple Silicon Mac: `vi /opt/homebrew/etc/godns.yaml`
- Intel Mac / Linux: `vi /usr/local/etc/godns.yaml`

See [godns sample config](https://github.com/TimothyYe/godns/blob/master/config.yaml) for available options.

Service:

```bash
brew services start godns
brew services stop godns
brew services restart godns
```

`Formula/godns.rb` is automatically updated via GitHub Actions when a new godns release is published. See [workflow](.github/workflows/update-godns.yml).

## License

[MIT](./LICENSE)
