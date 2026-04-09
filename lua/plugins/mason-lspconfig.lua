return {
  "mason-org/mason-lspconfig.nvim",
  opts = {
    ensure_installed = {
      "lua_ls",
      "yamlls",
      "postgres_lsp",
      "ts_ls",
      "tofu_ls",
      "svelte",
      "dockerls",
      "emmet_language_server",
      "tailwindcss",
      "rust_analyzer",
    },
    automatic_enable = true,
  },
}
