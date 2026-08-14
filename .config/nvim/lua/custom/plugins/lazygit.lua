-- lazygit in a floating terminal window.
--
-- No plugin needed: `jobstart({ term = true })` plus `nvim_open_win` covers it.
-- (`termopen()` is the older spelling of this and is deprecated as of Neovim 0.11.)

local state = { win = nil, buf = nil }

local function close()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    vim.api.nvim_win_close(state.win, true)
  end
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    vim.api.nvim_buf_delete(state.buf, { force = true })
  end
  state.win, state.buf = nil, nil
end

local function open()
  if vim.fn.executable 'lazygit' == 0 then
    vim.notify('lazygit is not on $PATH', vim.log.levels.ERROR)
    return
  end
  -- Already open: don't stack a second instance on top of the first.
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    return
  end

  -- Start at the repo root of the current file, which is not always Neovim's cwd.
  local root = vim.fs.root(0, '.git') or vim.fn.getcwd()

  local height = math.floor(vim.o.lines * 0.9)
  local width = math.floor(vim.o.columns * 0.9)

  state.buf = vim.api.nvim_create_buf(false, true)
  state.win = vim.api.nvim_open_win(state.buf, true, {
    relative = 'editor',
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    width = width,
    height = height,
    style = 'minimal',
    border = 'rounded',
  })

  vim.fn.jobstart({ 'lazygit' }, {
    term = true,
    cwd = root,
    on_exit = function()
      vim.schedule(function()
        close()
        -- lazygit rewrites files behind our back (checkout, rebase, discard hunk),
        -- so reload anything that changed on disk and let gitsigns recompute.
        vim.cmd 'checktime'
        pcall(function() require('gitsigns').refresh() end)
      end)
    end,
  })

  -- keymaps.lua binds <Esc><Esc> to leave terminal mode, but lazygit uses Esc to
  -- back out of a panel. Shadow it in this buffer so both escapes reach lazygit.
  vim.keymap.set('t', '<Esc><Esc>', '<Esc><Esc>', { buffer = state.buf })

  vim.cmd 'startinsert'
end

vim.keymap.set('n', '<leader>gg', open, { desc = 'Open lazy[g]it' })

-- Label the prefix so which-key shows "Git" rather than a bare key.
pcall(function() require('which-key').add { { '<leader>g', group = '[G]it' } } end)
