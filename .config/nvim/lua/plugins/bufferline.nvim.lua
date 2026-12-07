return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  event = "VeryLazy",
  keys = {
    { "<A-Right>", "<cmd>BufferLineCycleNext<CR>", desc = "Siguiente pestaña" },
    { "<A-Left>", "<cmd>BufferLineCyclePrev<CR>", desc = "Pestaña anterior" },
    { "<A-Down>", "<cmd>bp | bd #<CR>", desc = "Cerrar pestaña actual" },
  },
  opts = {
    options = {
      mode = "buffers",
      separator_style = "thin",
      diagnostics = "nvim_lsp",
      always_show_bufferline = false,
      show_buffer_close_icons = false,
      show_close_icon = false,
      offsets = {
        {
          filetype = "neo-tree",
          text = "Explorador",
          highlight = "Directory",
          text_align = "left",
        },
      },
    },
  },
}
