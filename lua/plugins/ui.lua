return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1001,
    opts = function(_, opts)
      opts.flavor = "mocha"
      opts.integrations = { blink_cmp = true }
    end,
  },
  {
    "dstein64/nvim-scrollview",
    event = "VeryLazy",
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options.section_separators = { left = "", right = "" }
    end,
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    event = "VeryLazy",
  },
  {
    {
      "folke/noice.nvim",
      opts_extend = { "routes" },
      opts = {
        routes = {
          {
            filter = {
              event = "lsp",
              kind = "progress",
              find = "jdtls",
            },
            opts = { skip = true },
          },
        },
      },
    },
  },
}
