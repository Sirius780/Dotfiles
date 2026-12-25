return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = true,
  },
  {
    "Senal-D-A-Gunaratna/matugen.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local function apply_all()
        -- 1. Tu transparencia original
        local groups = {
          "Normal",
          "NormalNC",
          "NormalFloat",
          "FloatBorder",
          "SignColumn",
          "EndOfBuffer",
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

        -- 2. Inyectamos SOLO la paleta de sintaxis de Catppuccin Mocha en el código
        local ok, palettes = pcall(require, "catppuccin.palettes")
        if ok then
          local cp = palettes.get_palette("mocha")
          local syntax = {
            ["@keyword"] = { fg = cp.mauve, bold = true },
            ["@keyword.import"] = { fg = cp.mauve, bold = true },
            ["@keyword.function"] = { fg = cp.mauve, italic = true },
            ["@keyword.return"] = { fg = cp.red, bold = true },

            ["@function"] = { fg = cp.blue, bold = true },
            ["@function.call"] = { fg = cp.blue },
            ["@function.method.call"] = { fg = cp.blue },
            ["@function.builtin"] = { fg = cp.sapphire, italic = true },
            ["@lsp.type.function"] = { fg = cp.blue, bold = true },
            ["@lsp.type.method"] = { fg = cp.blue },

            ["@type"] = { fg = cp.yellow, bold = true },
            ["@type.builtin"] = { fg = cp.yellow, italic = true },
            ["@lsp.type.class"] = { fg = cp.yellow, bold = true },

            ["@string"] = { fg = cp.green },
            ["@string.escape"] = { fg = cp.pink, bold = true },

            ["@number"] = { fg = cp.peach, bold = true },
            ["@boolean"] = { fg = cp.peach, bold = true },
            ["@constant.builtin"] = { fg = cp.peach, bold = true },

            ["@module"] = { fg = cp.teal, italic = true },
            ["@lsp.type.namespace"] = { fg = cp.teal, italic = true },
            ["@variable.parameter"] = { fg = cp.maroon, italic = true },
            ["@property"] = { fg = cp.lavender },

            ["@variable"] = { fg = cp.text },
            ["@lsp.type.variable"] = { fg = cp.text },
            ["@operator"] = { fg = cp.sky },
            ["@punctuation.bracket"] = { fg = cp.overlay2 },
            ["@punctuation.delimiter"] = { fg = cp.overlay2 },
            ["@comment"] = { fg = cp.overlay0, italic = true },
          }
          for group, opts in pairs(syntax) do
            vim.api.nvim_set_hl(0, group, opts)
          end
        end
      end

      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "*",
        callback = apply_all,
      })

      require("matugen").setup({
        load_theme = true,
        palette_path = vim.fn.expand("~/.cache/matugen/nvim-colors.json"),
      })

      apply_all()
    end,
  },
}


