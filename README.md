# ✦ neovim config

A clean, minimal Neovim configuration built around LSP, fuzzy finding, and a custom colorscheme.

---

## ✦ Features

- **LSP** — zero-friction language server setup via `lsp-zero` + `mason`
- **Autoformat on save** — every LSP-attached buffer formats itself on write
- **Fuzzy finding** — fast file, buffer, and project-wide search with `fzf`
- **File tree** — `neo-tree` with dotfiles, hidden files, and gitignored files all visible
- **Session persistence** — `persisted.nvim` auto-saves and restores your workspace
- **Color highlighting** — inline color previews rendered as virtual text
- **Custom colorscheme** — `devgirl_colorscheme`, a hand-crafted local theme with matching `lualine`
- **Auto pairs & comments** — `nvim-autopairs` and `Comment.nvim` for a smooth editing experience
- **Smart indentation** — `vim-sleuth` auto-detects and adapts to each file's indent style

---

## ✦ Keybindings

### Navigation

| Key             | Action                                                         |
| --------------- | -------------------------------------------------------------- |
| `Alt + h/j/k/l` | Move between splits (works in insert, normal, and visual mode) |
| `→` / `←`       | Next / previous tab                                            |
| `<Leader> e`    | Toggle file tree (Neo-tree)                                    |

### Fuzzy Finding

| Key                | Action                      |
| ------------------ | --------------------------- |
| `<Leader><Leader>` | Find files                  |
| `<Leader>,`        | Find open buffers           |
| `<Leader>/`        | Search project with ripgrep |

### LSP

| Key          | Action                |
| ------------ | --------------------- |
| `gd`         | Go to definition      |
| `ga`         | Go to implementation  |
| `K`          | Hover documentation   |
| `<Leader>rn` | Rename all references |

> `<Leader>` is set to `Space`.

---

## ✦ Language Servers

Installed and managed automatically via Mason:

- `clangd` — C / C++
- `html` — HTML
- `jsonls` — JSON
- `eslint` — JavaScript / TypeScript linting
- `oxfmt` / `oxlint` — Oxc toolchain
- `lua_ls` — Lua

---

## ✦ Plugins

| Plugin                                                                         | Purpose                          |
| ------------------------------------------------------------------------------ | -------------------------------- |
| [fzf.vim](https://github.com/junegunn/fzf.vim)                                 | Fuzzy file/buffer/project search |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)                | File explorer                    |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs)                     | Auto-close brackets and quotes   |
| [Comment.nvim](https://github.com/numToStr/Comment.nvim)                       | Toggle comments                  |
| [vim-sleuth](https://github.com/tpope/vim-sleuth)                              | Auto-detect indentation          |
| [lsp-zero.nvim](https://github.com/VonHeikemen/lsp-zero.nvim)                  | LSP + completion setup           |
| [mason.nvim](https://github.com/williamboman/mason.nvim)                       | LSP server installer             |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)                                | Completion engine                |
| [persisted.nvim](https://github.com/olimorris/persisted.nvim)                  | Session save/restore             |
| [nvim-highlight-colors](https://github.com/brenoprata10/nvim-highlight-colors) | Inline color previews            |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)                   | Status line                      |

---

## ✦ Installation

```bash
# Back up your existing config if needed
mv ~/.config/nvim ~/.config/nvim.bak

# Clone this repo
git clone https://github.com/yourusername/nvim-config ~/.config/nvim

# Start Neovim — lazy.nvim will bootstrap itself and install all plugins
nvim
```

> On first launch, Mason will install the configured language servers automatically.

---

## ✦ Requirements

- Neovim `>= 0.9`
- `git`
- `ripgrep` (for `<Leader>/` project search)
- `fzf` (installed automatically as a dependency)
- A [Nerd Font](https://www.nerdfonts.com/) for file icons in Neo-tree
