local builtin = require('telescope.builtin')
local projects = require('telescope').extensions.projects
local file_browser = require('telescope').extensions.file_browser
local undo = require('telescope').extensions.undo

local map = vim.keymap.set

map('i', 'jj', '<esc>')
map('n', '<Space>', '<nop>')
map('', '<up>', '<nop>')
map('', '<down>', '<nop>')
map('', '<left>', '<nop>')
map('', '<right>', '<nop>')

map('n', '<leader>ff', builtin.find_files, {})
map('n', '<leader>fg', builtin.live_grep, {})
map('n', '<leader>fb', file_browser.file_browser, {})
map('n', '<leader>ud', undo.undo, {})
map('n', '<leader>p', projects.projects, {})
map('n', '<leader>bf', builtin.buffers, {})
map('n', '<leader>fh', builtin.help_tags, {})
map('n', '<leader>os', "<cmd>ObsidianSearch<CR>", {})
map('n', '<leader>obl', "<cmd>ObsidianBacklinks<CR>", {})
map('n', '<leader>z', "<cmd>Goyo<CR>", {})

-- Rizom Brain
map('n', '<leader>rb', "<cmd>Telescope rizom_brain brains<CR>", { desc = "Brains" })
map('n', '<leader>rn', "<cmd>Telescope rizom_brain notes<CR>", { desc = "Notes in your brains" })
map('n', '<leader>rg', "<cmd>Telescope rizom_brain grep<CR>", { desc = "Search your brains" })
map('n', '<leader>rr', "<cmd>Telescope rizom_brain related<CR>", { desc = "Related in your brain" })
map('n', '<leader>ra', "<cmd>Brain ask<CR>", { desc = "Ask your brain" })
map('n', '<leader>rc', "<cmd>Brain capture<CR>", { desc = "Send a thought to your brain" })
map('x', '<leader>rc', ":Brain capture<CR>", { desc = "Send the selection to your brain" })
map('n', '<leader>rp', "<cmd>Brain publish<CR>", { desc = "Publish this entry" })

map('x', '<leader>ra', ":Brain ask<CR>", { desc = "Ask your brain about the selection" })
map('n', '<leader>rs', "<cmd>Telescope rizom_brain search<CR>", { desc = "Search your brain by meaning" })
map('n', '<leader>rk', "<cmd>Brain related<CR>", { desc = "Related pane" })
map('n', '<leader>rl', "<cmd>Telescope rizom_brain backlinks<CR>", { desc = "Links to this note" })
map('n', '<leader>re', "<cmd>Brain create<CR>", { desc = "New entry from your brain's template" })
