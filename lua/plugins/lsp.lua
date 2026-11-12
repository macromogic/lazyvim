return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          mason = false,
          cmd = {
            vim.fn.expand("~/.nix-profile/bin/clangd"),
            "--background-index",
            "--completion-style=detailed",
            "--header-insertion=iwyu",
          },
          filetypes = { "c", "cpp", "cuda" },
        },
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "basic",
                autoImportCompletions = true,
              },
            },
          },
        },
      },
    },
  },
  {
    -- The clangd and rust extras both add codelldb; installing it twice
    -- trips mason's "Package is already installing." assertion.
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = LazyVim.dedup(opts.ensure_installed or {})
    end,
  },
}
