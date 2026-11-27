return {
  {
    "ellisonleao/gruvbox.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      -- 1. Setup the options
      require("gruvbox").setup({
        contrast = "hard",
        transparent_mode = true,
        overrides = {
          -- Muted grey ASCII header ("LUKEVIM") like the Doom banner
          SnacksDashboardHeader = { fg = "#7c6f64" },
          DashboardHeader = { fg = "#7c6f64" },
          AlphaHeader = { fg = "#7c6f64" },

          -- Red menu icons & action text
          SnacksDashboardDesc = { fg = "#fb4934" },
          SnacksDashboardIcon = { fg = "#fb4934" },
          DashboardCenter = { fg = "#fb4934" },
          AlphaButtons = { fg = "#fb4934" },

          -- Muted grey shortcut keys & footer with a subtle gold footer accent
          SnacksDashboardKey = { fg = "#b16286" },
          SnacksDashboardFooter = { fg = "#7c6f64" },
          SnacksDashboardSpecial = { fg = "#7c6f64" },

          -- Org-mode heading hierarchy (yellow -> green -> orange)
          ["@org.headline.level1.org"] = { fg = "#fabd2f", bold = true },
          ["@org.headline.level2.org"] = { fg = "#b8bb26", bold = true },
          ["@org.headline.level3.org"] = { fg = "#fe8019", bold = true },
        },
      })
      -- 2. Force Neovim to apply it immediately
      vim.cmd("colorscheme gruvbox")
    end,
  },
  -- Keep the LazyVim spec for UI consistency
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
}

--[[
========================================================================
  GRUVBOX PALETTE REFERENCE (ellisonleao/gruvbox.nvim)
========================================================================

  Dark Backgrounds:
    dark0_hard     = "#1d2021"
    dark0          = "#282828"
    dark0_soft     = "#32302f"
    dark1          = "#3c3836"
    dark2          = "#504945"
    dark3          = "#665c54"
    dark4          = "#7c6f64"

  Light Foregrounds:
    light0_hard    = "#f9f5d7"
    light0         = "#fbf1c7"
    light0_soft    = "#f2e5bc"
    light1         = "#ebdbb2"
    light2         = "#d5c4a1"
    light3         = "#bdae93"
    light4         = "#a89984"

  Mid Gray:
    gray           = "#928374"

  Bright Accents:
    bright_red     = "#fb4934"
    bright_green   = "#b8bb26"
    bright_yellow  = "#fabd2f"
    bright_blue    = "#83a598"
    bright_purple  = "#d3869b"
    bright_aqua    = "#8ec07c"
    bright_orange  = "#fe8019"

  Neutral Accents:
    neutral_red    = "#cc241d"
    neutral_green  = "#98971a"
    neutral_yellow = "#d79921"
    neutral_blue   = "#458588"
    neutral_purple = "#b16286"
    neutral_aqua   = "#689d6a"
    neutral_orange = "#d65d0e"

  Faded Accents:
    faded_red      = "#9d0006"
    faded_green    = "#79740e"
    faded_yellow   = "#b57614"
    faded_blue     = "#076678"
    faded_purple   = "#8f3f71"
    faded_aqua     = "#427b58"
    faded_orange   = "#af3a03"
]]
