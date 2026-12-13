-- Bracket/quote pairs everywhere, tag closing (`>`, `</`, self-closing `/`)
-- in markup buffers, and surround on a `gs` prefix so bare `s` keeps its
-- native "substitute": gsa add (motion / visual), gsd delete, gsr replace;
-- `t` is a tag (`gsaiwt`). Renaming the paired tag is LSP linked editing
-- (plugin/lsp.lua), not clasp.
require("clasp").setup()

-- Accept a selected completion item, else clasp's <CR>.
local clasp_enter = vim.fn.maparg("<CR>", "i", false, true).callback
vim.keymap.set("i", "<CR>", function()
  if vim.fn.pumvisible() == 1 and vim.fn.complete_info({ "selected" }).selected ~= -1 then
    return "<C-y>"
  end
  return clasp_enter and clasp_enter() or "<CR>"
end, { expr = true, replace_keycodes = true, desc = "Accept completion or clasp enter" })
