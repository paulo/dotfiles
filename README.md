# dotfiles

My dotfiles, based on the 3 things I value the most when working on the terminal:

- Editing capabilities
- Accessibility
- Performance

These are not set up to cover everyone's needs. In fact, they relate to my current work and change every other week.

If you like what you see and plan on using it, please first take a look at the settings themselves, since you'll be using them at your own risk.

## Overview

The aim is for the workspace to be simple enough that it's not full of clutter but still shows everything needed at any given time.

![overview](img/overview.png)

- Terminal: [Kitty](https://sw.kovidgoyal.net/kitty/) + [Tmux](https://github.com/tmux/tmux)
    - Theme: based on [Nord](https://github.com/nordtheme/nord)
    - Shell: [Zsh](https://www.zsh.org/) + [Zinit](https://github.com/zdharma-continuum/zinit), with the [Pure](https://github.com/sindresorhus/pure) prompt
    - Font: [Source Code Pro for Powerline](https://github.com/powerline/fonts/tree/master/SourceCodePro)
- Editor: [Nvim](https://neovim.io/) ([my notes and bindings](doc/nvim/README.md)), and [Zed](https://zed.dev/) with similar settings
- AI: [Claude Code](https://claude.com/claude-code), with its sessions tracked in the tmux tabs
- macOS: [Better Touch Tool](https://folivora.ai/), to move around the OS in the same manner I move around the terminal and text editor

### Tmux

The prefix is the backtick. Most bindings also work without it, using Alt:

| Keys | Action |
|---|---|
| `Alt-t` or `Cmd-t` | New tab |
| `Alt-1`..`9` or `Cmd-1`..`9` | Go to a tab |
| `Alt-\|` and `Alt--` | Split the pane |
| `Alt-h/j/k/l` | Move between panes |
| `Alt-H/J/K/L` | Resize the pane |
| `Alt-n` | Go to the next Claude session that needs me, or else one that finished |
| `Alt-s` | List every session, with a preview |
| `Alt-r` | Search past Claude sessions from any folder, by title, folder or what I typed, and resume one in a new tab |
| `Alt-x` | Close the pane, and the tab if it's the last one |
| `Alt-q` | Close the tab |

The `Cmd` ones come from the Kitty config.

Each tab shows the title of its Claude session and what it's doing: `◆` needs me, `●` working, `✓` finished, `○` idle. The [hooks](ai/.claude/settings.json) in the `ai` package report it to a [script](tmux/.config/tmux/claude-sessions) in the `tmux` package, so install both.

Closing a pane or tab where Claude is running asks for confirmation first.

## Installation

### Packages

[Homebrew](https://brew.sh/) installs the tools:

```sh
brew bundle --file brew-config/Brewfile
```

### Dotfiles

[GNU Stow](https://www.gnu.org/software/stow/) manages the files, inspired by [Brandon Invergo's post](http://brandon.invergo.net/news/2012-05-26-using-gnu-stow-to-manage-your-dotfiles.html). Each directory is a package that gets symlinked into the home directory, except for `doc`, `img` and the ones that end in `-config`.

```sh
stow -t ~/ ai gh git kitty nvim tmux zed zsh  # Install
stow -D -t ~/ nvim                            # Remove
stow -R -t ~/ nvim                            # Refresh
```

Zinit and the nvim plugins install themselves the first time zsh and nvim open.

Work settings and secrets go in `~/.zsh_deps/private/work` and `~/.zsh_deps/private/secrets`, which git ignores.
