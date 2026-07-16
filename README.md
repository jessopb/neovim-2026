# Minimal Neovim config

## Install

Back up the old config and state:

```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
mv ~/.local/state/nvim ~/.local/state/nvim.backup
mv ~/.cache/nvim ~/.cache/nvim.backup
```

Copy this directory into place:

```bash
cp -a . ~/.config/nvim
nvim
```

## External tools

On Arch/Omarchy:

```bash
sudo pacman -S lua-language-server stylua
npm install -g typescript typescript-language-server prettier
```

Optional:

```bash
npm install -g @fsouza/prettierd
```

## Diagnostics

```vim
:messages
:checkhealth
:LspInfo
:ConformInfo
:Lazy
```
