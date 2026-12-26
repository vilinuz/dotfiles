-- Fix AstroNvim v5 diffopt incompatibility with Neovim 0.13+:
-- vim.opt.diffopt:get() changed from a list to a map in Neovim 0.13, so AstroNvim's
-- vim.list_extend produces a mixed table that crashes astrocore.setup().
-- Can be removed once AstroNvim updates _astrocore_options.lua for Neovim 0.13.
---@type LazySpec
return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    if opts.options and opts.options.opt then
      local diffopt = vim.opt.diffopt:get()
      if vim.islist(diffopt) then
        opts.options.opt.diffopt = vim.list_extend(diffopt, { "algorithm:histogram", "linematch:60" })
      else
        opts.options.opt.diffopt = vim.tbl_deep_extend("force", diffopt, {
          algorithm = "histogram",
          linematch = 60,
        })
      end
    end
  end,
}
