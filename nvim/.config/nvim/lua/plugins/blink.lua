-- clangd already provides accurate C/C++ snippets (if, for, while, function
-- calls with parameter placeholders, etc.), so friendly-snippets duplicates
-- them there. Keep the LSP snippets and disable friendly-snippets for the
-- clangd filetypes.
local clangd_filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" }

return {
  "saghen/blink.cmp",
  opts = {
    sources = {
      providers = {
        -- Copilot is currently disabled
        copilot = {
          score_offset = 100,
          enabled = false,
        },
        snippets = {
          enabled = function()
            return not vim.tbl_contains(clangd_filetypes, vim.bo.filetype)
          end,
        },
      },
    },
  },
}
