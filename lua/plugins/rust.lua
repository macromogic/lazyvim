-- Rust support comes from LazyVim's lang.rust extra (rustaceanvim, crates.nvim);
-- this only adds the Rust keymaps on top of the extra's own.
return {
  {
    "mrcjkb/rustaceanvim",
    opts = function(_, opts)
      local on_attach = opts.server.on_attach
      opts.server.on_attach = function(client, bufnr)
        on_attach(client, bufnr)
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map("<leader>cx", function() vim.cmd.RustLsp("runnables") end, "Rust Runnables")
        map("<leader>cd", function() vim.cmd.RustLsp("debuggables") end, "Rust Debuggables")
        map("<leader>ct", function() vim.cmd.RustLsp("testables") end, "Rust Testables")
        map("<leader>cO", function() vim.cmd.RustLsp("openCargo") end, "Open Cargo.toml")
        map("<leader>cb", function() Snacks.terminal({ "cargo", "build" }, { interactive = false }) end, "Cargo Build")
      end
    end,
  },
}
