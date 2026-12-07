return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" }, -- Se carga solo al abrir un archivo
  opts = {
    signs = {
      add = { text = "┃" },
      change = { text = "┃" },
      delete = { text = "▁" },
      topdelete = { text = "▔" },
      changedelete = { text = "┃" },
      untracked = { text = "┆" },
    },
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      -- Saltar entre cambios (hunks) de Git en el archivo
      map("n", "]c", function() gs.nav_hunk("next") end, "Siguiente cambio Git")
      map("n", "[c", function() gs.nav_hunk("prev") end, "Cambio Git anterior")

      -- Acciones rápidas sobre el bloque de código donde está el cursor
      map("n", "<leader>gp", gs.preview_hunk, "Previsualizar cambio Git")
      map("n", "<leader>gr", gs.reset_hunk, "Deshacer este cambio Git")
      map("n", "<leader>gb", function() gs.blame_line({ full = true }) end, "Ver autor de esta línea (Git blame)")
    end,
  },
}
