return {
  {
    "LazyVim/LazyVim",
    opts = function(_, opts)
      local palette = vim.api.nvim_get_runtime_file("colors/lunara.lua", false)
      opts.colorscheme = #palette > 0 and "lunara" or "tokyonight"
    end,
  },
}
