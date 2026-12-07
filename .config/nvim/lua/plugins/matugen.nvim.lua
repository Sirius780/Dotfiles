return {
  "Senal-D-A-Gunaratna/matugen.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    local function make_transparent()
      local groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "SignColumn",
        "EndOfBuffer",
--        "StatusLine",
--        "StatusLineNC",

        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeEndOfBuffer",

        "TabLine",
        "TabLineFill",
        "TabLineSel",
        "BufferLineFill",
        "BufferLineBackground",
        "BufferLineBufferVisible",
        "BufferLineBufferSelected",
        "BufferLineSeparator",
        "BufferLineSeparatorVisible",
        "BufferLineSeparatorSelected",
        "BufferLineIndicatorSelected",
        "BufferLineModified",
        "BufferLineModifiedVisible",
        "BufferLineModifiedSelected",
        "BufferLineDevIconLuaSelected",
      }
      for _, group in ipairs(groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none" })
      end
    end

    vim.api.nvim_create_autocmd("ColorScheme", {
      pattern = "*",
      callback = make_transparent,
    })

    require("matugen").setup({
      load_theme = true,
      palette_path = vim.fn.expand("~/.cache/matugen/nvim-colors.json"),
    })

    make_transparent()
  end,
}
