# Neovim Config

## Requirements

Every tool is resolved from `$PATH`. Mason is optional: its `bin/` dir is
prepended to `$PATH` at startup, so anything installed with `:Mason` is picked
up too and wins over the system copy.

| Role | Tools |
| ---------- | ------------------------------------------------------------------------------- |
| LSP | `ty`, `ruff`, `lua-language-server`, `clangd`, `rust-analyzer` |
| Formatters | `ruff`, `mdformat`, `oxfmt`, `stylua`, `shfmt`, `clang-format`, `pyproject-fmt` |
| Linters | `markdownlint` (via nvim-lint) |

Python tools (all platforms):

```bash
uv tool install ruff
uv tool install pyproject-fmt
uv tool install ty
uv tool install mdformat --with mdformat-gfm --with mdformat-frontmatter
rustup component add rust-analyzer
```

### Ubuntu

```bash
cargo install ripgrep fd-find tree-sitter-cli stylua
sudo apt install python3-venv clangd clang-format shfmt -y
```

Then in Neovim: `:MasonInstall oxfmt lua-language-server markdownlint` (none of
them has an apt package). Add `clangd` to that list for a newer version than
apt's.

### MacOS

```bash
brew install ripgrep fd llvm shfmt stylua lua-language-server oxfmt markdownlint-cli
```

clangd ships with `llvm`; symlink it if it's not already on `$PATH`.

### Arch Linux

```bash
yay -Syu ripgrep
cargo install fd-find
```

## Neovim

To build Neovim from source, see [INSTALL.md](INSTALL.md).
