-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
local opt = vim.opt

opt.scrolloff = 10 -- keep more context around the cursor (craftzdog)
opt.inccommand = "split" -- live preview of :s substitutions in a split
opt.title = true -- show the file in Ghostty / herdr tab titles
