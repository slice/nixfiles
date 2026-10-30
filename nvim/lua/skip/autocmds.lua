-- vim: set fdm=marker:
local utils = require('skip.utils')
local autocmds = require('skip.utils').autocmds

local function hi(cmd)
  return 'highlight! ' .. cmd
end
local function link(cmd)
  return 'highlight! link ' .. cmd
end

vim.filetype.add({
  pattern = {
    -- https://github.com/lttb/gh-actions-language-server
    ['.*/%.github[%w/]+workflows[%w/]+.*%.ya?ml'] = 'yaml.github',
  },
  extension = {
    podspec = 'ruby',
  },
})

-- TODO: move all of these colorscheme tweaks into their own files

local moonfly_spelling = {
  hi 'SpellBad gui=undercurl guifg=#cb8185 guisp=#cb8185',
  hi 'SpellRare gui=undercurl guifg=#a69a53 guisp=#a69a53',
  hi 'SpellCap gui=undercurl guifg=#739bd2 guisp=#739bd2',
  link 'SpellLocal SpellCap',
}

local mini_tweaks = {
  hi 'Comment gui=italic',
  hi 'DiagnosticHint guifg=#70a1cd guibg=#254258',
  hi 'DiagnosticWarn guifg=#cdbe70 guibg=#3d3928',
  hi 'DiagnosticError guifg=#cd7073 guibg=#3d2828',
  hi 'DiagnosticUnderlineError gui=undercurl guisp=#cd7073',
  hi 'DiagnosticSignError guifg=#cd7073 guibg=#324747',
}

