---@type fun()
local config = function()
  -- The colorscheme owns transparency: no separate transparent.nvim plugin
  -- is needed to clear the `Normal` background or float backgrounds.
  require("bluloco").setup({
    transparent = true,
    float_window = "transparent",
  })

  vim.cmd("colorscheme bluloco")
end

---@type LazyPluginSpec
return {
  'uloco/bluloco.nvim',
  lazy = false,
  priority = 1000,
  dependencies = { 'rktjmp/lush.nvim' },
  config = config,
}
