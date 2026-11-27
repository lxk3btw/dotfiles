return {
  "folke/snacks.nvim",
  opts = {
    -- Smooth scrolling animations
    scroll = {
      enabled = true,
    },
    dashboard = {
      sections = {
        { padding = 1 }, -- Top spacer lines above LUKEVIM
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { section = "startup" },
      },
    },
    -- Disable automatic highlighting of word occurrences under the cursor
    words = {
      enabled = false,
    },

    -- File explorer & fuzzy picker layout configuration
    picker = {
      sources = {
        explorer = {
          -- Open the file tree sidebar on the right instead of the left
          layout = {
            layout = {
              position = "right",
            },
          },
        },
      },
    },

    -- Indent & scope guide lines
    indent = {
      -- Keep indent/scope lines active for code, but disable them in note-taking files
      -- so headings and Org/Markdown tables stay visually clean
      filter = function(buf)
        return vim.g.snacks_indent ~= false
          and vim.b[buf].snacks_indent ~= false
          and vim.bo[buf].buftype == ""
          and vim.bo[buf].filetype ~= "org"
          and vim.bo[buf].filetype ~= "markdown"
      end,
    },
  },
}
