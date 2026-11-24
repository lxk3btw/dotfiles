return {
  -- 1. Core Org-mode plugin (agenda, capture, babel, roam)
  {
    "xheisenbugx/org.nvim",
    main = "org",
    lazy = false,
    opts = {
      org_directory = "~/Notes",
      agenda_files = {
        "~/Notes/inbox.org",
        "~/Notes/**/*.org", -- normally it points at a specific semester but for now let's leave it like this to make it easier to sync wiht orgzly
        "~/Notes/phonerefile.org",
      },
      default_notes_file = "~/Notes/inbox.org",
      todo_keywords = { "TODO", "NEXT", "WAIT", "|", "DONE", "CANCELLED" },
      notifications = {
        enabled = false,
      },
      capture = {
        templates = {
          t = {
            description = "Task / Inbox",
            template = "* TODO %?\n  DEADLINE: %^t",
            target = "~/Notes/inbox.org",
          },
          n = {
            description = "Quick Note",
            template = "* %?\n  %U",
            target = "~/Notes/inbox.org",
          },
          a = {
            description = "Análisis",
            template = "* %?\n  %U",
            target = "~/Notes/2026s2/Analisis/notes.org",
          },
          d = {
            description = "Diseño de Software",
            template = "* %?\n  %U",
            target = "~/Notes/2026s2/Diseno de Software/notes.org",
          },
          o = {
            description = "ODC (Organización de Computadores)",
            template = "* %?\n  %U",
            target = "~/Notes/2026s2/ODC/notes.org",
          },
          s = {
            description = "Sistemas (Programación de Sistemas)",
            template = "* %?\n  %U",
            target = "~/Notes/2026s2/Sistemas/notes.org",
          },
        },
      },

      extensions = {
        roam = {
          directory = "~/Notes",
        },
      },
    },
  },

  -- 2. Autocomplete integration for LazyVim's blink.cmp
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      sources = {
        per_filetype = {
          org = { inherit_defaults = true, "org" },
        },
        providers = {
          org = {
            name = "Org",
            module = "org.completion.blink",
          },
        },
      },
    },
  },

  -- 3. Register the org Tree-sitter grammar so org-bullets can parse headings
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.api.nvim_create_autocmd("User", {
        pattern = "TSUpdate",
        callback = function()
          require("nvim-treesitter.parsers").org = {
            tier = 0,
            install_info = {
              url = "https://github.com/milisims/tree-sitter-org",
              files = { "src/parser.c", "src/scanner.c" },
              revision = "main",
            },
          }
        end,
      })
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "org" })
    end,
  },

  -- 4. Pretty Nerd Font bullets for headings and checkboxes
  {
    "akinsho/org-bullets.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    ft = { "org" },
    opts = {
      concealcursor = false,
      symbols = {
        -- headlines = { "◉", "○", "✸", "✿" },
        headlines = { "✸", "✸", "✸", "✸" },
        checkboxes = {
          half = { "", "@org.checkbox.halfchecked" },
          done = { "✓", "@org.checkbox.checked" },
          todo = { " ", "@org.checkbox" },
        },
      },
    },
  },
}
