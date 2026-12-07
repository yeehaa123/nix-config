-- The statusline, with where the brain of the folder you are in stands.
local function brain_status()
  local ok, brain = pcall(require, "rizom-brain")
  if not ok then
    return ""
  end
  return brain.status()
end

require("lualine").setup({
  sections = {
    lualine_x = { brain_status, "encoding", "fileformat", "filetype" },
  },
})
