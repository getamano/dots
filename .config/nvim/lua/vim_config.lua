local o = vim.opt

vim.g.mapleader = " " -- Space is the leader key
o.expandtab = true         -- Use spaces, not tabs
o.shiftwidth = 2           -- 2 spaces per indent level
o.number = true            -- Absolute number on the cursor line
o.relativenumber = true    -- Relative line numbers for fast jumps
o.ignorecase = true        -- Search is case-insensitive by default
o.smartcase = true         -- Case-sensitive only if you type a capital
o.clipboard = "unnamedplus" -- Share the system clipboard
o.scrolloff = 16           -- Keep cursor away from the screen edge
o.undofile = true          -- Persistent undo across sessions


