return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      local ok, ts = pcall(require, "nvim-treesitter")
      if not ok then
        return
      end

      ts.setup({})

      vim.treesitter.language.register("yaml", "yaml.docker-compose")

      local ensure_installed = {
        "c",
        "cpp",
        "python",
        "lua",
        "bash",
        "markdown",
        "markdown_inline",
        "html",
        "css",
        "scss",
        "javascript",
        "typescript",
        "tsx",
        "jsdoc",
        "json",
        "php",
        "php_only",
        "go",
        "gomod",
        "dockerfile",
        "yaml",
      }

      if vim.fn.executable("tree-sitter") == 1 then
        local installed = ts.get_installed()
        local to_install = vim.tbl_filter(function(lang)
          return not vim.tbl_contains(installed, lang)
        end, ensure_installed)
        if #to_install > 0 then
          ts.install(to_install)
        end
      end

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
}
