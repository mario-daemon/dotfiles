local TW = 4

local function toggle_indent()
  local buf = vim.api.nvim_get_current_buf()
  local to_spaces = not vim.bo[buf].expandtab
  local cur = vim.api.nvim_win_get_cursor(0) -- {row, col}
  local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)

  for i, line in ipairs(lines) do
    local lead = line:match("^[ \t]+")
    if lead then
      -- measure leading whitespace in columns (tabs count as TW-wide stops)
      local width = 0
      for ch in lead:gmatch(".") do
        if ch == "\t" then
          width = width + TW - (width % TW)
        else
          width = width + 1
        end
      end

      local new_lead
      if to_spaces then
        new_lead = string.rep(" ", width)
      else
        new_lead = string.rep("\t", math.floor(width / TW)) .. string.rep(" ", width % TW)
      end

      if new_lead ~= lead then
        vim.api.nvim_buf_set_lines(buf, i - 1, i, false, { new_lead .. line:sub(#lead + 1) })
        -- keep the cursor on the same text
        if i == cur[1] then
          cur[2] = math.max(#new_lead, cur[2] + #new_lead - #lead)
        end
      end
    end
  end

  -- leave the buffer in the new indentation mode
  vim.bo[buf].expandtab = to_spaces
  vim.bo[buf].tabstop = TW
  vim.bo[buf].shiftwidth = TW
  vim.bo[buf].softtabstop = TW

  pcall(vim.api.nvim_win_set_cursor, 0, cur)
  vim.notify(to_spaces and "Indent: 4 spaces" or "Indent: tabs", vim.log.levels.INFO)
end

vim.api.nvim_create_user_command("ToggleIndent", toggle_indent, {})
