-- Visual polish: dashboard, indent guides, smooth scrolling, cmdline and completion

---@type LazySpec
return {
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        preset = {
          header = table.concat({
            "███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
            "████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
            "██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
            "██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
            "██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
            "╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
          }, "\n"),
        },
        sections = {
          { section = "header", padding = 3 },
          { section = "keys", gap = 1, padding = 2 },
          { section = "startup" },
        },
      },
      indent = {
        animate = { style = "out", duration = { step = 15, total = 250 } },
      },
      scroll = { enabled = true, animate = { duration = { step = 10, total = 150 } } },
      notifier = { style = "fancy", top_down = false },
      styles = {
        notification = { border = "rounded", wo = { winblend = 0 } },
        input = { border = "rounded" },
      },
    },
  },

  {
    "folke/noice.nvim",
    opts = {
      cmdline = { view = "cmdline_popup" },
      presets = { lsp_doc_border = true },
      routes = {
        -- hide noisy "written" / undo messages
        { filter = { event = "msg_show", find = "%d+L, %d+B" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = "; after #%d+" }, opts = { skip = true } },
        { filter = { event = "msg_show", find = "; before #%d+" }, opts = { skip = true } },
      },
    },
  },

  {
    "Saghen/blink.cmp",
    opts = {
      completion = {
        menu = { draw = { treesitter = { "lsp" } } },
        ghost_text = { enabled = true },
      },
    },
  },
}