local tweaks = {
  ['*'] = {
    link 'TelescopeNormal NormalFloat',
    link 'PopTermLabel TabLineSel',
    -- when Metals emits semantic token highlighting information it emits a
    -- token covering every string, and since semantic tokens have a higher
    -- base prio (125, see `vim.hl.priorities`) it clobbers the injected SQL
    -- tree-sitter highlighting for sql"""...""" literals. clear the foreground
    -- so we get SQL highlighting where there's no semantic token highlighting
    hi '@lsp.type.string.scala guifg=NONE',
    hi 'clear SpellCap',

    hi 'swiftVarName guifg=NONE guibg=NONE',
    link 'swiftVarDefinition Keyword',
    link 'swiftTypeDefinition Keyword',
    link 'swiftFuncDefinition Keyword',
    run = function()
      vim.api.nvim_set_hl(0, '@lsp.type.keyword.swift', {})
      vim.api.nvim_set_hl(0, '@property.yaml', { fg = 'fg', nocombine = true })
    end,
  },

  apparition = { -- luna is cool

    -- make tree-sitter capture groups less weird {{{
    link '@type.builtin Type',
    link '@keyword.import PreProc',
    -- }}}
    -- make tree-sitter capture groups match sorcerer more faithfully {{{

    -- https://github.com/slice/vim-apparition/blob/bc7a7b31c155c32d62cfe58efe336854a8a4d1c2/colors/apparition.vim#L118
    link '@tag Statement',
    link '@tag.attribute Type',
    -- }}}
    -- fixes geared towards typescript {{{
    link '@tag.tsx Function',
    link '@tag.delimiter.tsx Normal',
    link '@tag.attribute.tsx Identifier',

    -- affects `null` and `undefined`, both in type position and value
    -- position. ideally it would be `Type` in a type position and `Keyword` in
    -- a value position, but the t-s grammar doesn't seem to differentiate.
    --
    -- NOTE: technically, in JS, `null` is a keyword, while `undefined` is a
    -- global property. lol
    link '@constant.builtin.typescript Keyword',
    link '@constant.builtin.tsx Keyword',

    -- fix the question mark in optional property types (`prop?: Value`)
    link '@punctuation.special.typescript Operator',
    link '@punctuation.special.tsx Operator',
    -- }}}
    -- "actual customizations" {{{
    -- hi 'NonText guifg=#555555',
    -- hi 'Operator guifg=fg',
    link 'Directory PreProc',
    -- }}}

    hi 'NormalNC guibg=#383838',
    -- matches the default of `NvimDarkGrey1`, just making it more explicit here
    hi 'NormalFloat guibg=#07080d guifg=NONE',

    -- lsp stuff {{{
    hi 'LspReferenceText guibg=#2e2e2e',
    hi 'LspReferenceRead guibg=#223e28',
    hi 'LspReferenceWrite guibg=#223e28',

    hi 'LspCodeLens guifg=#5d5d75 gui=italic',
    link 'LspInlayHint Comment',
    -- }}}

    hi 'StatusLine guibg=#8b0e0d gui=bold guifg=#ffc8c3',
    hi 'StatusLineNC guifg=#909d9d gui=NONE',
    hi 'TabLine guifg=#909d9d guibg=#404c4c gui=NONE',
    hi 'TabLineFill guifg=#909d9d guibg=#404c4c gui=NONE',
    hi 'TabLineSel guibg=#8b0e0d gui=bold guifg=#ffc8c3',

    -- hi 'CursorLine guibg=#4e1012',
    hi 'CursorLine guibg=#000000', -- like what `sorcerer.vim` has
    hi 'CursorLineNr gui=underline,bold guifg=Yellow', -- like what `sorcerer.vim` has, but also bolded
    -- hi 'CursorLineNr guibg=#842024 gui=bold guifg=#ffc8c3',

    hi 'LineNr gui=italic',
    hi 'LineNrBelow guifg=#5e6c59 guibg=#000000',
    hi 'LineNrAbove guifg=#79605e guibg=#000000',
    hi 'ColorColumn guibg=#191919',
    hi 'SignColumn guifg=#686858 guibg=#000000',

    -- luna's experimental additions
    hi '@property guifg=NONE',
    link '@lsp.type.macro Macro',

    -- telescope {{{
    link 'TelescopeMatching Search',
    hi 'TelescopeSelection guibg=#481e48',
    hi 'TelescopeSelectionCaret guibg=#481e48 guifg=#8f6f8f gui=bold',
    hi 'TelescopePromptNormal guifg=#fff127 gui=bold',
    hi 'TelescopePromptPrefix guifg=#fff127 gui=bold,italic',
    hi 'TelescopePromptCounter guibg=#4e1012 guifg=#842024, gui=italic',
    -- }}}
    -- diagnostics {{{
    hi 'DiagnosticSign guifg=#ee9a00 gui=italic',
    hi 'DiagnosticSignWarn guifg=#ee9a00 guibg=#000000',
    hi 'DiagnosticUnderlineError guifg=#ee9a00 guisp=#ee9a00 gui=undercurl',

    hi 'DiagnosticInfo guifg=#90b0d1 gui=italic',
    hi 'DiagnosticSignInfo guifg=#90b0d1 gui=italic guibg=#000000',

    hi 'DiagnosticHint guifg=#90b0d1 gui=italic',
    hi 'DiagnosticSignHint guifg=#90b0d1 gui=italic guibg=#000000',

    hi 'DiagnosticError gui=italic guifg=#f44c52',
    hi 'DiagnosticSignError guifg=#f44c52 gui=bold guibg=#000000',
    hi 'DiagnosticUnderlineError guifg=#f44c52 guisp=#f44c52 gui=undercurl',
    -- }}}
    -- mini.indentscope {{{
    link 'MiniIndentscopeSymbol NonText',
    --- }}}
    -- mini.hipatterns {{{
    link 'MiniHipatternsTodo Todo',
    hi 'MiniHipatternsFixme guibg=#3c0006 guifg=#f44c52 gui=bold,italic',
    hi 'MiniHipatternsNote guifg=#be843d gui=bold,italic',
    -- }}}
    -- mini.files {{{
    link 'SkipMiniFilesNormalNC Comment',
    -- }}}
    -- mini.diff {{{
    -- make diff signs match color of signcolumn
    link 'MiniDiffSignAdd NONE',
    link 'MiniDiffSignChange NONE',
    link 'MiniDiffSignDelete NONE',
    hi 'MiniDiffSignAdd guifg=#3cb371 guibg=#000000',
    hi 'MiniDiffSignChange guifg=#4f94cd guibg=#000000',
    hi 'MiniDiffSignDelete guifg=#aa4450 guibg=#000000',
    -- }}}
    -- mini.pick {{{
    link 'MiniPickMatchCurrent TelescopeSelection',
    -- fuse `TelescopePromptNormal` and `CursorLine`
    hi 'MiniPickPrompt guifg=#fff127 guibg=#4e1012 gui=bold',
    link 'MiniPickMatchRanges Search',
    link 'MiniPickPromptPrefix TelescopePromptPrefix',
    -- }}}
  },
  -- (all other themes) {{{
  bubblegum2 = {
    link 'MatchParen LineNr',
    link 'TelescopeMatching IncSearch',
    link 'TelescopeSelection Pmenu',
    hi 'IndentBlanklineChar guifg=#3d3d3d',
    hi 'Delimiter guifg=#b2b2b2',
    hi 'ColorColumn guibg=#2b2b2b',
    link 'Sneak DiffChange',
    link 'DiagnosticError Special',
    link 'DiagnosticWarn Number',
    link 'DiagnosticHint Keyword',
    hi 'Comment gui=italic',
    link 'LspCodeLens StatusLineNC',
    link 'TelescopeSelection Search',
  },
  zenburn = {
    hi 'TelescopeMatching gui=bold guifg=#ffffe0 guibg=#284f28',
    link 'TelescopeSelectionCaret TelescopeMatching',
    link 'DiagnosticWarn Repeat',
    link 'DiagnosticError Error',
    link 'DiagnosticInfo Number',
    link 'diffRemoved DiffText',
    link 'diffAdded DiffAdd',
    link 'CmpGhostText NonText',
    hi 'Error guifg=#e37170 guibg=#3d3535',
    hi 'DiagnosticUnderlineError gui=undercurl',
    hi 'DiagnosticUnderlineWarn gui=undercurl',
    hi 'CursorLine guibg=#4a2724',
    hi 'StatusLine gui=bold',
    hi 'CursorLineNr gui=bold',
    hi 'clear @variable',
    hi 'clear Label', -- underline color is wrong in telescope??
  },
  melange = {
    hi 'LineNr guifg=#70645b',
    link 'LspCodeLens Folded',
  },
  seoul256 = {
    link 'LspCodeLens SpecialKey',
    link 'DiagnosticError Error',
    link 'DiagnosticWarn Question',
    link 'DiagnosticHint Float',
    link 'DiagnosticInfo Conditional',
    hi 'CursorLine guibg=#4a2724',
    hi 'CmpItemKindDefault guifg=#a97070',
    hi 'TelescopeSelection gui=bold guibg=#007173',
    hi 'DiffText guibg=#006978',
    hi 'DiffAdd guibg=#366c2d',
    hi 'DiffChange guibg=#1a525a',
    hi 'LspInlayHint guifg=#808080',
    link 'CmpGhostText LspInlayHint',
    hi 'Comment gui=italic',
    hi 'WinSeparator guifg=#656565 guibg=#333233',
    hi 'SpellBad guifg=#d9d9d9 guibg=#4f3333 gui=underline',
    link 'TelescopeBorder WinSeparator',
    -- needed for tint.nvim
    link 'NormalNC Normal',
    -- seoul256 relies on these being implicitly set (which is true in vanilla
    -- vim, but not in nvim)
    hi 'StatusLine gui=reverse,bold',
    hi 'StatusLineNC gui=reverse',
    hi 'TabLineFill guibg=#333233',
  },
  everforest = {
    hi 'TelescopeSelection guibg=#506168',
    hi 'SpellBad gui=underline guibg=#402b2b',
    'let g:terminal_color_0 = "#67767e"',
    'let g:terminal_color_8 = "#67767e"',
  },
  minicyan = vim
    .iter({
      mini_tweaks,
      -- moonfly_spelling,
      {
        hi 'LspInlayHint guifg=#467374',
        hi 'LspCodeLens guibg=#3c6364',
        -- Most tokens onscreen are going to be `@variable`s, and we don't want to
        -- highlight all of them. It's visually noisy.
        link '@variable.python Normal',

        hi 'CursorLine guibg=#341d1b',
        hi 'CursorLineNr guibg=#c42124 guifg=#3d0305',

        hi 'StatusLine gui=reverse,bold',
        hi 'SpellBad guifg=NONE gui=undercurl',
      },
    })
    :flatten()
    :totable(),
  minischeme = vim.iter({ mini_tweaks, moonfly_spelling }):flatten():totable(),
  moonfly = moonfly_spelling,
  ['tokyonight'] = {
    hi 'StatusLine gui=reverse,bold',
    hi 'TermCursor guibg=#c22125 guifg=#000000 gui=NONE',
    hi 'TermCursorNC gui=reverse',
    link 'DiagnosticUnnecessary Comment',
  },
  neobones = {
    hi 'TabLineSel gui=reverse,bold',
    hi 'TabLine guifg=#c6d5cf guibg=#20303a',
    hi 'StatusLine gui=reverse,bold',
    hi 'SpellBad guifg=NONE gui=undercurl',
  },
  default = { -- <3
    link 'NormalNC Normal',
    hi 'StatusLine gui=reverse,bold',
    hi 'TabLine guifg=NvimLightGrey3 guibg=NvimDarkGrey1',
    hi 'TabLineSel gui=bold,reverse',

    link 'LspInlayHint Comment',
    hi 'DiagnosticUnderlineError gui=undercurl',
    hi 'DiagnosticUnderlineWarn gui=undercurl',

    -- fugitive:
    hi 'fugitiveStagedModifier guifg=NvimLightGreen',
    hi 'fugitiveUnstagedModifier guifg=NvimLightRed',
    link 'fugitiveUntrackedModifier Comment',
    link 'fugitiveUnstagedHeading Identifier',
    link 'fugitiveStagedHeading Identifier',
    hi 'fugitiveCount gui=bold',
    link 'diffRemoved DiffDelete',
    link 'diffAdded DiffAdd',
  },
  -- }}}
}

