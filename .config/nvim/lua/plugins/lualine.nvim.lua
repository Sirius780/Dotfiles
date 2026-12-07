return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = "auto",  
      section_separators = { left = "🭡", right = "🭅" },
      component_separators = { left = "🭅🭡", right = "🭅🭡" },
    },
    sections = {
      lualine_a = { "mode", },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = {
        {
        'filename',
      file_status = true,      
      newfile_status = false,
      path = 1,
      shorting_target = 40,
      symbols = {
        modified = '[+]',
        readonly = '[-]',
        unnamed = '[No Name]',
        newfile = '[New]',
      },
    },
  },
      lualine_x = { "location", "progress", "filetype" },
      lualine_y = { "selectioncount", "searchcount" },
      lualine_z = { { "datetime", style = "%H:%M:%S", } }
    }
  }
}
