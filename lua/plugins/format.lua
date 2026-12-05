return {
  {
    "stevearc/conform.nvim",
    config = function()
      local conform = require("conform")

      conform.setup({
        formatters_by_ft = {
          c = { "clang_format" },
          cpp = { "clang_format" },
          python = { "ruff_organize_imports", "ruff_format" },
          javascript = { "prettier" },
          javascriptreact = { "prettier" },
          typescript = { "prettier" },
          typescriptreact = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          scss = { "prettier" },
          json = { "prettier" },
          jsonc = { "prettier" },
          markdown = { "prettier" },
          yaml = { "prettier" },
          ["yaml.docker-compose"] = { "prettier" },
          lua = { "stylua" },
          sh = { "shfmt" },
          bash = { "shfmt" },
          go = { "gofmt" },
        },
        format_on_save = function(bufnr)
          local ft = vim.bo[bufnr].filetype
          if ft == "yaml.docker-compose" then
            return {
              timeout_ms = 1000,
              lsp_format = "fallback",
            }
          end
        end,
      })

      local format_func = function()
        conform.format({
          lsp_format = "fallback",
          async = false,
          timeout_ms = 2000,
        })
      end

      vim.keymap.set({ "n", "v" }, "<leader>fm", format_func, { desc = "Định dạng code (Format)" })
      vim.keymap.set({ "n", "v" }, "<leader>cf", format_func, { desc = "Định dạng code (Format)" })
    end,
  },
}
