local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = false
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.wrap = false

-- Indentation
opt.autoindent = true
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4

-- Clipboard
opt.clipboard = "unnamedplus"

-- Search / editing
opt.ignorecase = true
opt.smartcase = true
opt.mouse = "a"
opt.splitright = true
opt.splitbelow = true
opt.swapfile = false
opt.undofile = true

-- Don't show mode twice because lualine handles it.
opt.showmode = false

-- Filetype detection for Docker / Docker Compose
vim.filetype.add({
  filename = {
    ["Dockerfile"] = "dockerfile",
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
  pattern = {
    ["Dockerfile%..*"] = "dockerfile",
    [".*%.dockerfile"] = "dockerfile",
    ["docker%-compose%..*%.ya?ml"] = "yaml.docker-compose",
    ["compose%..*%.ya?ml"] = "yaml.docker-compose",
  },
})

-- 2-space indentation for Web & YAML/Docker Compose
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "html",
    "css",
    "scss",
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
    "json",
    "jsonc",
    "yaml",
    "yaml.docker-compose",
  },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})
