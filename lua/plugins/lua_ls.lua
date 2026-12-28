return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {
          settings = {
            Lua = {
              diagnostics = {
                globals = { "vim" },
              },

              workspace = {
                checkThirdParty = false,
                library = {
                  vim.env.VIMRUNTIME,
                  vim.fn.stdpath("config") .. "/lua",
                  vim.fn.stdpath("data") .. "/lazy",
                },
              },

              telemetry = { enable = false },
            },
          },
        },

        -- YAML language server
        yamlls = {
          settings = {
            yaml = {
              validate = true,
              completion = true,
              hover = true,
              format = {
                enable = true,
              },
              schemaStore = {
                enable = true,
              },
              schemas = {
                ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = {
                  "*compose*.yaml",
                  "*compose*.yml",
                },
              },
            },
          },
        },

        -- Docker Compose language server
        docker_compose_language_service = {},
      },
    },
  },
}
