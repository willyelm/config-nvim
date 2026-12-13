-- Built-in completion: LSP omnifunc first, then buffer words.
vim.o.autocomplete = true
vim.o.complete = "o,.^5,w^5,b^5"
vim.o.completeopt = "menuone,noselect,popup,fuzzy"
vim.o.pumheight = 15
vim.o.pumblend = 15
vim.o.pumborder = "rounded"

-- <CR> on a selected item accepts it (clasp, pairs.complete).
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("willyelm_completion", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/completion") then
      vim.lsp.completion.enable(true, client.id, args.buf)
    end
  end,
})

-- Signature help pops up on "(" and ",".
vim.api.nvim_create_autocmd("InsertCharPre", {
  group = vim.api.nvim_create_augroup("willyelm_signature", { clear = true }),
  callback = function()
    if vim.v.char ~= "(" and vim.v.char ~= "," then
      return
    end
    if #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/signatureHelp" }) > 0 then
      vim.schedule(function()
        vim.lsp.buf.signature_help({ focusable = false, silent = true })
      end)
    end
  end,
})

local function map(lhs, rhs)
  vim.keymap.set({ "i", "s" }, lhs, rhs, { expr = true, silent = true })
end

map("<Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-n>"
  elseif vim.snippet.active({ direction = 1 }) then
    return "<Cmd>lua vim.snippet.jump(1)<CR>"
  end
  return "<Tab>"
end)
map("<S-Tab>", function()
  if vim.fn.pumvisible() == 1 then
    return "<C-p>"
  elseif vim.snippet.active({ direction = -1 }) then
    return "<Cmd>lua vim.snippet.jump(-1)<CR>"
  end
  return "<S-Tab>"
end)
vim.keymap.set("i", "<C-Space>", "<C-x><C-o>", { desc = "LSP completion" })

-- ":" commands complete as you type; "/" and "?" searches stay quiet.
vim.o.wildmode = "noselect:lastused,full"
vim.o.wildoptions = "pum"
vim.api.nvim_create_autocmd("CmdlineChanged", {
  group = vim.api.nvim_create_augroup("willyelm_cmdline_completion", { clear = true }),
  pattern = ":",
  callback = function()
    vim.fn.wildtrigger()
  end,
})
-- <Up>/<Down> keep history.
vim.keymap.set("c", "<Up>", function()
  return vim.fn.wildmenumode() == 1 and "<C-e><Up>" or "<Up>"
end, { expr = true })
vim.keymap.set("c", "<Down>", function()
  return vim.fn.wildmenumode() == 1 and "<C-e><Down>" or "<Down>"
end, { expr = true })
