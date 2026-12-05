return {
  {
    "saghen/blink.cmp",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    version = "v1.*",
    opts = {
      keymap = {
        ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide" },
        ["<Tab>"] = { "select_next", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
      },
      appearance = {
        use_nvim_cmp_as_default = true,
        nerd_font_variant = "mono",
      },
      completion = {
        list = {
          selection = {
            -- Tự chọn sẵn gợi ý đầu tiên để bấm Enter là nhận luôn, Tab/S-Tab để di chuyển lên xuống
            preselect = true,
            auto_insert = false,
          },
        },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 200,
        },
        menu = {
          draw = {
            columns = {
              { "kind_icon" },
              { "label", "label_description", gap = 1 },
              { "source_name" },
            },
          },
        },
      },
      signature = {
        enabled = true,
      },
      fuzzy = {
        sorts = { "exact", "score", "sort_text" },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {
          lsp = {
            score_offset = 10,
          },
          path = {
            score_offset = 3,
          },
          snippets = {
            score_offset = -3,
            min_keyword_length = 2,
          },
          buffer = {
            score_offset = -5,
            min_keyword_length = 3,
          },
        },
      },
    },
  },
}
