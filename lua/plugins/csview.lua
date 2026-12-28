return {
  "hat0uma/csvview.nvim",
  ft = { "csv", "tsv" },
  cmd = { "CsvViewEnable", "CsvViewDisable", "CsvViewToggle" },
  ---@module "csvview"
  ---@type CsvView.Options
  opts = {
    view = {
      display_mode = "border",
      header_lnum = true,
      sticky_header = {
        enabled = true,
        separator = "─",
      },
    },
    keymaps = {
      textobject_field_inner = { "if", mode = { "o", "x" } },
      textobject_field_outer = { "af", mode = { "o", "x" } },
      jump_next_field_end = { "<Tab>", mode = { "n", "v" } },
      jump_prev_field_end = { "<S-Tab>", mode = { "n", "v" } },
      jump_next_row = { "<Enter>", mode = { "n", "v" } },
      jump_prev_row = { "<S-Enter>", mode = { "n", "v" } },
    },
  },
  config = function(_, opts)
    require("csvview").setup(opts)

    local ns = vim.api.nvim_create_namespace("CsvViewZebra")

    local function set_zebra_hl()
      vim.api.nvim_set_hl(0, "CsvViewZebraStripe", { bg = "#252637" })
    end

    local function apply_zebra(buf)
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
      local line_count = vim.api.nvim_buf_line_count(buf)
      for lnum = 2, line_count, 2 do
        vim.api.nvim_buf_set_extmark(buf, ns, lnum - 1, 0, {
          line_hl_group = "CsvViewZebraStripe",
        })
      end
    end

    set_zebra_hl()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("CsvViewZebraHL", { clear = true }),
      callback = set_zebra_hl,
    })

    local quote_ns = vim.api.nvim_create_namespace("CsvViewHideQuotes")

    local function hide_quotes(buf)
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      vim.api.nvim_buf_clear_namespace(buf, quote_ns, 0, -1)
      local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
      for lnum, line in ipairs(lines) do
        local start_idx = 1
        while true do
          local s, e = line:find('"', start_idx, true)
          if not s then
            break
          end
          vim.api.nvim_buf_set_extmark(buf, quote_ns, lnum - 1, s - 1, {
            end_col = e,
            conceal = "",
          })
          start_idx = e + 1
        end
      end
    end

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("CsvViewAutoEnable", { clear = true }),
      pattern = { "csv", "tsv" },
      callback = function(ev)
        require("csvview").enable(ev.buf)
        apply_zebra(ev.buf)
        hide_quotes(ev.buf)

        -- Keep quotes hidden even when cursor is on the line (reveals only in Insert mode)
        vim.opt_local.conceallevel = 2
        vim.opt_local.concealcursor = "nc"

        vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
          buffer = ev.buf,
          callback = function()
            apply_zebra(ev.buf)
            hide_quotes(ev.buf)
          end,
        })
      end,
    })
  end,
}
