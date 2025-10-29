-- Example plugin configuration
-- Add your plugins here following this structure

return {
   -- Rose Pine color scheme
  {
    'rose-pine/neovim',
    name = 'rose-pine',
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd('colorscheme rose-pine')
    end
  },
   -- Telescope
   {
     "nvim-telescope/telescope.nvim",
     dependencies = {
       "nvim-lua/plenary.nvim",
       {
         "nvim-telescope/telescope-fzf-native.nvim",
         build = "make",
       },
     },
     keys = {
       { "<leader>pf", "<cmd>Telescope find_files<cr>", desc = "Find files" },
       { "<C-pg>", "<cmd>Telescope git_files<cr>", desc = "Find Git files" },
       { "<leader>ps", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
     },
     config = function()
       require("telescope").setup({
         -- your telescope config here
       })
       require('telescope').load_extension('fzf')
     end,
   },

   -- Treesitter: syntax highlighting and tree parsing
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    event = { 'BufReadPre', 'BufNewFile' }
  },

  -- Treesitter playground for exploring syntax trees
  {
    'nvim-treesitter/playground',
    dependencies = { 'nvim-treesitter/nvim-treesitter' }
  },

  -- Plenary: utility functions library
  'nvim-lua/plenary.nvim',

  -- Harpoon: quick file navigation
  'ThePrimeagen/harpoon',

  -- Undotree: visualize undo history
   {
    'mbbill/undotree',
    config = function()
      vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle)
    end
   },

  -- Vim Fugitive: Git integration
  {
   'tpope/vim-fugitive',
   config = function ()
     vim.keymap.set("n", "<leader>gs", vim.cmd.Git);
   end
  },

  -- Vim Tmux Navigator: seamless tmux/neovim navigation
  'christoomey/vim-tmux-navigator',

  -- Mason: package manager for LSP servers, linters, formatters
  {
    'williamboman/mason.nvim',
    cmd = 'Mason',
    build = ':MasonUpdate',
    config = function()
      require('mason').setup()
    end
  },

    -- LSP Config: built-in to Neovim 0.11+ (vim.lsp.config)
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim' },
    config = function()
      require('mason-lspconfig').setup({
        -- Auto-install these LSP servers
        ensure_installed = { 'lua_ls', 'ts_ls', 'pyright' },
        automatic_installation = true,
      })
    end
  },


  -- Lazydev: Neovim API LSP for .lua files
  -- Auto-downloads Neovim LSP when you open lua files
  {
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        { path = 'luvit-meta/library', words = { 'vim' } },
      },
    },
  },

  -- Blink.cmp: modern, fast completion engine
  {
    'saghen/blink.cmp',
    dependencies = {
      'rafamadriz/friendly-snippets',
      'L3MON4D3/LuaSnip',
    },
    version = '*',
    opts = {
      keymap = { preset = 'default' },
      appearance = {
        use_nvim_cmp_as_default = true,
      },
      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
      },
    },
  },

  -- Autopairs: auto-close brackets, quotes, etc.
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    config = function()
      require('nvim-autopairs').setup {}
    end
  },

  -- Git signs: show git changes in gutter
  {
    'lewis6991/gitsigns.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('gitsigns').setup {
        on_attach = function(bufnr)
          local gs = package.loaded.gitsigns

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map('n', ']c', function()
            if vim.wo.diff then return ']c' end
            vim.schedule(function() gs.next_hunk() end)
            return '<Ignore>'
          end, {expr=true})

          map('n', '[c', function()
            if vim.wo.diff then return '[c' end
            vim.schedule(function() gs.prev_hunk() end)
            return '<Ignore>'
          end, {expr=true})

          -- Actions
          map('n', '<leader>hs', gs.stage_hunk)
          map('n', '<leader>hr', gs.reset_hunk)
          map('v', '<leader>hs', function() gs.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
          map('v', '<leader>hr', function() gs.reset_hunk {vim.fn.line('.'), vim.fn.line('v')} end)
          map('n', '<leader>hS', gs.stage_buffer)
          map('n', '<leader>hu', gs.undo_stage_hunk)
          map('n', '<leader>hR', gs.reset_buffer)
          map('n', '<leader>hp', gs.preview_hunk)
          map('n', '<leader>hb', function() gs.blame_line{full=true} end)
          map('n', '<leader>tb', gs.toggle_current_line_blame)
          map('n', '<leader>hd', gs.diffthis)
          map('n', '<leader>hD', function() gs.diffthis('~') end)
          map('n', '<leader>td', gs.toggle_deleted)

          -- Text object
          map({'o', 'x'}, 'ih', ':<C-U>Gitsigns select_hunk<CR>')
        end
      }
    end
  },

  -- Comment.nvim: easy commenting
  {
    'numToStr/Comment.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('Comment').setup()
    end
  },

    -- Which-key: shows available keybindings when you press leader
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    config = function()
      require('which-key').setup({
        preset = 'modern',
        delay = 500,
      })
    end
  },

  -- Conform: code formatter integration
  {
    'stevearc/conform.nvim',
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require('conform').setup({
        formatters_by_ft = {
          lua = { 'stylua' },
          python = { 'black' },
          javascript = { 'prettier' },
          typescript = { 'prettier' },
          json = { 'prettier' },
          markdown = { 'prettier' },
        },
        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true,
        },
      })
      -- Format with Space+f (mapped in LSP config, but this handles non-LSP formatters)
      vim.keymap.set("n", "<leader>fmt", function()
        require("conform").format({ async = true, lsp_fallback = true })
      end, { noremap = true })
    end
  },

  -- Treesitter textobjects: enhanced text objects (daf, dif, etc.)
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
      require('nvim-treesitter.configs').setup({
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              af = '@function.outer',
              ['if'] = '@function.inner',
              ac = '@class.outer',
              ['ic'] = '@class.inner',
              ab = '@block.outer',
              ib = '@block.inner',
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              [']f'] = '@function.outer',
              [']c'] = '@class.outer',
            },
            goto_previous_start = {
              ['[f'] = '@function.outer',
              ['[c'] = '@class.outer',
            },
          },
        },
      })
    end
  },

  -- Trouble: better diagnostics/quickfix UI
  {
    'folke/trouble.nvim',
    cmd = 'Trouble',
    config = function()
      require('trouble').setup({
        focus = true,
      })
      -- Open trouble with Space+tt
      vim.keymap.set("n", "<leader>tt", "<cmd>Trouble diagnostics toggle<CR>", { noremap = true })
      vim.keymap.set("n", "<leader>tq", "<cmd>Trouble quickfix toggle<CR>", { noremap = true })
    end
  },

  -- Persistence: session management (auto-save and restore)
  {
    'folke/persistence.nvim',
    event = 'VeryLazy',
    config = function()
      require('persistence').setup({
        dir = vim.fn.expand(vim.fn.stdpath 'state' .. '/sessions/'),
        options = { 'buffers', 'curdir', 'tabpages', 'winsize', 'help', 'globals', 'skiprtp' },
        pre_save = nil,
      })
      -- Save session with Space+qs
      vim.keymap.set("n", "<leader>qs", function() require('persistence').save() end, { noremap = true })
      -- Restore session with Space+qr
      vim.keymap.set("n", "<leader>qr", function() require('persistence').load() end, { noremap = true })
      -- Restore last session with Space+ql
      vim.keymap.set("n", "<leader>ql", function() require('persistence').load({ last = true }) end, { noremap = true })
    end
  }
}

