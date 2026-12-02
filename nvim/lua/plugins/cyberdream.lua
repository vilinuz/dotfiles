-- Cyberdream: transparent, high-contrast neon theme with a few refinements

---@type LazySpec
return {
  "scottmckendry/cyberdream.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    variant = "default",
    transparent = true,
    saturation = 0.9, -- take the edge off the neon without losing the character
    italic_comments = true,
    hide_fillchars = true, -- no `~` and clean window separators
    borderless_pickers = false, -- borderless pickers paint a solid bg, which breaks transparency
    terminal_colors = true,
    cache = false, -- keep overrides live; enable + run :CyberdreamBuildCache once settled

    -- NOTE: `overrides` nullifies `highlights`, so all tweaks live here
    overrides = function(c)
      local none = "NONE"
      return {
        Comment = { fg = c.grey, italic = true },

        -- gutter
        LineNr = { fg = c.bg_highlight },
        CursorLineNr = { fg = c.cyan, bold = true },
        CursorLine = { bg = c.bg_alt },
        SignColumn = { bg = none },
        FoldColumn = { fg = c.bg_highlight, bg = none },
        WinSeparator = { fg = c.bg_highlight, bg = none },

        -- floating windows: transparent body, neon outline
        NormalFloat = { bg = none },
        FloatBorder = { fg = c.blue, bg = none },
        FloatTitle = { fg = c.bg, bg = c.cyan, bold = true },
        FloatFooter = { fg = c.grey, bg = none },

        -- completion menu
        Pmenu = { bg = none },
        PmenuSel = { fg = c.bg, bg = c.cyan, bold = true },
        PmenuSbar = { bg = none },
        PmenuThumb = { bg = c.bg_highlight },
        BlinkCmpMenuBorder = { fg = c.blue, bg = none },
        BlinkCmpDocBorder = { fg = c.purple, bg = none },
        BlinkCmpSignatureHelpBorder = { fg = c.purple, bg = none },

        -- selection & search
        Visual = { bg = c.bg_highlight, bold = true },
        Search = { fg = c.bg, bg = c.yellow },
        IncSearch = { fg = c.bg, bg = c.orange, bold = true },
        CurSearch = { fg = c.bg, bg = c.orange, bold = true },
        MatchParen = { fg = c.magenta, bold = true, underline = true },

        -- bars stay see-through, heirline draws the pills
        StatusLine = { fg = c.fg, bg = none },
        StatusLineNC = { fg = c.grey, bg = none },
        TabLine = { fg = c.grey, bg = none },
        TabLineFill = { bg = none },
        TabLineSel = { fg = c.fg, bg = none, bold = true },
        WinBar = { fg = c.grey, bg = none },
        WinBarNC = { fg = c.bg_highlight, bg = none },

        -- diagnostics: soft virtual text, curly underlines
        DiagnosticVirtualTextError = { fg = c.red, bg = none, italic = true },
        DiagnosticVirtualTextWarn = { fg = c.orange, bg = none, italic = true },
        DiagnosticVirtualTextInfo = { fg = c.blue, bg = none, italic = true },
        DiagnosticVirtualTextHint = { fg = c.cyan, bg = none, italic = true },
        DiagnosticUnderlineError = { sp = c.red, undercurl = true },
        DiagnosticUnderlineWarn = { sp = c.orange, undercurl = true },
        DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
        DiagnosticUnderlineHint = { sp = c.cyan, undercurl = true },

        -- snacks
        SnacksIndent = { fg = c.bg_alt },
        SnacksIndentScope = { fg = c.purple },
        SnacksPickerBorder = { fg = c.blue, bg = none },
        SnacksPickerTitle = { fg = c.bg, bg = c.cyan, bold = true },
        SnacksPickerPreviewTitle = { fg = c.bg, bg = c.magenta, bold = true },
        SnacksDashboardHeader = { fg = c.cyan },
        SnacksDashboardIcon = { fg = c.magenta },
        SnacksDashboardKey = { fg = c.yellow, bold = true },
        SnacksDashboardDesc = { fg = c.fg },
        SnacksDashboardFooter = { fg = c.grey, italic = true },

        -- noice cmdline
        NoiceCmdlinePopupBorder = { fg = c.cyan, bg = none },
        NoiceCmdlinePopupTitle = { fg = c.bg, bg = c.cyan, bold = true },
        NoiceCmdlineIcon = { fg = c.cyan },

        -- which-key / neo-tree
        WhichKeyBorder = { fg = c.blue, bg = none },
        WhichKeyNormal = { bg = none },
        NeoTreeNormal = { bg = none },
        NeoTreeNormalNC = { bg = none },
        NeoTreeWinSeparator = { fg = c.bg_highlight, bg = none },
      }
    end,
  },
  config = function(_, opts)
    require("cyberdream").setup(opts)
    vim.cmd.colorscheme "cyberdream"
  end,
}
