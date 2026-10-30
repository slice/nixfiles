---@type LazySpec
return {
  'nvim-mini/mini.icons',
  cond = not HEADLESS,
  -- i like `nvim-web-devicons` colors more personally, but maybe reconsider?
  enabled = false,
  opts = {},
}
