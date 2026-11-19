return {
  {
    "pittcat/codex.nvim",
    cmd = { "CodexOpen", "CodexToggle", "CodexSendPath", "CodexSendSelection" },
    opts = {
      terminal = { direction = "vertical", position = "right", size = 0.40 },
    },
    keys = {
      { "<leader>aa", "<cmd>CodexToggle<cr>", desc = "Codex: Toggle" },
      { "<leader>a@", "<cmd>CodexOpen<cr>", desc = "Codex: Open" },
      { "<leader>af", "<cmd>CodexSendPath<cr>", desc = "Codex: Send file" },
      { "<leader>as", ":'<,'>CodexSendSelection<cr>", mode = "v", desc = "Codex: Send selection" },
    },
    init = function()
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
