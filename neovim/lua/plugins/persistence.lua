-- Restore the last session for the cwd when nvim starts with no file args.
-- LazyVim already configures persistence.nvim; this only adds the auto-load.
return {
  "folke/persistence.nvim",
  init = function()
    local group = vim.api.nvim_create_augroup("user_session_autoload", { clear = true })
    vim.api.nvim_create_autocmd("StdinReadPre", {
      group = group,
      callback = function()
        vim.g.started_with_stdin = true
      end,
    })
    vim.api.nvim_create_autocmd("VimEnter", {
      group = group,
      nested = true, -- let BufRead/FileType autocmds (LSP, treesitter) fire for restored buffers
      callback = function()
        if vim.fn.argc(-1) == 0 and not vim.g.started_with_stdin then
          require("persistence").load()
        end
      end,
    })
  end,
}
