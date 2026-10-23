return {
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")

      -- Example configuration for a Java Debug Adapter (modify as needed)
      dap.adapters.java = {
        type = "server",
        host = "127.0.0.1",
        port = 5005, -- Default JDWP port
      }
      dap.configurations.java = {
        {
          type = "java",
          request = "attach",
          name = "Attach to JVM",
          hostName = "127.0.0.1",
          port = 5005,
        },
      }
    end,
  },
  {
    "rcarriga/nvim-dap-ui", -- Optional: UI for nvim-dap
    dependencies = "mfussenegger/nvim-dap",
    config = function()
      require("dapui").setup()
    end,
  },
  {
    "theHamsta/nvim-dap-virtual-text", -- Optional: Virtual text for debugging
    dependencies = "mfussenegger/nvim-dap",
    config = function()
      require("nvim-dap-virtual-text").setup()
    end,
  },
}
