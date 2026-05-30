return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        basedyright = false,
        ruff = {
          init_options = {
            settings = {
              showSyntaxErrors = false,
            },
          },
          on_attach = function(client)
            client.server_capabilities.hoverProvider = false
          end,
        },
        ty = {
          settings = {
            ty = {
              inlayHints = {
                variableTypes = false,
                callArgumentNames = false,
                functionReturnTypes = false,
                genericTypes = false,
              },
            },
          },
        },
      },
    },
  },
}
