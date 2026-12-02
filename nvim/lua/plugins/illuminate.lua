-- Replace vim-illuminate with snacks.words (LSP-based, no nvim-treesitter dependency,
-- which is incompatible with Neovim 0.12 on the archived master branch).
---@type LazySpec
return {
  { "RRethy/vim-illuminate", enabled = false },
  {
    "folke/snacks.nvim",
    opts = { words = { enabled = true, debounce = 200 } },
  },
  {
    "AstroNvim/astrocore",
    ---@type AstroCoreOpts
    opts = {
      mappings = {
        n = {
          ["]r"] = { function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference" },
          ["[r"] = { function() Snacks.words.jump(-vim.v.count1) end, desc = "Previous reference" },
          ["<Leader>ur"] = {
            function()
              if Snacks.words.is_enabled() then Snacks.words.disable() else Snacks.words.enable() end
            end,
            desc = "Toggle reference highlighting",
          },
        },
      },
    },
  },
}
