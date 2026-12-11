return {
  "mason-org/mason.nvim",
  cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonInstallAll" },
  config = function(_, opts)
    dofile(vim.g.base46_cache .. "mason")
    require("mason").setup(opts)
  end,
  opts = {
    -- `options.lua` already puts mason/bin on PATH
    PATH = "skip",
    max_concurrent_installers = 10,
    -- NOTE: nothing reads this. mason.nvim has no `ensure_installed`, and
    -- NvChad UI's `:MasonInstallAll` installs enabled LSPs, conform
    -- formatters, and chadrc `M.mason.pkgs` instead.
    ensure_installed = {
      -- LSP servers
      "basedpyright",
      "bash-language-server",
      "biome",
      "clangd",
      "css-lsp",
      "fish-lsp",
      "fourmolu",
      "gopls",
      "harper-ls",
      "haskell-language-server",
      "html-lsp",
      "jdtls",
      "just-lsp",
      "lua-language-server",
      "protols",
      "pyright",
      "ruff",
      "slang-server",
      "tailwindcss-language-server",
      "tombi",
      "texlab",
      "typos-lsp",
      "verible",
      "wgsl-analyzer",
      "yaml-language-server",

      -- Formatters
      "black",
      "clang-format",
      "prettier",
      "shfmt",
      "stylua",
    },
  },
}
