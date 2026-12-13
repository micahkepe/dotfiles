return {
  "mason-org/mason.nvim",
  cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonInstallAll" },
  init = function()
    vim.env.PATH = vim.fn.stdpath "data" .. "/mason/bin:" .. vim.env.PATH
  end,
  config = function(_, opts)
    dofile(vim.g.base46_cache .. "mason")
    require("mason").setup(opts)
  end,
  opts = {
    PATH = "skip", -- setup above
    max_concurrent_installers = 10,
  },
}
