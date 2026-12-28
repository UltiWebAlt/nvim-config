return {
  "saghen/blink.cmp",
  opts = {
    keymap = {
      ["<C-space>"] = { "accept", "show", "show_documentation", "hide_documentation", "fallback" },
    },
    cmdline = {
      keymap = {
        ["<C-space>"] = { "accept", "show", "fallback" },
      },
    },
    completion = {
      menu = { direction_priority = { "n", "s" } },
      ghost_text = { enabled = false },
    },
  },
}
