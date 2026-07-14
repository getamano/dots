# 🐧 Tmux Cheat Sheet & Quick Reference

Welcome to the ultimate, easy-to-learn **Tmux (Terminal Multiplexer)** cheat sheet! 

Tmux operates on a simple three-tier hierarchy:
1. **Sessions:** Isolated workspace environments (good for separating different projects).
2. **Windows:** Tabs within a session (good for separating tasks within a project).
3. **Panes:** Splits within a window (good for looking at multiple files/shells at once).

---

## 🔑 The Golden Rule: The Prefix Key

Almost every shortcut in Tmux requires you to press the **Prefix Key** first, release it, and then press the shortcut key.

*   Default Prefix: **`Ctrl + b`** (represented as **`C-b`** in this guide).
*   *Example to create a window:* Press `Ctrl` and `b` together, release them, then press `c`.

---

## 🏢 1. Session Management (Your Environments)

Sessions are persistent terminal environments. If you close your terminal window or lose SSH connection, **sessions stay alive** in the background!

### From the Standard Terminal:
| Command | Action |
| :--- | :--- |
| `tmux` or `tmux new` | Start a new unnamed session |
| `tmux new -s <name>` | Start a new session named `<name>` |
| `tmux new-session -A -s <name>` | Start named session, or attach to it if it already exists |
| `tmux ls` or `tmux list-sessions` | List all active sessions |
| `tmux a` or `tmux attach` | Attach to the last active session |
| `tmux a -t <name>` | Attach to a specific session named `<name>` |
| `tmux kill-session -t <name>` | Kill/delete a specific session |
| `tmux kill-session -a` | Kill all sessions **except** the current one |
| `tmux kill-session -a -t <name>` | Kill all sessions **except** the session `<name>` |

### From Within a Tmux Session:
| Shortcut | Action |
| :--- | :--- |
| **`C-b`** then **`d`** | **Detach** from session (leaves it running safely in the background) |
| **`C-b`** then **`$`** | Rename the current session |
| **`C-b`** then **`s`** | List and switch between sessions interactively |
| **`C-b`** then **`w`** | Visual menu to preview and switch sessions & windows |
| **`C-b`** then **`(`** | Switch to the previous session |
| **`C-b`** then **`)`** | Switch to the next session |

### From Tmux Command Mode (`C-b` then `:`):
| Command | Action |
| :--- | :--- |
| `:new` | Start a new unnamed session |
| `:new -s <name>` | Start a new session named `<name>` |
| `:kill-session` | Kill the current session |
| `:attach -d` | Detach all other clients (forces session to maximize to your screen) |

---

## 🗂️ 2. Window Management (Your Tabs)

Windows are like tabs in a web browser. Each window spans the entire terminal screen.

| Shortcut | Action |
| :--- | :--- |
| **`C-b`** then **`c`** | **Create** a new window (tab) |
| **`C-b`** then **`,`** | Rename the current window |
| **`C-b`** then **`&`** | Close/kill the current window |
| **`C-b`** then **`p`** | Switch to the **p**revious window |
| **`C-b`** then **`n`** | Switch to the **n**ext window |
| **`C-b`** then **`0` ... `9`** | Switch to window by its number |
| **`C-b`** then **`l`** | Toggle back to the **l**ast active window |
| **`C-b`** then **`<`** | Open the window actions menu |

### Reordering & Moving Windows (Command Mode `C-b` then `:`):
| Command | Action |
| :--- | :--- |
| `:swap-window -s 2 -t 1` | Swap window number `2` with window number `1` |
| `:swap-window -t -1` | Move current window one position to the left |
| `:move-window -r` or `:movew -r` | Renumber windows sequentially to remove empty index gaps |
| `:movew -s <src> -t <dest>` | Move window from source session/index to target session/index |
| *Example:* `:movew -s 0:9 -t 1:2` | Move window `9` of session `0` to window `2` of session `1` |

*To launch a named session with a specific window name from terminal:*
```bash
tmux new -s <session_name> -n <window_name>
```

---

## 🗃️ 3. Pane Management (Your Screen Splits)

Panes allow you to divide your terminal screen into multiple split-screen terminals.

### Splitting and Closing:
| Shortcut / Command | Action |
| :--- | :--- |
| **`C-b`** then **`%`** | Split pane **vertically** (side-by-side) |
| **`C-b`** then **`"`** | Split pane **horizontally** (top-and-bottom) |
| **`C-b`** then **`x`** | Close/kill the current pane |
| **`C-b`** then **`!`** | "Break" current pane out into its own separate window |
| **`C-b`** then **`>`** | Open the pane actions menu |

