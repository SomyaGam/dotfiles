local wezterm = require("wezterm")
local config = wezterm.config_builder()

local WSL_HOME = "/home/somya"
local WIN_HOME = "/mnt/c/Users/somya"

config.keys = {
  { key = 'd', mods = 'CTRL|SHIFT', action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' } },
  { key = 'e', mods = 'CTRL|SHIFT', action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  -- Default Ctrl+Shift+W closes the tab; override to close only the active pane.
  { key = 'w', mods = 'CTRL|SHIFT', action = wezterm.action.CloseCurrentPane { confirm = true } },
}
config.default_prog = { "wsl.exe", "--cd", "~", "--", "bash", "-l" }
config.use_fancy_tab_bar = false
config.color_scheme = "rose-pine-moon"
config.font_size = 10.0
config.font = wezterm.font("JetBrainsMono Nerd Font Mono")
config.window_background_opacity = 0.50
config.window_decorations = "RESIZE|INTEGRATED_BUTTONS"
config.win32_system_backdrop = "Acrylic"
config.win32_acrylic_accent_color = "#0d0f14"
config.tab_max_width = 26
config.audible_bell = "Disabled"
config.enable_kitty_graphics = true

config.window_padding = {
  left = 3,
  right = 0,
  top = 5,
  bottom = 0,
}

config.colors = {
  tab_bar = {
    background = "rgba(0,0,0,0)",
    active_tab = {
      bg_color = "#3e8fb0",
      fg_color = "#e0def4",
    },
    inactive_tab = {
      bg_color = "rgba(0,0,0,0)",
      fg_color = "#6e6a86",
    },
    inactive_tab_hover = {
      bg_color = "rgba(0,0,0,0)",
      fg_color = "#e0def4",
    },
    new_tab = {
      bg_color = "rgba(0,0,0,0)",
      fg_color = "#6e6a86",
    },
  },
}

config.initial_cols = 160
config.initial_rows = 50

return config
