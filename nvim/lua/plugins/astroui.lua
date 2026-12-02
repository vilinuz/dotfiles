-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`

-- cyberdream palette, used for the statusline pills
local p = {
  bg = "#16181a",
  bg_alt = "#1e2124",
  bg_highlight = "#3c4048",
  grey = "#7b8496",
  cyan = "#5ef1ff",
  magenta = "#ff5ef1",
  purple = "#bd5eff",
}

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    colorscheme = "cyberdream",
    highlights = {
      init = {},
    },
    status = {
      -- rounded pills instead of hard blocks
      separators = {
        left = { "\u{e0b6}", "\u{e0b4} " },
        right = { " \u{e0b6}", "\u{e0b4}" },
        center = { "  ", "  " },
        tab = { "\u{e0b6}", "\u{e0b4}" },
        breadcrumbs = " \u{f0142} ",
        path = " \u{f0142} ",
      },
      attributes = {
        mode = { bold = true },
        buffer_active = { bold = true, italic = false },
      },
      -- keep every bar transparent, only the mode/nav pills get a fill
      colors = function(hl)
        for _, key in ipairs {
          "bg",
          "section_bg",
          "tabline_bg",
          "buffer_bg",
          "buffer_active_bg",
          "buffer_visible_bg",
          "buffer_overflow_bg",
          "tab_bg",
          "tab_close_bg",
          "winbar_bg",
          "winbarnc_bg",
        } do
          hl[key] = "NONE"
        end
        hl.mode_fg = p.bg
        hl.nav_bg = p.bg_highlight
        hl.git_branch_fg = p.magenta
        hl.buffer_active_fg = p.cyan
        hl.buffer_fg = p.grey
        hl.tab_active_bg = p.purple
        hl.tab_active_fg = p.bg
        return hl
      end,
    },
    icons = {
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
