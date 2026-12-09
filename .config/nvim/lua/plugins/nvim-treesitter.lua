return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    local languages = {
      "bash",
      "json",
      "yaml",
      "toml",
      "kdl",
      "css",
      "python",
      "html",
    }
    ts.install(languages)
    vim.api.nvim_create_autocmd("FileType", {
      pattern = languages,
      callback = function(args)
        local buf = args.buf
        vim.treesitter.start(buf)
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.wo.foldmethod = "expr"
        vim.wo.foldlevel = 99
      end,
    })
  end,
}

