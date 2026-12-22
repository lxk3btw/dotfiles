return {
  "saghen/blink.cmp",
  opts = {
    sources = {
      providers = {
        -- Demote Copilot so LSP, Org, snippets, and path completions always rank first
        copilot = {
          score_offset = 100,
          enabled = false,
        },
      },
    },
  },
}
