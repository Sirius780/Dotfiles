return {
  { "catppuccin/nvim", name = "catppuccin", lazy = true },
  { "folke/tokyonight.nvim", lazy = true },
  { "ellisonleao/gruvbox.nvim", lazy = true },
  { "rebelot/kanagawa.nvim", lazy = true },
  { "rose-pine/neovim", name = "rose-pine", lazy = true },

  {
    "Senal-D-A-Gunaratna/matugen.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- 1. Set the exact order in which themes appear in the picker
      local theme_order = {
        "matugen",
        "catppuccin",
        "tokyonight",
        "gruvbox",
        "kanagawa",
        "rosepine",
      }

      local state_file = vim.fn.stdpath("state") .. "/syntax_theme.txt"
      local ok_read, saved = pcall(vim.fn.readfile, state_file)
      local current_theme = (ok_read and saved[1] ~= "") and saved[1] or theme_order[1]

      -- 2. Syntax color palettes
      local palettes = {
        matugen = function()
          local ok, raw = pcall(vim.fn.readfile, vim.fn.expand("~/.cache/matugen/nvim-colors.json"))
          if not ok then
            return nil
          end
          local c = vim.json.decode(table.concat(raw, "\n"))
          return {
            kw = c.primary, fn = c.tertiary, str = c.secondary, typ = c.inverse_primary,
            num = c.error, mod = c.tertiary_fixed_dim, param = c.secondary_fixed_dim, prop = c.primary_fixed_dim,
            var = c.on_surface, op = c.on_surface_variant, punct = c.outline, comment = c.outline,
            ret = c.error,
          }
        end,

        catppuccin = function()
          local c = require("catppuccin.palettes").get_palette("mocha")
          return {
            kw = c.mauve, fn = c.blue, str = c.green, typ = c.yellow,
            num = c.peach, mod = c.teal, param = c.maroon, prop = c.lavender,
            var = c.text, op = c.sky, punct = c.overlay2, comment = c.overlay0,
            ret = c.red,
          }
        end,

        tokyonight = function()
          local c = require("tokyonight.colors").setup({ style = "night" })
          return {
            kw = c.purple, fn = c.blue, str = c.green, typ = c.yellow,
            num = c.orange, mod = c.cyan, param = c.red1, prop = c.green1,
            var = c.fg, op = c.blue5, punct = c.fg_dark, comment = c.comment,
            ret = c.red,
          }
        end,

        gruvbox = function()
          local c = require("gruvbox").palette
          return {
            kw = c.bright_red, fn = c.bright_green, str = c.bright_yellow, typ = c.bright_blue,
            num = c.bright_purple, mod = c.bright_aqua, param = c.bright_orange, prop = c.light2,
            var = c.light1, op = c.bright_aqua, punct = c.gray, comment = c.gray,
            ret = c.bright_red,
          }
        end,

        kanagawa = function()
          local c = require("kanagawa.colors").setup({ theme = "wave" }).palette
          return {
            kw = c.oniViolet, fn = c.crystalBlue, str = c.springGreen, typ = c.waveAqua2,
            num = c.sakuraPink, mod = c.lightBlue, param = c.surimiOrange, prop = c.carpYellow,
            var = c.fujiWhite, op = c.boatYellow2, punct = c.fujiGray, comment = c.fujiGray,
            ret = c.peachRed,
          }
        end,

        rosepine = function()
          local c = require("rose-pine.palette")
          return {
            kw = c.pine, fn = c.rose, str = c.gold, typ = c.foam,
            num = c.iris, mod = c.foam, param = c.iris, prop = c.text,
            var = c.text, op = c.subtle, punct = c.muted, comment = c.muted,
            ret = c.love,
          }
        end,
      }

      -- 3. Transparent UI groups
      local transparent_groups = {
        "Normal", "NormalNC", "NormalFloat", "FloatBorder", "SignColumn", "EndOfBuffer",
        "NeoTreeNormal", "NeoTreeNormalNC", "NeoTreeEndOfBuffer",
        "TabLine", "TabLineFill", "TabLineSel",
        "BufferLineFill", "BufferLineBackground", "BufferLineBufferVisible",
        "BufferLineBufferSelected", "BufferLineSeparator", "BufferLineSeparatorVisible",
        "BufferLineSeparatorSelected", "BufferLineIndicatorSelected", "BufferLineModified",
        "BufferLineModifiedVisible", "BufferLineModifiedSelected", "BufferLineDevIconLuaSelected",
      }

      local function set_hl_batch(groups, style)
        for _, group in ipairs(groups) do
          vim.api.nvim_set_hl(0, group, style)
        end
      end

      -- 4. Apply transparency and syntax highlights
      local function apply_theme()
        set_hl_batch(transparent_groups, { bg = "none" })

        local loader = palettes[current_theme]
        if not loader then
          return
        end
        local ok, p = pcall(loader)
        if not ok or not p then
          return
        end

        set_hl_batch({ "@keyword", "@keyword.import" }, { fg = p.kw, bold = true })
        set_hl_batch({ "@keyword.function" }, { fg = p.kw, italic = true })
        set_hl_batch({ "@keyword.return" }, { fg = p.ret, bold = true })

        set_hl_batch({ "@function", "@lsp.type.function" }, { fg = p.fn, bold = true })
        set_hl_batch({ "@function.call", "@function.method.call", "@lsp.type.method" }, { fg = p.fn })
        set_hl_batch({ "@function.builtin" }, { fg = p.fn, italic = true })

        set_hl_batch({ "@type", "@lsp.type.class" }, { fg = p.typ, bold = true })
        set_hl_batch({ "@type.builtin" }, { fg = p.typ, italic = true })

        set_hl_batch({ "@string" }, { fg = p.str })
        set_hl_batch({ "@string.escape", "@number", "@boolean", "@constant.builtin" }, { fg = p.num, bold = true })

        set_hl_batch({ "@module", "@lsp.type.namespace", "@variable.parameter" }, { fg = p.mod, italic = true })
        set_hl_batch({ "@property" }, { fg = p.prop })
        set_hl_batch({ "@variable", "@lsp.type.variable" }, { fg = p.var })

        set_hl_batch({ "@operator" }, { fg = p.op })
        set_hl_batch({ "@punctuation.bracket", "@punctuation.delimiter" }, { fg = p.punct })
        set_hl_batch({ "@comment" }, { fg = p.comment, italic = true })
      end

      -- 5. Interactive theme picker and persistence
      local function open_theme_selector()
        vim.ui.select(theme_order, { prompt = "Select syntax theme:" }, function(choice)
          if not choice then
            return
          end
          current_theme = choice
          pcall(vim.fn.writefile, { choice }, state_file)
          apply_theme()
        end)
      end

      vim.api.nvim_create_user_command("SyntaxTheme", open_theme_selector, { desc = "Select syntax theme" })
      vim.keymap.set("n", "<leader>th", open_theme_selector, { desc = "Select syntax theme" })

      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "*",
        callback = apply_theme,
      })

      require("matugen").setup({
        load_theme = true,
        palette_path = vim.fn.expand("~/.cache/matugen/nvim-colors.json"),
      })

      apply_theme()
    end,
  },
}

