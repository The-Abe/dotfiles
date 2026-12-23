local gh = require('config.utils').gh

-- [[ Installing and Configuring Plugins ]]
--
-- To install a plugin simply call `vim.pack.add` with its git url.
-- This will download the default branch of the plugin, which will usually be `main` or `master`
-- You can also have more advanced specs, which we will talk about later.
--
-- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
--
-- For example, lets say we want to install `guess-indent.nvim` - a plugin for
-- automatically detecting and setting the indentation.
--
-- We first install it from https://github.com/NMAC427/guess-indent.nvim
-- and then call its `setup()` function to start it with default settings.
vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
require('guess-indent').setup {}

-- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
--
-- See `:help gitsigns` to understand what each configuration key does.
-- Adds git related signs to the gutter, as well as utilities for managing changes
vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
require('gitsigns').setup {
  signs = {
    add = { text = '+' }, ---@diagnostic disable-line: missing-fields
    change = { text = '~' }, ---@diagnostic disable-line: missing-fields
    delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
    topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
    changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
  },
}

-- Useful plugin to show you pending keybinds.
vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
  win = {
    height = { min = 4, max = 25 },
    col = 4,
    padding = { 1, 1 },
    width = { min = 20, max = 120 },
  },
  layout = {
    width = { min = 20, max = 120 },
    spacing = 2
  },
  -- Delay between pressing a key and opening which-key (milliseconds)
  delay = 0,
  icons = {
    group = '',
    mappings = vim.g.have_nerd_font,
    rules = {
      -- Use the mini.icons "org" glyph for all Orgmode mappings. The global
      -- `<leader>o` root group has no buffer-local filetype, so it needs this rule too.
      { pattern = '^org', cat = 'filetype', name = 'org' },
      { pattern = 'date', icon = '' },
      { pattern = '^insert', icon = '' },
      { pattern = "^Agentic:", icon = '' },
    },
  },
  -- Document existing key chains
  spec = {
    { '<leader>s', group = 'Search', mode = { 'n', 'v' } },
    { '<leader>t', group = 'Toggle' },
    { '<leader>h', group = 'Git Hunk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
    { '<leader>c', group = 'Code', mode = { 'n' } },
    { '<leader>i', group = 'Insert', mode = { 'n' } },
    { '<leader>f', group = 'Files', mode = { 'n' } },
  },
}

-- [[ Colorscheme ]]
vim.pack.add { gh 'ellisonleao/gruvbox.nvim' }
require('gruvbox').setup {
  contrast = 'hard',
}

vim.cmd.colorscheme 'gruvbox'

-- Highlight todo, notes, etc in comments
vim.pack.add { gh 'folke/todo-comments.nvim' }
require('todo-comments').setup { signs = false }

-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
vim.pack.add { gh 'nvim-mini/mini.nvim' }

-- If a nerd font is available, load the icons module for pretty icons in various plugins.
if vim.g.have_nerd_font then
  require('mini.icons').setup()
  -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
  MiniIcons.mock_nvim_web_devicons()
end

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
  -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
  mappings = {
    around_next = 'aa',
    inside_next = 'ii',
  },
  n_lines = 500,
}

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require('mini.surround').setup()

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
local statusline = require 'mini.statusline'
-- Set `use_icons` to true if you have a Nerd Font
statusline.setup { use_icons = vim.g.have_nerd_font }

-- You can configure sections in the statusline by overriding their
-- default behavior. For example, here we set the section for
-- cursor location to LINE:COLUMN
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim

-- [[ render-markdown.nvim ]]
--  Improve viewing Markdown in Neovim
vim.pack.add { gh 'MeanderingProgrammer/render-markdown.nvim' }
require('render-markdown').setup {
  completions = { lsp = { enabled = true } },
  sign = {
    enabled = false,
  },
  indent = {
    enabled = true,
    icon = '  ',
    per_level = 2,
  },
  code = {
    border = 'thick',
  },
  heading = {
    icons = {'§ '},
    signs = {'1','2','3','4','5','6'},
    position = 'inline',
    backgrounds = {
      'GruvboxPurpleBold',
      'GruvboxOrangeBold',
      'GruvboxGreenBold',
      'GruvboxBlueBold',
      'GruvboxYellowBold',
      'GruvboxRedBold',
    },
    foregrounds = {
      'GruvboxPurpleBold',
      'GruvboxOrangeBold',
      'GruvboxGreenBold',
      'GruvboxBlueBold',
      'GruvboxYellowBold',
      'GruvboxRedBold',
    },
  },
  checkbox = {
    checked = {
      icon = ' ',
    },
    custom = {
      migrated = { raw = '[>]', rendered = ' ', highlight = 'RenderMarkdownTodo', scope_highlight = nil },
    },
  }
}

-- [[ datepicker.nvim ]]
--  Floating calendar to pick a date and insert it into the buffer
vim.pack.add {
  gh 'folke/snacks.nvim',
  gh 'Dzejkop/datepicker.nvim',
}

local function insert_at_cursor(text)
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  vim.api.nvim_set_current_line(line:sub(1, col + 1) .. text .. line:sub(col + 2))
  vim.api.nvim_win_set_cursor(0, { row, col + 1 + #text })
end

vim.keymap.set('n', '<leader>id', function()
  require('datepicker').open {
    week_start = 'monday',
    on_select = function(d) insert_at_cursor(d.iso) end,
  }
end, { desc = 'Date' })

vim.keymap.set('n', '<leader>iD', function() insert_at_cursor(os.date '%Y-%m-%d') end, { desc = 'Today' })
vim.keymap.set('n', '<leader>it', function() insert_at_cursor(os.date '%H:%M') end, { desc = 'Time' })
vim.keymap.set('n', '<leader>iT', function() insert_at_cursor(os.date '%Y-%m-%d %H:%M') end, { desc = 'DateTime' })

vim.keymap.set('n', '<leader>iu', function()
  local uuid = table.concat({
    vim.fn.strftime '%Y%m%d',
    string.format('%04x', math.random(0, 0xffff)),
    string.format('%04x', math.random(0, 0xffff)),
    string.format('%04x', math.random(0, 0xffff)),
    string.format('%012x', math.random(0, 0xffffffffffff)),
  }, '-')
  insert_at_cursor(uuid)
end, { desc = 'UUID' })

vim.keymap.set('n', '<leader>iw', function()
  insert_at_cursor('[[' .. vim.fn.expand '%:t:r' .. ']]')
end, { desc = 'Wiki Link' })

vim.api.nvim_set_hl(0, "WhichKeyIcon", { link = "Special" })
