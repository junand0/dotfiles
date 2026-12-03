# ~/.config/zellij/config.kdl

Zellij starts **locked**: every key goes to the program in the focused pane
(Neovim, zsh, Claude Code). Press `Ctrl g` to talk to Zellij. The shortcuts
below run once and return to locked mode.

## Without unlocking

| Key | Action |
| --- | --- |
| `Alt h` / `Alt l` | Focus the pane on the left / right (switches tab at the edge) |

## After `Ctrl g`

| Key | Action |
| --- | --- |
| `h` `j` `k` `l` | Focus pane |
| `v` / `-` | Split right / down |
| `x` | Close pane |
| `z` | Zoom pane |
| `f` | Toggle floating panes |
| `c` | New tab |
| `H` / `L` | Previous / next tab |
| `1`–`9` | Go to tab |
| `[` | Scroll mode: `j`/`k`, `d`/`u`, `f` search, `e` open scrollback in Neovim |
| `w` | Session manager |
| `d` | Detach (`zellij attach` to return) |
| `Ctrl g` | Send a literal `Ctrl g` to the program |
| `Esc` / `Enter` | Back to locked mode |
| `Ctrl q` | Quit Zellij |

The `unlock-first` preset's mode keys also work after `Ctrl g`: `p` pane,
`t` tab, `r` resize, `s` scroll, `o` session, `m` move. The status bar lists
each mode's keys.

## Keys left to other tools

The preset binds several `Alt` shortcuts even while locked. These are unbound
so the programs inside Zellij receive them:

- `Alt j` / `Alt k`: LazyVim line moves
- `Alt f`, `Alt` + arrows: zsh word motions
- `Alt n`, `Alt i`, `Alt o`, `Alt p`, `Alt =`, `Alt -`, `Alt [`, `Alt ]`
