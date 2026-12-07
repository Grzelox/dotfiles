-- opencode and pi in a toggleable right split, next to lazygit (<leader>gg).
local function agent(cmd)
  return function()
    Snacks.terminal.toggle(cmd, {
      cwd = LazyVim.root(),
      win = { position = "right", width = 0.4 },
    })
  end
end

return {
  "folke/snacks.nvim",
  keys = {
    { "<leader>ao", agent("opencode"), desc = "opencode (root dir)", mode = { "n", "t" } },
    { "<leader>ap", agent("pi"), desc = "pi (root dir)", mode = { "n", "t" } },
  },
}
