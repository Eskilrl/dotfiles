-- lua/eskilrl/plugins.lua
return {
  -- Telescope
  {
    'nvim-telescope/telescope.nvim',
    version = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
  },

  -- Color Scheme
  {
    'rose-pine/neovim',
    name = 'rose-pine',
  },

  -- Treesitter
  {
    'nvim-treesitter/nvim-treesitter',
    branch = "master",
    lazy = false,
    build = ':TSUpdate',
  },
  'nvim-treesitter/playground',

  -- ThePrimeagen Plugins
  'ThePrimeagen/harpoon',
  'mbbill/undotree',

  -- Git
  'tpope/vim-fugitive',

  -- neo-tree
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
  },

  {
    'nvim-telescope/telescope-ui-select.nvim',
    config = function()
    require("telescope").setup({
      extensions = {
        ["ui-select"] = {
          require("telescope.themes").get_dropdown {
          }
        }
      }
    })
    require("telescope").load_extension("ui-select")
  end
 },
 {
   'chomosuke/typst-preview.nvim',
   lazy = false, -- or ft = 'typst'
   version = '1.*',
   opts = {}, -- lazy.nvim will implicitly calls `setup {}`
 },
}

