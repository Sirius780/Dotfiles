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
    local filetypes = {}
    for _, lang in ipairs(languages) do
      vim.list_extend(filetypes, vim.treesitter.language.get_filetypes(lang))
    end
    vim.api.nvim_create_autocmd("FileType", {
      pattern = filetypes,
      callback = function(args)
        local buf = args.buf
        if pcall(vim.treesitter.start, buf) then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo.foldmethod = "expr"
          vim.wo.foldlevel = 99
        end
      end,
    })
  end,
}
