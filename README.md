# Neovim Config

Personal Neovim setup with native LSP and completion, Tree-sitter, and
formatting on save. Pulse handles search, Git views, the command line, and
`vim.ui.select` menus.

## Setup

Use Neovim 0.12 or newer with the experimental `vim._core.ui2` module. Install
Git, ripgrep, the Tree-sitter CLI, and a C compiler. Use a Nerd Font in your
terminal for icons.

```sh
git clone https://github.com/willyelm/nvim ~/.config/nvim
nvim
```

Neovim's built-in `vim.pack` installs the plugins on first launch.
`plugin/treesitter.lua` installs missing parsers. Use `:TSInstall <lang>` to add
a parser and `:TSUpdate` after updating nvim-treesitter with
`:lua vim.pack.update()`.

## Language tools

Install the servers and formatters you need on your `PATH`. Server commands are
defined in [`lsp/`](lsp/). Conform uses the tools in
[`plugin/format.lua`](plugin/format.lua) on save, with LSP formatting as a
fallback.

Install `rust-analyzer` and ensure `cargo`, `rustfmt`, and `cargo-clippy` are on
your `PATH`. On Homebrew, use `brew install rust rust-analyzer`. Rust files are
formatted with `rustfmt`, and rust-analyzer runs Clippy on save.

| Files                                              | Formatter      |
| -------------------------------------------------- | -------------- |
| JavaScript, TypeScript, JSON                       | `biome`        |
| HTML, CSS, SCSS, SVG, YAML, GraphQL, Markdown, MDX | `prettierd`    |
| Go                                                 | `goimports`    |
| Lua                                                | `stylua`       |
| C and C++                                          | `clang-format` |
| Python                                             | `ruff`         |
| XML                                                | `xmllint`      |

## Keymaps

Leader is Space. Press it and pause to see more mappings in which-key.

| Key                                   | Action                                |
| ------------------------------------- | ------------------------------------- |
| `<leader>p` or `<C-k>` in normal mode | Open Pulse                            |
| `<leader>f` / `<leader>l`             | Search the current buffer / live grep |
| `<leader>b`                           | Open buffers                          |
| `<leader>a`                           | Code actions                          |
| `<leader>gd` / `<leader>gs`           | Review diff / Git status              |
| `<leader>gh` / `<leader>gp`           | File / project history                |
| `gd` / `gD`                           | Definition / declaration              |
| `gl`                                  | Show line diagnostics                 |
| `<F3>`                                | Format with an LSP client attached    |
| `<Tab>` / `<S-Tab>` in insert mode    | Navigate completion or snippet fields |
| `<C-Space>` in insert mode            | Request LSP completion                |

## Layout

- [`init.lua`](init.lua) sets up plugins and experimental floating messages.
- [`plugin/`](plugin/) contains options, mappings, and plugin setup.
- [`lsp/`](lsp/) contains language server settings.
- [`colors/willyelm.lua`](colors/willyelm.lua) defines the colorscheme.
