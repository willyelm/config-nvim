require("pulse").setup({
  position = "top",
  height = 0.8,
  width = 0.8,
  ui_select = true,
  cmdline = true,
  -- workspace_label = true,
  navigators = {
    git = { diff_mode = "inline" }, -- or "side"
    files = {
      compact_dirs = true,
      open_on_directory = true,
      icons = true,
      filters = { "^%.git$", "%.DS_Store$" },
      git = {
        enable = true,
        ignore = true,
      },
    },
  },
})

vim.o.timeout = true
vim.o.timeoutlen = 300

local wk = require("which-key")
wk.setup({
  win = {
    border = "rounded",
  },
  icons = {
    mappings = false,
    rules = false,
  },
})
wk.add({
  { "<leader>g", group = "Git" },
  { "<leader>r", group = "Refactor" },
})

vim.keymap.set("n", "<C-k>", "<cmd>Pulse<cr>", { desc = "Pulse" })
vim.keymap.set("n", "<leader>p", "<cmd>Pulse<cr>", { desc = "Pulse" })
vim.keymap.set("n", "<leader>a", "<cmd>Pulse code_action<cr>", { desc = "Code Actions" })
vim.keymap.set("n", "<leader>b", "<cmd>Pulse buffers<cr>", { desc = "Open Buffers" })
vim.keymap.set("n", "<leader>l", "<cmd>Pulse live_grep<cr>", { desc = "Live Grep" })
vim.keymap.set("n", "<leader>f", "<cmd>Pulse fuzzy_search<cr>", { desc = "Fuzzy Search" })
vim.keymap.set("n", "<leader>gd", "<cmd>Pulse git_review<cr>", { desc = "Diff File" })
vim.keymap.set("n", "<leader>gs", "<cmd>Pulse git_status<cr>", { desc = "Status" })
vim.keymap.set("n", "<leader>gp", "<cmd>Pulse git_project_history<cr>", { desc = "Project History" })
vim.keymap.set("n", "<leader>gh", "<cmd>Pulse git_file_history<cr>", { desc = "File History" })
-- These act on the change under the cursor in Review Diff.
local function review(action)
  return function()
    require("pulse.navigators.git.diff")[action]()
  end
end
vim.keymap.set("n", "<leader>ga", review("stage_hunk"), { desc = "Stage Hunk" })
vim.keymap.set("n", "<leader>gr", review("restore_hunk"), { desc = "Restore Hunk" })
vim.keymap.set("n", "<leader>gR", review("restore_line"), { desc = "Restore Line" })
vim.keymap.set("n", "<leader>gA", review("stage_file"), { desc = "Stage File" })
