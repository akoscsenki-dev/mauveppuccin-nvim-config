local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
    vim.cmd [[packadd packer.nvim]]
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

return require('packer').startup(function(use)
  use {
	-- Smooth Scrolling
	-- 'karb94/neoscroll.nvim',
	-- Smooth Cursor
	"sphamba/smear-cursor.nvim",
	-- Image rendering
	'3rd/image.nvim',
	-- AI model integration
	'olimorris/codecompanion.nvim',
	-- Surround
	'kylechui/nvim-surround',
	-- Flutter Tools
	'nvim-flutter/flutter-tools.nvim',
    -- Package Manager
    'wbthomason/packer.nvim',
    -- Theme
    'folke/tokyonight.nvim',
	'catppuccin/nvim',
    -- File Manager
    'nvim-tree/nvim-tree.lua',
    'nvim-tree/nvim-web-devicons',
    -- Bottom Command Line
    'nvim-lualine/lualine.nvim',
    -- Search Engine
		{
    'nvim-telescope/telescope.nvim',
		requires = 'nvim-telescope/telescope-fzf-native.nvim'
		},
		-- Telescope Optimization
		{ 'nvim-telescope/telescope-fzf-native.nvim', run = 'make' },
    -- Code Highlighting
	{
    	'nvim-treesitter/nvim-treesitter',
		branch = 'main',
	},
    -- Plenary String Compatibility
    'nvim-lua/plenary.nvim',
    -- Git Commit Signs
    'lewis6991/gitsigns.nvim',
    -- LSPs, Error Handling
    'neovim/nvim-lspconfig',
    'williamboman/mason-lspconfig.nvim',
    'williamboman/mason.nvim',
    -- Code Completion and Snippets
    'hrsh7th/nvim-cmp',
    'hrsh7th/cmp-nvim-lsp',
    'L3MON4D3/LuaSnip',
    'saadparwaiz1/cmp_luasnip',
    'rafamadriz/friendly-snippets',
	-- Transparency
    'xiyaowong/transparent.nvim',
	-- Bracket and Quote Pairs
	'windwp/nvim-autopairs',
	-- Startup Page
	'goolord/alpha-nvim',
	-- Fast Commenting 
	'numToStr/Comment.nvim',
	'romgrk/barbar.nvim',
    }
  -- My plugins here
  -- use 'foo1/bar1.nvim'
  -- use 'foo2/bar2.nvim'

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if packer_bootstrap then
    require('packer').sync()
  end
end)
