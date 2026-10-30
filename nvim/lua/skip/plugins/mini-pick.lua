---@type LazySpec
return {
  -- NOTE: overrides `vim.ui.select` on setup
  'nvim-mini/mini.pick',
  cond = not HEADLESS,
  event = 'VeryLazy',
  dependencies = {
    { 'nvim-mini/mini.extra', opts = {} },
  },
  -- stylua: ignore
  keys = {
    { '<Leader><Leader>', function() require('mini.pick').builtin.resume()                                                     end, desc = 'Pick resume' },

    -- config editing (evolved from https://learnvimscriptthehardway.stevelosh.com/chapters/08.html)
    { '<Leader>ve',       function() require('mini.pick').builtin.files(nil,      { source = { cwd = '~/src/prj/nixfiles' } }) end, desc = 'Pick files @nixfiles' },
    { '<Leader>vg',       function() require('mini.pick').builtin.grep_live(nil,  { source = { cwd = '~/src/prj/nixfiles' } }) end, desc = 'Pick grep_live @nixfiles' },

    { '<Leader>g',        function() require('mini.pick').builtin.grep_live()                                                  end, desc = 'Pick grep_live' },
    { '<Leader>o',        function() require('mini.pick').builtin.files()                                                      end, desc = 'Pick files' },
    { '<Leader>b',        function() require('mini.pick').builtin.buffers()                                                    end, desc = 'Pick buffers' },
    { '<Leader>i',        function() require('mini.extra').pickers.oldfiles()                                                  end, desc = 'Pick oldfiles'},
    { '<Leader>/',        function() require('mini.pick').builtin.buf_lines()                                                  end, desc = 'Pick buf_lines' },

    { '<Leader>m',        function() require('mini.extra').pickers.diagnostic()                                                end, desc = 'Pick diagnostic' },
    { '<Leader>k',        function() require('mini.extra').pickers.lsp({ scope = 'references' })                               end, desc = 'Pick lsp scope="references"' },
    { '<Leader>s',        function() require('mini.extra').pickers.lsp({ scope = 'document_symbol' })                          end, desc = 'Pick lsp scope="document_symbol"' },
    { '<Leader>S',        function() require('mini.extra').pickers.lsp({ scope = 'workspace_symbol' })                         end, desc = 'Pick lsp scope="workspace_symbol"' }, -- workspace_symbol_live seems to hang, at least with vtsls

    { '<Leader>h',        function() require('mini.pick').builtin.help()                                                       end, desc = 'Pick help' },
  },
  opts = {
    delay = {
      busy = 100,
    },
    options = {
      use_cache = true,
    },
    window = {
      prompt_prefix = '  ',
    },
  },
}
