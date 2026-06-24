# jcooksh/homebrew-tap

Homebrew tap for [TurboFind](https://github.com/jcooksh/turbofind) — a private,
fully-local semantic file search app for macOS.

```bash
brew install --cask jcooksh/tap/turbofind
```

This builds TurboFind from source (it drives a local Python + ML engine that
lives in `~/turbofind`), so the first install takes a few minutes while it sets
up a virtualenv and downloads dependencies. After that, the in-app **Update**
button keeps it current — no need to reinstall.

One-time after install: **System Settings → Privacy & Security → Full Disk
Access** → add `~/turbofind/menubar/TurboFind.app` and switch it on.

Uninstall: `brew uninstall --cask turbofind` (add `--zap` to also remove
`~/turbofind` and the index).
