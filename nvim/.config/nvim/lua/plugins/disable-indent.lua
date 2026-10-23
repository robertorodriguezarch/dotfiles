return {
  -- Disable mini.indentscope
  { "nvim-mini/mini.indentscope", enabled = false },

  -- Disable indent-blankline just in case
  { "lukas-reineke/indent-blankline.nvim", enabled = false },

  -- Optional: Disable Treesitter-based indentation logic
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.indent = { enable = false }
    end,
  },
}
