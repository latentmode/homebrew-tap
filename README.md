# LatentMode Homebrew Tap

Install [Latent Chat, Scenes and Agent](https://github.com/latentmode/apps), [Nosedive](https://github.com/latentmode/nosedive) and [Flint](https://github.com/latentmode/flint) on Apple Silicon. Choose the cask for each app you want.

## Latent apps

Each app requires macOS 14 Sonoma or later and includes the local runner. You can use them independently or together.

| App | Homebrew cask |
| --- | --- |
| [Latent Chat](https://github.com/latentmode/apps#latent-chat) | `brew install --cask latentmode/tap/latent-chat` |
| [Latent Scenes](https://github.com/latentmode/apps#latent-scenes) | `brew install --cask latentmode/tap/latent-scenes` |
| [Latent Agent](https://github.com/latentmode/apps#latent-agent) | `brew install --cask latentmode/tap/latent-agent` |

Open an app from Applications and go to Settings to [connect a model](https://github.com/latentmode/apps#connect-a-model). If you install more than one app, update them together so they share the same runner version.

## Nosedive

Control what’s on your screen by talking or typing. Requires macOS 26.4 or later.

```bash
brew install --cask latentmode/tap/nosedive
```

## Flint

For local inference on an M3–M6 Mac with macOS 26.4 or later, install Flint separately.

```bash
brew install --cask latentmode/tap/flint
```

The cask installs `/Applications/Flint.app` and adds the `flint` CLI to your `PATH`. Start the local server from the menu bar or use `flint serve`.
