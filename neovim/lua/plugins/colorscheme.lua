-- One palette everywhere: Solarized Osaka (craftzdog).
-- Ghostty, herdr, opencode, pi and lazygit use the same hex values.
return {
  {
    "craftzdog/solarized-osaka.nvim",
    lazy = true,
    priority = 1000,
    opts = {
      -- let Ghostty's background (and its opacity/blur) show through
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "solarized-osaka" },
  },
}
