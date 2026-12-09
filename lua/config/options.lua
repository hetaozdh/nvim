-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.wrap = false

opt.swapfile = false

opt.ignorecase = true
opt.smartcase = true

vim.o.background = "dark"

vim.opt.clipboard = "unnamedplus"
vim.g.clipboard = "osc52"

if vim.g.neovide then
  vim.o.guifont = "Maple Mono NF CN:h18"
  vim.g.opacity = 0.95
  vim.g.neovide_normal_opacity = 0.95
  vim.g.neovide_window_blurred = true
  vim.g.neovide_scroll_animation_length = 0.3
  vim.g.neovide_theme = "dark"
  vim.g.neovide_refresh_rate = 60
  vim.g.neovide_refresh_rate_idle = 5
  vim.g.neovide_cursor_animation_length = 0.08
  vim.g.neovide_cursor_trail_size = 0.2
  vim.g.neovide_confirm_quit = true
  vim.g.neovide_input_ime = true
  vim.g.neovide_input_macos_option_key_is_meta = "only_left"
  local function set_ime(args)
    if args.event:match("Enter$") then
      vim.g.neovide_input_ime = true
    else
      vim.g.neovide_input_ime = false
    end
  end

  local ime_input = vim.api.nvim_create_augroup("ime_input", { clear = true })

  vim.api.nvim_create_autocmd({ "InsertEnter", "InsertLeave" }, {
    group = ime_input,
    pattern = "*",
    callback = set_ime,
  })

  vim.api.nvim_create_autocmd({ "CmdlineEnter", "CmdlineLeave" }, {
    group = ime_input,
    pattern = "[/\\?]",
    callback = set_ime,
  })
end
