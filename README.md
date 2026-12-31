# homebrew-tap

```sh
brew install mineiro/tap/leech
brew install --cask mineiro/tap/morcego
```

## Gaffer

Stable:

```sh
brew install mineiro/tap/gaffer
brew install --cask mineiro/tap/gaffer-app
```

Preview (alpha, beta, RC and final releases):

```sh
brew trust --formula mineiro/tap/gaffer-preview  # Homebrew 7: once before using the alias
brew install mineiro/tap/gaffer@preview
brew install --cask mineiro/tap/gaffer-app@preview
```

For a one-command CLI install on macOS or Linux, use `brew install mineiro/tap/gaffer-preview` directly. `gaffer@preview` is an alias for that formula. Homebrew lists the service as `gaffer-preview`.

The cask installs the signed, notarized macOS app and works on its own. Use the same channel for both packages. [Switching channels](https://github.com/mineiro/gaffer#switching-channels) keeps your configuration.
