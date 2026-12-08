---@type fun()
local config = function()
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