do
  local group = vim.api.nvim_create_augroup('SkipColorschemeTweaks', {})

  for colorscheme, mods in pairs(tweaks) do
    local autocmd = {
      group = group,
      pattern = colorscheme,
      desc = 'skip colorscheme tweaks',
    }

    if type(mods) == 'function' then
      autocmd['callback'] = mods
    else
      -- assume that `mods` is a table

      if mods['run'] ~= nil then
        autocmd['callback'] = function()
          mods['run']()
          vim.cmd(table.concat(mods, ' | '))
        end
      else
        -- `mods` is an array-like table of vim commands to run
        autocmd['command'] = table.concat(mods, ' | ')
      end
    end

    vim.api.nvim_create_autocmd('ColorScheme', autocmd)
  end
end

autocmds('SkipHacks', {
  -- <C-x> opens splits in telescope, so we need this to be unmapped
  {
    'VimEnter',
    {
      pattern = '*',
      command = 'silent! iunmap <c-x><c-a>',
      desc = 'Unmaps <c-x><c->a for Telescope',
    },
  },
})

autocmds('SkipFiletypes', {
  -- enable spellchecking in git commits
  {
    'FileType',
    {
      pattern = { 'gitcommit', 'jjdescription' },
      command = 'setlocal spell formatexpr= formatoptions=tn | normal ] ',
    },
  },
  {
    'FileType',
    { pattern = 'typescript', command = 'setlocal commentstring=//\\ %s' },
  },
  {
    'FileType',
    {
      pattern = 'dirvish,man,text,git,gitignore',
      command = 'setlocal nospell',
    },
  },
  -- swift interpolations look like "\(...)", and we want text objects and
  -- motions involving parens to not think they're escaped
  {
    'FileType',
    { pattern = 'swift', command = 'setl cpo+=M' },
  },
  {
    'FileType',
    { pattern = 'go', command = 'setl formatexpr= formatprg=' },
  },
  {
    { 'BufRead', 'BufNewFile' },
    {
      pattern = '*.worksheet.sc',
      callback = function()
        vim.lsp.inlay_hint.enable(true)
      end,
    },
  },
  {
    'BufReadPost',
    { pattern = '*.md,*.mdx', command = 'setlocal spell | setf markdown' },
  },
  -- {
  --   { 'BufNewFile', 'BufReadPre' },
  --   { pattern = '*.sc,*.sbt', command = 'setfiletype scala' },
  -- },
})

