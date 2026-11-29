# superlucky84/tap

Homebrew tap for superlucky84's apps.

## portwatch

Menu bar app that lists local dev servers and stops them through their manager.
Apple Silicon, macOS 15 or later.

```sh
brew install --cask superlucky84/tap/portwatch
```

The app is ad-hoc signed and not notarized. On first launch macOS blocks it:
open System Settings → Privacy & Security and choose **Open Anyway**.

Update with `brew upgrade --cask portwatch`, remove with `brew uninstall --cask portwatch`.

## wmux

Control tower for AI agent CLI sessions (Codex CLI, Claude Code, Antigravity) in tmux.
macOS (Apple Silicon and Intel), tmux 3.4 or later.

```sh
brew install superlucky84/tap/wmux
brew services start wmux   # the control daemon (launchd)
wmux setup                 # check tmux, the agent CLIs and their logins
wmux keys install          # tmux popup key (prefix + F12)
```

Update with `brew upgrade wmux` and `brew services restart wmux`; remove with `wmux keys remove`,
`brew services stop wmux` and `brew uninstall wmux`. Source and documentation:
[superlucky84/wmux](https://github.com/superlucky84/wmux).
