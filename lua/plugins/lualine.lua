return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      -- Macro recording indicator (noice hides the built-in "recording @x" message)
      local macro_recording = {
        function()
          return "󰑋 REC @" .. vim.fn.reg_recording()
        end,
        cond = function()
          return vim.fn.reg_recording() ~= ""
        end,
        color = function()
          local hl = vim.api.nvim_get_hl(0, { name = "DiagnosticError", link = false })
          return { fg = hl.fg and string.format("#%06x", hl.fg), gui = "bold" }
        end,
      }

      -- Redraw right away when recording starts/stops (reg_recording() is
      -- still set during RecordingLeave, so wait until it is cleared)
      vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
        group = vim.api.nvim_create_augroup("lualine_macro_recording", { clear = true }),
        callback = function()
          vim.schedule(function()
            require("lualine").refresh({ place = { "statusline" } })
          end)
        end,
      })

      require("lualine").setup({
        options = {
          theme = "auto",
          globalstatus = true,
        },

        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = {
            {
              "filename",
              path = 1,
            },
          },
          lualine_x = { macro_recording, "encoding", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },

        tabline = {
          lualine_a = {
            {
              "buffers",
              mode = 0, -- Buffer number + File name
              icons_enabled = true,
              show_filename_only = true,
              hide_filename_extension = false,
              show_modified_status = true,

              buffers_color = {
                active = "lualine_a_normal",
                inactive = "lualine_b_inactive",
              },

              symbols = {
                modified = " ●",
                alternate_file = "",
                directory = "",
              },
            },
          },
          lualine_z = { "tabs" },
        },
      })
    end,
  },
}