### Navigation & Layouts:
| Shortcut | Action |
| :--- | :--- |
| **`C-b`** then **`Arrow Keys`** | Move focus to the pane in that direction |
| **`C-b`** then **`o`** | Cycle focus to the next pane |
| **`C-b`** then **`;`** | Toggle focus back to the **last active** pane |
| **`C-b`** then **`q`** | Show pane numbers (press `0-9` while they are visible to jump to that pane) |
| **`C-b`** then **`z`** | **Zoom/Unzoom** current pane (make it fullscreen, press again to restore size) |
| **`C-b`** then **`{`** | Move current pane to the left |
| **`C-b`** then **`}`** | Move current pane to the right |
| **`C-b`** then **`Spacebar`** | Cycle through automatic pane layouts (even-horizontal, even-vertical, etc.) |

### Resizing Panes:
Hold down your **`Prefix Key` (C-b)** and **hold/tap** the **`Arrow Keys`** to adjust the dimensions of the active pane.

### Multi-Pane Commands (Command Mode `C-b` then `:`):
| Command | Action |
| :--- | :--- |
| `:setw synchronize-panes` | **Sync Panes:** Any command you type will be run in ALL panes simultaneously! (Repeat command to toggle off) |
| `:join-pane -s 2` | Grab window `2` and join it into your current window as a pane |
| `:join-pane -s 2.1 -t 1.0` | Move pane `1` from window `2` into pane `0` of window `1` |

---

## 📝 4. Copy & Scroll Mode (Scrollback & Clipboard)

Tmux captures terminal output in a buffer. You can enter Copy Mode to scroll back through history and copy text using Vim-like keyboard shortcuts.

### ⚙️ Recommended Pre-requisite:
To enable Vim shortcuts in copy mode, enter Command Mode (**`C-b`** then **`:`**) and run:
```tmux
:setw -g mode-keys vi
```

### Entering and Exiting:
*   **`C-b`** then **`[`** — Enter Copy Mode (you can now scroll up/down).
*   **`C-b`** then **`PgUp`** — Enter Copy Mode and scroll one page up.
*   **`q`** — Exit Copy Mode.

### Copy Mode Navigation (Vi-Style):
| Key | Action |
| :--- | :--- |
| **`k`** / **`j`** / **`h`** / **`l`** | Move cursor Up / Down / Left / Right |
| **`w`** / **`b`** | Move cursor Forward / Backward by word |
| **`g`** / **`G`** | Jump to the Top / Bottom of scrollback history |
| **`PageUp`** / **`PageDown`** | Scroll up/down by a full page |
| **`/`** / **`?`** | Search forward / backward |
| **`n`** / **`N`** | Jump to Next / Previous search match |

### Selecting and Copying:
1. Move cursor to where you want to start copying.
2. Press **`Spacebar`** to start highlighting text.
3. Move your cursor to select the text. (Press **`Esc`** to cancel selection).
4. Press **`Enter`** to copy the selected text to the clipboard buffer and exit mode.

### Buffer Commands:
| Shortcut / Command | Action |
| :--- | :--- |
| **`C-b`** then **`]`** | Paste the last copied text (from Buffer 0) |
| `:list-buffers` | View all copied text snippets currently in buffers |
| `:choose-buffer` | Visually choose a buffer to paste from |
| `:show-buffer` | Print the contents of the last copied buffer |
| `:capture-pane` | Copy all currently visible text in the active pane to a buffer |
| `:save-buffer buf.txt` | Save buffer contents directly to a file named `buf.txt` |
| `:delete-buffer -b 1` | Delete buffer at index `1` |

---

## ⚙️ 5. Miscellaneous & Configuration

### Command Mode
Press **`C-b`** then **`:`** to enter command mode, where you can configure options or run advanced Tmux functions.

*   💡 **Enable Mouse Mode:** 
    Letting you click to select panes, resize panes with the mouse, and scroll using the mouse wheel.
    ```tmux
    :set mouse on
    ```
*   **Set Session Option:** `:set -g OPTION`
*   **Set Window Option:** `:setw -g OPTION`

### System Commands:
| Command | Action |
| :--- | :--- |
| `tmux -V` | Print current Tmux version |
| `tmux list-keys` | Print a list of all bound shortcuts |
| `tmux info` | Show detailed system diagnostic info about sessions and windows |
| **`C-b`** then **`?`** | Search/view shortcut keys directly within Tmux |

---

### 💡 Quick Learning Tips for Beginners:
1. **Always start with a named session:** Running `tmux new -s my-project` is much easier to manage than guessing session numbers like `0`, `1`, `2`.
2. **Remember "c" for Create:** Windows are like chrome tabs. `C-b c` opens a new one.
3. **Remember "z" for Zoom:** When you have a complex 4-way split but need to focus on one command, zoom with `C-b z`, run the command, and unzoom with `C-b z` again.
4. **Don't kill the session, detach!** Use `C-b d` to safely leave. You can shut down your computer (if SSHing) or close your terminal app and regain everything using `tmux a`.
