-- little thing to easily toggle terminal window on/off
-- There is always at most 1 terminal (no tabs no thing, if you need more just use tmux atp)

local terminal_marker = "toggle_terminal"
local terminal_buf
local previous_buf

local function toggle_terminal()
  local current = vim.api.nvim_get_current_buf()

  if terminal_buf and current == terminal_buf then
    if previous_buf and vim.api.nvim_buf_is_valid(previous_buf) then
      vim.api.nvim_set_current_buf(previous_buf)
    else
      vim.cmd("enew")
    end
    return
  end

  previous_buf = current

  if not terminal_buf or not vim.api.nvim_buf_is_valid(terminal_buf) then
    vim.cmd("terminal")
    terminal_buf = vim.api.nvim_get_current_buf()
    vim.b[terminal_buf][terminal_marker] = true
  else
    vim.api.nvim_set_current_buf(terminal_buf)
  end
end


vim.keymap.set({ "n", "t" }, "<C-ñ>", toggle_terminal, {
  desc = "Toggle fullscreen terminal",
})
