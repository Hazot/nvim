# Install Neovim from source (Ubuntu)

Source lives in `~/src/neovim`, installed into `$HOME/.local` (its `bin/` is
already on `$PATH`).

```bash
sudo apt install ninja-build gettext cmake curl build-essential -y
git clone https://github.com/neovim/neovim.git ~/src/neovim
cd ~/src/neovim
git checkout stable                 # or a tag, e.g. v0.12.5
make CMAKE_EXTRA_FLAGS="-DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_INSTALL_PREFIX=$HOME/.local"
make install
```

`nvim --version` should now show the new build: `~/.local/bin` comes before
`/usr/bin` in `$PATH`. Remove any apt copy to avoid confusion:
`sudo apt remove neovim`.

To update or switch version (a tag leaves you on a detached HEAD, so
`git pull` doesn't work there):

```bash
cd ~/src/neovim
git fetch --tags --force            # --force: upstream moves the `stable` tag
git checkout stable                 # or v0.12.6, nightly, ...
make CMAKE_EXTRA_FLAGS="-DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_INSTALL_PREFIX=$HOME/.local"
make install
```

Then in Neovim: `:Lazy sync`, `:TSUpdate`, `:checkhealth`.

- The prefix must go inside `CMAKE_EXTRA_FLAGS` (the Makefile reads it from
  there).
- No need for `make distclean` when changing the prefix, it wipes `.deps` and
  forces a full rebuild. Only needed if you move the source tree, because CMake
  caches absolute paths.
