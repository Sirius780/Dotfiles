return {
  "neovim/nvim-lspconfig",
  dependencies = { "saghen/blink.cmp" },
  config = function()
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    -- 1. Configurar Ruff (Linting y Formateo)
    vim.lsp.config("ruff", {
      capabilities = capabilities,
    })

    -- 2. Configurar Pyright (Autocompletado, definiciones y tipos)
    vim.lsp.config("pyright", {
      capabilities = capabilities,
      settings = {
        pyright = {
          disableOrganizeImports = true,
        },
        python = {
          analysis = {
            ignore = { "*" },
          },
        },
      },
    })

    -- Activar ambos servidores
    vim.lsp.enable({ "ruff", "pyright" })

    -- 3. Atajos locales al buffer (se activan solo cuando hay un LSP corriendo)
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
      callback = function(ev)
        local opts = { buffer = ev.buf }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Ir a definición" }))
        vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Ver referencias" }))
        vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Ver documentación" }))
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "Acciones de código" }))
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Renombrar símbolo" }))
        vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, vim.tbl_extend("force", opts, { desc = "Ver error de línea" }))
      end,
    })

    -- 4. Formatear automáticamente al guardar usando solo Ruff
    vim.api.nvim_create_autocmd("BufWritePre", {
      pattern = "*.py",
      callback = function(args)
        vim.lsp.buf.format({
          bufnr = args.buf,
          async = false,
          filter = function(client)
            return client.name == "ruff"
          end,
        })
      end,
    })
  end,
}
