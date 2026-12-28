-- lazy.nvim spec
return {
  "nifey/sarif.nvim",
  cmd = { "SarifLoad", "SarifView" },
  keys = {
    { "<leader>fs", "<cmd>SarifView<CR>", desc = "View SARIF results" },
  },
}
