return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- Find the filename component and set path to 2 (Absolute path)
      for _, section in pairs(opts.sections) do
        for _, component in ipairs(section) do
          if type(component) == "table" and component[1] == "filename" then
            component.path = 2
          end
        end
      end
    end,
  },
}
