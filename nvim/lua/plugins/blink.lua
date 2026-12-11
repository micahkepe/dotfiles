return {
  {
    "L3MON4D3/LuaSnip",
    dependencies = "rafamadriz/friendly-snippets",
    -- No `history`: it keeps finished snippets linked, so a later <Tab>
    -- jumps back into them. `region_check_events` leaves the current snippet
    -- once the cursor moves outside it; built-in replacement for the
    -- InsertLeave unlink autocmd from LuaSnip #258.
    opts = {
      updateevents = "TextChanged,TextChangedI",
      region_check_events = "CursorMoved",
    },
    config = function(_, opts)
      require("luasnip").config.set_config(opts)
      -- friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()
      -- lua/snippets/<filetype>.lua
      require("luasnip.loaders.from_lua").lazy_load {
        paths = vim.fn.stdpath "config" .. "/lua/snippets",
      }
    end,
  },

  {
    "saghen/blink.cmp",
    version = "1.*",
    event = { "InsertEnter", "CmdLineEnter" },
    dependencies = { "L3MON4D3/LuaSnip", "windwp/nvim-autopairs" },
    opts_extend = { "sources.default" },
    opts = function()
      local opts = require "nvchad.blink.config"
      local mods = {
        cmdline = {
          enabled = true,
          keymap = {
            ["<Tab>"] = { "show", "select_next", "fallback" },
            ["<S-Tab>"] = { "show", "select_prev", "fallback" },
            ["<CR>"] = { "accept", "fallback" },
          },
          completion = {
            menu = {
              auto_show = true,
            },
            list = {
              selection = {
                preselect = false,
                auto_insert = true,
              },
            },
            ghost_text = { enabled = true },
          },
        },
        completion = {
          documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
            window = { border = "single" },
          },
          menu = {
            draw = {
              -- We don't need label_description now because label and label_description are already
              -- combined together in label by colorful-menu.nvim.
              columns = { { "kind_icon" }, { "label", gap = 1 } },
              components = {
                label = {
                  text = function(ctx)
                    return require("colorful-menu").blink_components_text(ctx)
                  end,
                  highlight = function(ctx)
                    return require("colorful-menu").blink_components_highlight(
                      ctx
                    )
                  end,
                },
              },
            },
          },
        },
        fuzzy = { implementation = "prefer_rust_with_warning" },
      }
      opts = vim.tbl_deep_extend("force", opts, mods)

      opts.cmdline.sources = function()
        if vim.fn.getcmdtype() == ":" then
          return { "cmdline" }
        end
        return {}
      end
      return opts
    end,
  },
}
