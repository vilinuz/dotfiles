local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- font (kitty: Fira Code SemiBold 10)
config.font = wezterm.font_with_fallback({
  { family = "FiraCode Nerd Font", weight = "DemiBold" },
  "JetBrains Mono",
})
config.font_size = 11.0

-- window (kitty: opacity 0.8, blur 12, padding 4)
config.window_background_opacity = 0.8
config.kde_window_background_blur = true
config.window_padding = { left = 4, right = 4, top = 4, bottom = 4 }
config.window_close_confirmation = "NeverPrompt"
config.enable_wayland = true
config.audible_bell = "Disabled"
config.scrollback_lines = 2000

-- colors
local purple = "#f049ff"
local purple2 = "#e449ff"
local yellow = "#f5ff3c"
config.colors = {
  foreground = "#7ee805",
  background = "#0c0222",
  cursor_bg = yellow,
  cursor_border = purple,
  cursor_fg = "#9b07c2",
  selection_fg = "#f5c432",
  selection_bg = purple,

  ansi = {
    "#2A2352",
    "#FF5C8A",
    "#5CF2B5",
    "#FFD84D",
    "#5C9DFF",
    "#C792FF",
    "#5CE1FF",
    "#D4D0F5",
  },
  brights = {
    "#5C5499",
    "#FF85A8",
    "#8CFFD0",
    "#FFE985",
    "#8CC0FF",
    "#E0B8FF",
    "#8CF0FF",
    "#FFFFFF",
  },

  tab_bar = {
    background = "#0c0222",
    active_tab = { bg_color = "#62f4b3", fg_color = "#a302d7", intensity = "Bold" },
    inactive_tab = { bg_color = "#a302d7", fg_color = "#f5ff3c" },
    inactive_tab_hover = { bg_color = "#f049ff", fg_color = "#f5ff3c" },
    new_tab = { bg_color = "#0c0222", fg_color = "#c4fb56" },
    new_tab_hover = { bg_color = "#e7df14", fg_color = "#f81ff8" },
  },
}

-- tab bar: powerline with round ends (kitty: tab_bar_style powerline, round)
config.use_fancy_tab_bar = true
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = true
config.tab_max_width = 16

local LEFT = wezterm.nerdfonts.ple_left_half_circle_thick
local RIGHT = wezterm.nerdfonts.ple_right_half_circle_thick

wezterm.on("format-tab-title", function(tab, _, _, _, hover)
  local c = config.colors.tab_bar
  local s = tab.is_active and c.active_tab or (hover and c.inactive_tab_hover or c.inactive_tab)
  return {
    { Background = { Color = c.background } },
    { Foreground = { Color = s.bg_color } },
    { Text = LEFT },
    { Background = { Color = s.bg_color } },
    { Foreground = { Color = s.fg_color } },
    { Attribute = { Intensity = tab.is_active and "Bold" or "Normal" } },
    { Text = " " .. (tab.tab_index + 1) .. ": " .. tab.active_pane.title .. " " },
    { Background = { Color = c.background } },
    { Foreground = { Color = s.bg_color } },
    { Text = RIGHT },
  }
end)

return config
