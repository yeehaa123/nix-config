require('telescope').setup({
  extensions = {
    fzf = {
      fuzzy = true,                    -- false will only do exact matching
      override_generic_sorter = true,  -- override the generic sorter
      override_file_sorter = true,     -- override the file sorter
      case_mode = "smart_case",        -- or "ignore_case" or "respect_case"
      -- the default case_mode is "smart_case"
    }
  }
})

require("telescope").load_extension("file_browser")
require('telescope').load_extension('fzf')
require('telescope').load_extension('undo')
require('telescope').load_extension('projects')
require('telescope').load_extension('gh')
-- Every vim.ui.select (such as Rizom Brain's questions) opens in Telescope.
require('telescope').load_extension('ui-select')
-- Rizom Brain's pickers: brains, notes, grep, related.
require('telescope').load_extension('rizom_brain')

