-- 自动安装 lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    lazyrepo,
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- gruvbox
    {
      "sainnhe/gruvbox-material",
      lazy = false,
      priority = 1000,
      config = function()
        require("colorscheme")
      end,
    },
    -- treesitter（主分支不支持懒加载）
    {
      "nvim-treesitter/nvim-treesitter",
      branch = "main",
      lazy = false,
      build = ":TSUpdate",
      config = function()
        require("plugin-config.nvim-treesitter")
      end,
    },
    -- 图标（依赖）
    { "kyazdani42/nvim-web-devicons", lazy = true },
    -- nvim-tree
    {
      "kyazdani42/nvim-tree.lua",
      dependencies = { "kyazdani42/nvim-web-devicons" },
      cmd = {
        "NvimTreeOpen",
        "NvimTreeClose",
        "NvimTreeToggle",
        "NvimTreeFocus",
        "NvimTreeRefresh",
        "NvimTreeClipboard",
        "NvimTreeFindFile",
        "NvimTreeFindFileToggle",
        "NvimTreeResize",
        "NvimTreeCollapse",
        "NvimTreeCollapseKeepBuffers",
        "NvimTreeHiTest",
      },
      config = function()
        require("plugin-config.nvim-tree")
      end,
    },
    -- coc
    {
      "neoclide/coc.nvim",
      branch = "release",
      event = { "BufReadPre", "BufNewFile", "VeryLazy" },
      init = function()
        require("plugin-config.coc")
      end,
    },
    -- gitsigns
    {
      "lewis6991/gitsigns.nvim",
      event = { "BufReadPre", "BufNewFile" },
      config = function()
        require("plugin-config.gitsigns")
      end,
    },
    -- wakatime
    {
      "wakatime/vim-wakatime",
      event = "VeryLazy",
    },
    -- lualine
    {
      "nvim-lualine/lualine.nvim",
      lazy = false,
      dependencies = { "kyazdani42/nvim-web-devicons" },
      config = function()
        require("plugin-config.lualine")
      end,
    },
    -- autopairs
    {
      "windwp/nvim-autopairs",
      event = "InsertEnter",
      config = function()
        require("plugin-config.nvim-autopairs")
      end,
    },
    -- floaterm
    {
      "voldikss/vim-floaterm",
      cmd = {
        "FloatermNew",
        "FloatermUpdate",
        "FloatermShow",
        "FloatermHide",
        "FloatermKill",
        "FloatermToggle",
        "FloatermSend",
        "FloatermPrev",
        "FloatermNext",
        "FloatermFirst",
        "FloatermLast",
      },
    },
    -- notify
    {
      "rcarriga/nvim-notify",
      lazy = false,
      config = function()
        require("plugin-config.notify")
      end,
    },
    -- neogen
    {
      "danymat/neogen",
      dependencies = { "nvim-treesitter/nvim-treesitter" },
      cmd = "Neogen",
      config = function()
        require("plugin-config.neogen")
      end,
    },
    -- plenary（依赖）
    { "nvim-lua/plenary.nvim", lazy = true },
    -- telescope
    {
      "nvim-telescope/telescope.nvim",
      cmd = "Telescope",
      keys = {
        { "ff" },
        { "fg" },
        { "<leader>lf" },
        { "<leader>gd" },
        { "<leader>gc" },
        { "fb" },
        { "fh" },
      },
      dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-ui-select.nvim",
      },
      config = function()
        require("plugin-config.telescope")
      end,
    },
    -- telescope ui-select（依赖）
    { "nvim-telescope/telescope-ui-select.nvim", lazy = true },
    -- indent
    {
      "lukas-reineke/indent-blankline.nvim",
      event = { "BufReadPre", "BufNewFile" },
      config = function()
        require("plugin-config.indent")
      end,
    },
    -- leap
    {
      url = "https://codeberg.org/andyg/leap.nvim.git",
      keys = {
        { "s", mode = { "n", "x", "o" } },
      },
      config = function()
        require("plugin-config.leap")
      end,
    },
    -- todo-comments
    {
      "folke/todo-comments.nvim",
      event = { "BufReadPost", "BufNewFile" },
      cmd = "TodoTelescope",
      dependencies = { "nvim-lua/plenary.nvim" },
      config = function()
        require("plugin-config.todo")
      end,
    },
  },
})
