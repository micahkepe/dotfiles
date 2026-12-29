-- base46 LSP highlights and NvChad's diagnostic signs/virtual text style
dofile(vim.g.base46_cache .. "lsp")
require("nvchad.lsp").diagnostic_config()

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- LSP Servers with no additional configuration needed
-- NOTE: servers configured explicitly below  are NOT listed here to avoid
-- double-config.
local servers = {
  "basedpyright",
  "bashls",
  "biome",
  "dts_lsp",
  "fish_lsp",
  "jdtls",
  "just",
  "nixd",
  "protols",
  "ruff",
  "slang_server",
  "texlab",
  "tombi",
  "typos_lsp",
  "verible",
  "yamlls",
}

vim.lsp.enable(servers)

vim.lsp.config("ocamllsp", {
  cmd = { "ocamllsp" },
  filetypes = {
    "ocaml",
    "ocaml.interface",
    "ocaml.menhir",
    "ocaml.ocamllex",
    "dune",
    "reason",
  },
  root_markers = {
    { "dune-project", "dune-workspace" },
    { "*.opam", "esy.json", "package.json" },
    ".git",
  },
  settings = {},
})

vim.lsp.enable "ocamllsp"

-- wgsl_analyzer
-- https://github.com/wgsl-analyzer/wgsl-analyzer/blob/main/docs/book/src/other_editors.md#vimneovim
vim.lsp.config("wgsl_analyzer", {
  filetypes = { "wgsl", "wesl" },
})
vim.lsp.enable "wgsl_analyzer"

-- CSS LSP — silence Tailwind v4 at-rule warnings
vim.lsp.config("cssls", {
  settings = {
    css = { lint = { unknownAtRules = "ignore" } },
    scss = { lint = { unknownAtRules = "ignore" } },
  },
})
vim.lsp.enable "cssls"

-- Golang LSP
vim.lsp.config("gopls", {
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        shadow = true,
      },
      staticcheck = true,
    },
  },
})
vim.lsp.enable "gopls"

-- C LSP
vim.lsp.config("clangd", {
  cmd = { "clangd" }, -- Ensure clangd is being used
  filetypes = { "c", "cpp", "objc", "objcpp" },
})
vim.lsp.enable "clangd"

-- Tailwind CSS LSP
vim.lsp.config("tailwindcss", {
  filetypes = {
    "css",
    "html",
    "javascript",
    "javascriptreact",
    "rust",
    "svelte",
    "typescript",
    "typescriptreact",
    "vue",
  },
  settings = {
    tailwindCSS = {
      classAttributes = { "class", "className", "classList", "ngClass" },
      lint = {
        cssConflict = "warning",
        invalidApply = "error",
        invalidConfigPath = "error",
        invalidScreen = "error",
        invalidTailwindDirective = "error",
        invalidVariant = "error",
        recommendedVariantOrder = "warning",
      },
      includeLanguages = {
        eelixir = "html-eex",
        eruby = "erb",
        rust = "html",
      },
      validate = true,
    },
  },
})
vim.lsp.enable "tailwindcss"

-- TypeScript
local ts_lang = {
  suggest = { completeFunctionCalls = false, autoImports = false },
  preferences = { includePackageJsonAutoImports = "off" },
}
vim.lsp.config("vtsls", {
  settings = {
    vtsls = { autoUseWorkspaceTsdk = true },
    typescript = vim.tbl_extend("force", ts_lang, {
      tsserver = { maxTsServerMemory = 12288 }, -- MB
    }),
    javascript = ts_lang,
  },
})
vim.lsp.enable "vtsls"

-- Harper LSP
vim.lsp.config("harper_ls", {
  cmd = { "harper-ls", "--stdio" },
  settings = {
    ["harper-ls"] = {
      userDictPath = "",
      fileDictPath = "",
      linters = {
        SpellCheck = true,
        SpelledNumbers = false,
        AnA = true,
        SentenceCapitalization = false,
        UnclosedQuotes = true,
        WrongQuotes = false,
        LongSentences = true,
        RepeatedWords = true,
        Spaces = true,
        Matcher = true,
        CorrectNumberSuffix = true,
      },
      codeActions = {
        ForceStable = false,
      },
      markdown = {
        IgnoreLinkTitle = false,
      },
      diagnosticSeverity = "hint",
      isolateEnglish = false,
    },
  },
})
-- vim.lsp.enable "harper_ls"

-- Lua
-- https://github.com/neovim/nvim-lspconfig/blob/master/lsp/lua_ls.lua
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      workspace = {
        -- Make the server aware of Neovim runtime files
        library = {
          vim.fn.expand "$VIMRUNTIME/lua",
          "{3rd}/luv/library",
          "{3rd}/busted/library",
        },
        checkThirdParty = false,
      },
    },
  },
})
vim.lsp.enable "lua_ls"

vim.lsp.config("zls", {
  cmd = { "zls" },
  filetypes = { "zig", "zir" },
  root_markers = { "zls.json", "build.zig", ".git" },
  settings = {
    zls = {
      enable_build_on_save = true,
      enable_snippets = true,
    },
  },
})
vim.lsp.enable "zls"
