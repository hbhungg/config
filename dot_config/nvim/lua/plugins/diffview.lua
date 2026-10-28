return {
  'sindrets/diffview.nvim',
  cmd = { 'DiffviewOpen', 'DiffviewFileHistory' },
  keys = {
    { '<leader>gd', '<cmd>DiffviewOpen origin/main...HEAD --imply-local<cr>', desc = 'Diff branch vs main (PR view)' },
    { '<leader>gh', '<cmd>DiffviewFileHistory %<cr>', desc = 'File history' },
    { '<leader>gq', '<cmd>DiffviewClose<cr>', desc = 'Close diffview' },
  },
  init = function()
    -- Draw deleted-line filler as soft hatching instead of solid red dashes
    vim.opt.fillchars:append { diff = '╱' }
  end,
  opts = {
    enhanced_diff_hl = true,
    use_icons = vim.g.have_nerd_font,
    file_panel = {
      win_config = { position = 'right' },
    },
    keymaps = {
      view = {
        {
          'n',
          '<leader>gz',
          function()
            -- Toggle between fully expanded (zR) and only changes (zM) on both sides
            local level = vim.wo.foldlevel > 0 and 0 or 99
            for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
              if vim.wo[win].diff then
                vim.wo[win].foldlevel = level
              end
            end
          end,
          { desc = 'Toggle unchanged-code folds' },
        },
      },
    },
    hooks = {
      diff_buf_read = function(bufnr)
        -- tree-sitter-manager only starts highlighting on the current buffer,
        -- so the old-revision side would otherwise stay unhighlighted
        pcall(vim.treesitter.start, bufnr)
        vim.opt_local.relativenumber = false
        vim.opt_local.wrap = false
      end,
      -- Hide the tab line while diffview is open; the status lines already show the file
      view_enter = function()
        vim.g.diffview_prev_showtabline = vim.o.showtabline
        vim.o.showtabline = 0
      end,
      view_leave = function()
        vim.o.showtabline = vim.g.diffview_prev_showtabline or 1
      end,
      diff_buf_win_enter = function(_, winid)
        -- Open files fully expanded; zM still folds back to just the changes
        vim.wo[winid].foldlevel = 99
      end,
    },
  },
}
