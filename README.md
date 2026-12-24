# Neovim Config

Personal setup built on Neovim's built-in `vim.pack` package manager. Optimized
for TypeScript/JSX, Go, Lua, C/C++, and Python, with the native LSP client,
treesitter, folding, completion, formatting and git integration.

## Rust

Install `rust-analyzer` and ensure `cargo`, `rustfmt`, and `cargo-clippy`
are on your `PATH`. On Homebrew, use `brew install rust rust-analyzer`.
Rust files are formatted with `rustfmt`, and rust-analyzer runs Clippy on save.

## Requirements

- Neovim >= 0.12
- Git, [ripgrep](https://github.com/BurntSushi/ripgrep) (`rg`)
- Node.js >= 18 and a C compiler (`cc`/`gcc`) for treesitter parsers
- [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter)
- A Nerd Font (for completion / statusline / breadcrumb icons)

```bash
brew install neovim git ripgrep node
npm install -g tree-sitter-cli
brew install --cask font-hack-nerd-font   # or any other Nerd Font
```

Linux: `apt install neovim git ripgrep nodejs build-essential` (a C compiler
ships with `build-essential`), then the `npm install -g tree-sitter-cli` line
above and a Nerd Font of your choice.

## Installation

```bash
git clone https://github.com/willyelm/nvim ~/.config/nvim
cd ~/.config/nvim
nvim
```

`vim.pack` installs the managed plugins on first launch and records them in
`nvim-pack-lock.json`. Restart Neovim once after the first install pass. On the
first start after that, nvim-treesitter installs parsers in the background
(`:TSUpdate` to refresh).

## LSP & formatters

Uses the **native LSP client**. Install the servers you need on your system:

```bash
# Go, Lua, C/C++, Python, Markdown language servers + formatters
brew install gopls lua-language-server marksman clangd pyright stylua \
  clang-format ruff

# Web (as needed)
npm install -g @vtsls/language-server vscode-langservers-extracted \
  yaml-language-server @tailwindcss/language-server @biomejs/biome \
  css-variables-language-server prettier @fsouza/prettierd

# Go formatter
go install golang.org/x/tools/cmd/goimports@latest
```

Formatting runs on save via **conform.nvim**: `biome` for JS/TS/JSON,
`prettierd` for CSS/HTML/YAML/Markdown, `goimports` for Go, `stylua` for Lua,
`clang-format` for C/C++, `ruff` for Python. SVG is also `prettierd` (prettier
has no SVG parser, so it's forced through the HTML one, which works because
real SVGs only use real SVG tag names); generic XML uses `xmllint --format`
instead, since prettier's HTML parser doesn't know which arbitrary XML tags
are block-level and leaves them squashed on one line. Needs `libxml2`
(`xmllint`) — ships with macOS, `apt install libxml2-utils` on
Debian/Ubuntu.

## Treesitter

Parsers install automatically for the languages in `plugin/treesitter.lua`.
For anything else:

```
:TSInstall <lang>
```

## Features

| Area        | Plugins                                                                                                                                         |
| ----------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| Completion  | native `'autocomplete'` with LSP omnifunc, `vim.snippet`, cmdline `wildtrigger()`                                                                |
| Treesitter  | `nvim-treesitter` (main), `-textobjects`, `-context`                                                                                             |
| Folding     | native `vim.treesitter.foldexpr()`, upgraded to `vim.lsp.foldexpr()` per-buffer when the server supports folding ranges; folds persist per file |
| Editing     | `clasp.nvim` (pairs, tag closing, surround); native LSP linked editing renames paired tags                                                      |
| Diagnostics | native `vim.diagnostic` virtual lines (current line only)                                                                                       |
| Git         | `gitsigns`, `pulse.nvim` (history / status)                                                                                                     |
| Search      | `pulse.nvim` (files / grep / buffers / search & replace)                                                                                        |
| UI          | `lualine`, `dropbar` (breadcrumbs), `nvim-colorizer`, `which-key`, custom `willyelm` colorscheme                                                |

## Keymaps

Leader is `<Space>`.

### Navigation & search

| Key             | Action                      |
| --------------- | --------------------------- |
| `<leader>p`     | Pulse menu                  |
| `<leader>f`     | Fuzzy search in buffer      |
| `<leader>l`     | Live grep                   |
| `<leader>b`     | Open buffers                |
| `<leader><Tab>` | Next window                 |

### LSP (buffer-local)

| Key                                 | Action                                                        |
| ----------------------------------- | ------------------------------------------------------------- |
| `gd` / `gD`                         | Definition / declaration                                      |
| `gri` / `grt` / `grr`               | Implementation / type definition / references (native)        |
| `K`                                 | Hover docs · `<leader>K` open fold, else hover                |
| `gra` / `<leader>a`                 | Code actions (native / Pulse)                                 |
| `grn`                               | Rename symbol (native)                                        |
| `gO`                                | Document symbols (native)                                     |
| `<F3>`                              | Format buffer                                                 |
| `gl`                                | Line diagnostics float                                        |
| `]d` / `[d`                         | Next / prev diagnostic                                        |
| `]e` / `[e`                         | Next / prev error                                             |

### Editing

| Key                                               | Action                                                        |
| ------------------------------------------------- | ------------------------------------------------------------- |
| `af`/`if` `ac`/`ic` `aa`/`ia` `ai`/`ii` `ao`/`io` | function / class / parameter / conditional / loop textobjects (`al`/`il` stay built-in: buffer / line) |
| `]f` / `[f`, `]a` / `[a`                          | Jump to next / prev function, parameter                       |
| `<leader>rp` / `<leader>rP`                       | Swap parameter with next / prev                               |
| `gsa` / `gsd` / `gsr`                             | Add / delete / replace surround (`t` = tag, e.g. `gsaiwt`)    |
| `%`                                               | Jump between matching pairs (native matchit)                  |
| `<M-Up>` / `<M-Down>`                             | Move line or block                                            |
| `<leader>.` / `<leader>,`                         | Indent / dedent selection                                     |

### Folding

| Key                | Action                   |
| ------------------ | ------------------------ |
| `za`                | Toggle fold under cursor |
| `zR` / `zM`        | Open / close all folds   |
| `zr` / `zm`        | Open / close one level   |
| `<leader>K`        | Open fold under cursor   |

### Git

| Key                         | Action                 |
| --------------------------- | ---------------------- |
| `<leader>gd`                | Review diff (Pulse)    |
| `<leader>gs`                | Git status (Pulse)     |
| `<leader>gh` / `<leader>gp` | File / project history |

### Completion (insert mode)

| Key                 | Action                                             |
| ------------------- | -------------------------------------------------- |
| `<C-y>`             | Accept · `<CR>` accepts only an explicit selection |
| `<Tab>` / `<S-Tab>` | Select next / prev, then jump snippet placeholder  |
| `<C-Space>`         | Toggle menu · `<C-k>` signature help               |

## Maintenance

### Syncing updates with vim.pack

If `vim.pack` leaves updates pending, clear lock files then update:

```
find ~/.local/share/nvim/site/pack/ -name "index.lock" -delete
```

```
:lua vim.pack.update()
:TSUpdate
```

Run `:TSUpdate` after any update that touches nvim-treesitter: its queries only
work with matching parser versions, and nothing rebuilds them automatically.
