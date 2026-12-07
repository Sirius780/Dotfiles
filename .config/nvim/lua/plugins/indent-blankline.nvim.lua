return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  event = { "BufReadPost", "BufNewFile" },
  config = function()
    require("ibl").setup({
      indent = {
        char = "│",
        highlight = "IblIndent",
      },
      scope = {
        enabled = true,
        highlight = "IblScope",
        show_start = false,
        show_end = false,
        include = {
          node_type = {
            lua = { "table_constructor" },
          },
        },
      },
      exclude = {
        filetypes = { "help", "lazy", "mason", "dashboard" },
      },
    })
  end,
}