autocmds('SkipYanking', {
  {
    'TextYankPost',
    { pattern = '*', command = 'silent! lua vim.hl.on_yank()' },
  },
})

local lang_indent_settings = {
  go = { width = 4, with = 'tabs' },
  scss = { width = 2, with = 'spaces' },
  sass = { width = 2, with = 'spaces' },
  cabal = { width = 4, with = 'spaces' },
  fluent = { width = 2, with = 'spaces' },
  swift = { width = 2, with = 'spaces' },
  rust = { width = 4, with = 'spaces' },
}

local indentation_tweaks_group =
  vim.api.nvim_create_augroup('SkipIndentationTweaks', {})
for extension, settings in pairs(lang_indent_settings) do
  local width = settings['width']

  local expandtab = 'expandtab'
  if settings['with'] == 'tabs' then
    expandtab = 'noexpandtab'
  end

  vim.api.nvim_create_autocmd('FileType', {
    group = indentation_tweaks_group,
    pattern = extension,
    command = string.format(
      'setlocal tabstop=%d softtabstop=%d shiftwidth=%d %s',
      width,
      width,
      width,
      expandtab
    ),
  })
end

autocmds('SkipHelp', {
  { 'FileType', { pattern = 'help', command = 'setlocal signcolumn=no' } },
})

