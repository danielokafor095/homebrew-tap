# homebrew-tap

Personal Homebrew tap for macOS apps and tools.

## Usage

Install directly without adding the tap first:

```bash
brew install --cask danielokafor095/tap/macfancurve
```

Or add the tap once and install any app from it:

```bash
brew tap danielokafor095/tap
brew install --cask macfancurve
```

## Available Casks

| Cask | Description | Homepage |
| --- | --- | --- |
| `macfancurve` | Open-source fan curve controller and thermal monitor for Apple Silicon Macs (macOS 15.7+) | [MacFanCurve](https://github.com/danielokafor095/macfancurve) |

## Uninstall

```bash
brew uninstall --cask macfancurve
```

To also remove saved profiles and thermal history:

```bash
brew uninstall --cask --zap macfancurve
```
