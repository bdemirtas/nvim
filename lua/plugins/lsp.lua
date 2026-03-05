return {
  {
    "NeogitOrg/neogit",
    lazy = true,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",
      "folke/snacks.nvim",
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_format", "ruff_fix", "ruff_organize_imports", "docformatter" },
        lua = { "stylua" },
        yaml = { "prettier" },
        json = { "prettier" },
        markdown = { "prettier" },
        terraform = { "terraform_fmt" },
        fish = { "fish_indent" },
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "tsx",
        "typescript",
        "vim",
        "yaml",
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    lazy = false,
    opts = {
      ensure_installed = {
        "marksman",
        "jqls",
        "cssls",
        "taplo",
        "basedpyright",
        "html",
        "eslint_d",
        "prettier",
        "fixjson",
        "jq",
        "ruff",
        "yamlfmt",
        "markdownlint",
        "stylua",
        "terraformls",
        "docformatter",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      ---@type lspconfig.options
      servers = {
        stylua = {},
        html = {},
        cssls = {},
        jsonls = {},
        basedpyright = {
          settings = {
            python = {
              ignore = { "*" },
            },
            basedpyright = {
              analysis = {
                inlayHints = {
                  callArgumentNames = true,
                },
                autoSearchPaths = true,
                typeCheckingMode = "basic",
                useLibraryCodeForTypes = false,
                allowedUntypedLibraries = true,
                diagnosticMode = "openFilesOnly",
                diagnosticSeverityOverrides = {
                  reportGeneralTypeIssues = false,
                  reportOptionalMemberAccess = false,
                  reportOptionalSubscript = false,
                  reportPrivateImportUsage = false,
                  reportUnusedExpression = false,
                },
              },
            },
          },
        },
        yamlls = {
          settings = {
            yaml = {
              schemas = {
                ["http://json.schemastore.org/github-workflow.json"] = ".github/workflows/*.{yml,yaml}",
                ["http://json.schemastore.org/github-action.json"] = ".github/action.{yml,yaml}",
                ["http://json.schemastore.org/gitlab-ci.json"] = "/*lab-ci.{yml,yaml}",
                ["https://json.schemastore.org/databricks-asset-bundles.json"] = ".databricks.{yml,yaml}",
              },
            },
          },
        },
      },
    },
  },
}
