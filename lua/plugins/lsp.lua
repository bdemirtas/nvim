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
        python = { "ruff_format", "ruff_fix", "ruff_organize_imports" },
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
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = { "basedpyright" },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedpyright = {
          settings = {
            basedpyright = {
              disableOrganizeImports = true,
              analysis = {
                autoSearchPaths = true,
                diagnosticMode = "openFilesOnly",
                typeCheckingMode = "standard",
                useLibraryCodeForTypes = false,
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
