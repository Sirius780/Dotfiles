return {
  "saghen/blink.cmp",
  version = "*", -- Descarga el binario precompilado (no requiere compilar en Rust)
  dependencies = {
    "rafamadriz/friendly-snippets", -- Colección de snippets listos para todos los lenguajes
  },
  opts = {
    -- Atajos del menú de autocompletado:
    -- "default" usa Ctrl+y para aceptar, Ctrl+n/p para bajar/subir
    -- "super-tab" usa Tab para aceptar y flechas/Ctrl+n/p para moverte (muy cómodo)
    keymap = { preset = "super-tab" },

    appearance = {
      nerd_font_variant = "mono",
    },

    -- Fuentes de donde saca las sugerencias:
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },

    -- Ventana de documentación flotante al lado de la sugerencia seleccionada
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
    },
  },
}