-- with a custom statusline that changes color depending on mode, this is
-- needed to get statuslines in other windows (only repro'd with the same
-- buffer) to properly re-render after triggering completion with blink.cmp
-- autocmds('SkipStatusLine', {
--   { 'InsertLeave', {
--     callback = function()
--       -- https://www.reddit.com/r/neovim/comments/sxmn3k/updating_status_line_with_lspdiagnosticschanged/hxtb4gm/
--       vim.cmd [[windo let &stl=&stl]]
--     end
--   } }
-- })

-- for stopping LSPs - we can't do it inside of tree-sitter highlight.disable
-- because that's after LSPs ._.
-- autocmds('SkipHugeFiles', {
--   {
--     'BufReadPre',
--     {
--       pattern = '*',
--       callback = function(args)
--         local bufnr = args.buf
--         local file = args.file
--         if not bufnr or not file then
--           return
--         end
--
--         local huge = require('skip.huge')
--
--         local size = vim.fn.getfsize(file)
--         if size > huge.limits.max_file_size_bytes then
--           huge.bounce(bufnr, ('too many bytes (%d)'):format(size))
--         end
--       end,
--     },
--   },
-- })

autocmds('SkipTerminal', {
  {
    'TermOpen',
    {
      pattern = '*',
      callback = function()
        -- TODO: use win id
        -- vim.wo.number = false
        -- vim.wo.relativenumber = false
        -- vim.wo.spell = false
        -- vim.wo.signcolumn = "auto"
        -- vim.b.miniindentscope_disable = true
      end,
    },
  },
})

autocmds('SkipLocalCursorline', {
  {
    { 'VimEnter', 'BufWinEnter', 'WinEnter' },
    {
      pattern = '*',
      callback = function()
        vim.wo.cursorline = true
      end,
    },
  },
  {
    'WinLeave',
    {
      pattern = '*',
      callback = function()
        vim.wo.cursorline = false
      end,
    },
  },
})

autocmds('SkipParentDirectoryCreation', {
  {
    { 'BufWritePre', 'FileWritePre' },
    {
      pattern = '*',
      callback = function()
        if vim.api.nvim_buf_get_name(0):find '://' then
          return
        end
        vim.fn.mkdir(vim.fn.expand '<afile>:p:h', 'p')
      end,
      desc = 'Automatically create parent directories when saving',
    },
  },
})

autocmds('SkipAutohop', {
  {
    'TabNewEntered',
    {
      callback = function()
        local path_in_new_tab = vim.api.nvim_buf_get_name(0)
        local repo = vim.fs.root(path_in_new_tab, { '.git', '.jj', 'go.mod' })
        if repo then
          vim.notify(
            ('autohop: %s'):format(utils.shorten(repo)),
            vim.log.levels.INFO
          )
          vim.cmd.tcd(repo)
        end
      end,
    },
  },
})
