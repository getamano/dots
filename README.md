# 🌌 Aman's Dotfiles

A highly optimized, aesthetic, and cohesive development environment featuring **Neovim**, **tmux**, and **WezTerm**. The entire ecosystem is themed around a tailored, deep night-blue **Tokyo Night** color scheme for maximum focus and visual comfort.

---

## 🛠️ Components

### 1. ⚡ WezTerm (`.wezterm.lua`)
A modern, GPU-accelerated terminal emulator configured for performance and clean aesthetics.
* **Font**: `MesloLGS Nerd Font Mono` at size `19` for excellent readability.
* **Theme**: Custom night-blue colors configured to match the Neovim theme seamlessly.
* **Window**: Opacity set to `0.8` with standard resize borders and disabled tab bar.

### 2. 🗂️ tmux (`.tmux.conf`)
Terminal multiplexer configured with a robust layout, vim-like navigation, and automatic session persistence. For a comprehensive quick reference on sessions, windows, and panes, check out the [tmux cheat sheet](tmux.md).
* **Prefix Key**: Rebound to `Ctrl-q` (replaces default `Ctrl-b`).
* **Splits**: Rebound to `|` for horizontal splits and `-` for vertical splits.
* **Navigation**: Integrated with `christoomey/vim-tmux-navigator` for seamless movement between vim buffers and tmux panes.
* **Resize**: vim keybindings (`h`, `j`, `k`, `l`) to resize panes by 5 cells.
* **Plugins (TPM)**:
  * `tmux-plugins/tpm` — Plugin manager
  * `christoomey/vim-tmux-navigator` — Vim-style split navigation
  * `fabioluciano/tmux-tokyo-night` — Tokyo Night theme
  * `tmux-plugins/tmux-resurrect` — Persists tmux sessions across reboots
  * `tmux-plugins/tmux-continuum` — Automatically saves tmux environment every 15 minutes

### 3. 🌙 Neovim (`.config/nvim/`)
A modular, high-performance IDE alternative powered by **Lazy.nvim**.

* **Colorscheme**: Customized `folke/tokyonight.nvim` with bespoke deep-blue colors matching WezTerm.
* **Keymaps & Core**:
  * Leader key: `Space`
  * Fast escape in insert mode: `jk`
  * Clipboard: Synced with the system clipboard (`unnamedplus`).
  * Relative line numbers for efficient motion.
  * Tab width: `2` spaces (auto-indentation enabled).
* **Key Plugins**:
  * **Telescope**: Fuzzy finder over files, history, live grep, and keymaps.
  * **Nvim-Tree**: Sidebar file explorer with folder arrow glyphs, auto-refresh, and git integration.
  * **LazyGit**: Seamless floating git client inside the editor via `lazygit.nvim`.
  * **Which-Key**: Interactive popup cheatsheet showing available keybindings as you type.

---

## ⌨️ Keybindings Cheatsheet

### Neovim Leader Key: `<Space>`

| Category | Shortcut | Command / Action |
| :--- | :--- | :--- |
| **Core** | `jk` *(Insert Mode)* | Escape to Normal Mode |
| | `<leader>nh` | Clear search highlights |
| | `<leader>+` | Increment number under cursor |
| | `<leader>-` | Decrement number under cursor |
| **Splits** | `<leader>sv` | Split window vertically |
| | `<leader>sh` | Split window horizontally |
| | `<leader>se` | Equalize split sizes |
| | `<leader>sx` | Close current split |
| **Tabs** | `<leader>to` | Open a new tab |
| | `<leader>tx` | Close current tab |
| | `<leader>tn` | Go to next tab |
| | `<leader>tp` | Go to previous tab |
| | `<leader>tf` | Open current buffer in new tab |
| **Telescope**| `<leader>ff` | Find files in current working directory |
| | `<leader>fr` | Find recent (old) files |
| | `<leader>fs` | Live grep (search text) in current directory |
| | `<leader>fc` | Find string under cursor in current directory |
| | `<leader>ft` | Find TODO comments |
| | `<leader>fk` | Show all interactive keymaps |
| **Nvim-Tree**| `<leader>ee` | Toggle file explorer sidebar |
| | `<leader>ef` | Toggle explorer on current file location |
| | `<leader>ec` | Collapse folders in explorer |
| | `<leader>er` | Refresh explorer |
| **Git** | `<leader>lg` | Toggle floating LazyGit terminal |

### tmux Prefix Key: `Ctrl-q`

| Action | Keybinding |
| :--- | :--- |
| **Split Horizontal** | `<Prefix> + |` |
| **Split Vertical** | `<Prefix> + -` |
| **Resize Pane Up/Down/Left/Right** | `<Prefix> + k` / `j` / `h` / `l` *(resizes by 5 cells)* |
| **Toggle Pane Zoom** | `<Prefix> + m` |
| **Attach Session to Current Path** | `<Prefix> + Alt-c` |
| **Reload configuration** | `<Prefix> + r` |
| **Copy Mode (vi-keys)** | `<Prefix> + [` *(scroll with `k`/`j`, `v` to start selection, `y` to copy)* |

---

## 🚀 Setup & Installation

### Prerequisites
Make sure you have the following installed on your system:
* **WezTerm**
* **tmux** (and [TPM](https://github.com/tmux-plugins/tpm) installed to `~/.tmux/plugins/tpm`)
* **Neovim** (v0.8+)
* **MesloLGS Nerd Font** (or any Nerd Font set in WezTerm)
* **Ripgrep** (`rg` for live grep support in Telescope)
* **Lazygit** (for the floating lazygit inside Neovim)

### 📦 Installation Steps

1. **Clone the dotfiles repository**:
   ```bash
   git clone https://github.com/YOUR_USERNAME/dots.git ~/dots
   ```

2. **Link the configurations**:
   * **WezTerm**:
     ```bash
     ln -sf ~/dots/.wezterm.lua ~/.wezterm.lua
     ```
   * **tmux**:
     ```bash
     ln -sf ~/dots/.tmux.conf ~/.tmux.conf
     ```
   * **Neovim**:
     ```bash
     mkdir -p ~/.config
     ln -sf ~/dots/.config/nvim ~/.config/nvim
     ```

3. **Install tmux plugins**:
   * Open tmux and press `<Prefix> + I` (i.e., `Ctrl-q` then `Shift-i`) to install configured TPM plugins.

4. **Launch Neovim**:
   * Run `nvim` in your terminal. `lazy.nvim` will automatically download and install all required plugins on the first launch.
