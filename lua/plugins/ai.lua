return {
  {
    "pittcat/codex.nvim",
    cmd = { "CodexOpen", "CodexToggle", "CodexSendPath", "CodexSendSelection" },
    opts = {
      extra_args = {
        "-c",
        "tui.notifications=true",
        "-c",
        'tui.notification_condition="always"',
        "-c",
        'tui.notification_method="osc9"',
      },
      terminal = { direction = "vertical", position = "right", size = 0.5 },
    },
    keys = {
      { "<leader>aa", "<cmd>CodexToggle<cr>", desc = "Codex: Toggle" },
      { "<leader>af", "<cmd>CodexSendPath<cr>", desc = "Codex: Send file" },
      { "<leader>as", ":'<,'>CodexSendSelection<cr>", mode = "v", desc = "Codex: Send selection" },
    },
    init = function()
      vim.api.nvim_create_autocmd("TermRequest", {
        group = vim.api.nvim_create_augroup("CodexNotificationSound", { clear = true }),
        desc = "Play a sound for Codex terminal notifications",
        callback = function(event)
          if not vim.startswith(event.data.sequence, "\027]9;") then
            return
          end
          local terminal = package.loaded["codex.terminal"]
          if terminal and terminal.get_active_terminal_bufnr() == event.buf then
            vim.system({ "paplay", "/usr/share/sounds/freedesktop/stereo/dialog-information.oga" })
            vim.system({ "paplay", "/usr/share/sounds/freedesktop/stereo/dialog-information.oga" })
          end
        end,
      })

      vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")

      -- Added Ctrl+h/j/k/l navigation for terminal mode
      for _, k in ipairs({ "h", "j", "k", "l" }) do
        vim.keymap.set("t", "<C-" .. k .. ">", "<C-\\><C-n><C-w>" .. k, { desc = "Navigate Window" })
      end

      vim.api.nvim_create_autocmd("WinEnter", {
        callback = function()
          if vim.bo.buftype == "terminal" then
            vim.cmd("startinsert")
          end
        end,
      })
    end,
  },
}
