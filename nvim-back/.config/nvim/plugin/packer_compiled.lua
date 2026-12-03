-- Automatically generated packer.nvim plugin loader code

if vim.api.nvim_call_function('has', {'nvim-0.5'}) ~= 1 then
  vim.api.nvim_command('echohl WarningMsg | echom "Invalid Neovim version for packer.nvim! | echohl None"')
  return
end

vim.api.nvim_command('packadd packer.nvim')

local no_errors, error_msg = pcall(function()

_G._packer = _G._packer or {}
_G._packer.inside_compile = true

local time
local profile_info
local should_profile = false
if should_profile then
  local hrtime = vim.loop.hrtime
  profile_info = {}
  time = function(chunk, start)
    if start then
      profile_info[chunk] = hrtime()
    else
      profile_info[chunk] = (hrtime() - profile_info[chunk]) / 1e6
    end
  end
else
  time = function(chunk, start) end
end

local function save_profiles(threshold)
  local sorted_times = {}
  for chunk_name, time_taken in pairs(profile_info) do
    sorted_times[#sorted_times + 1] = {chunk_name, time_taken}
  end
  table.sort(sorted_times, function(a, b) return a[2] > b[2] end)
  local results = {}
  for i, elem in ipairs(sorted_times) do
    if not threshold or threshold and elem[2] > threshold then
      results[i] = elem[1] .. ' took ' .. elem[2] .. 'ms'
    end
  end
  if threshold then
    table.insert(results, '(Only showing plugins that took longer than ' .. threshold .. ' ms ' .. 'to load)')
  end

  _G._packer.profile_output = results
end

time([[Luarocks path setup]], true)
local package_path_str = "/root/.cache/nvim/packer_hererocks/2.1.0-beta3/share/lua/5.1/?.lua;/root/.cache/nvim/packer_hererocks/2.1.0-beta3/share/lua/5.1/?/init.lua;/root/.cache/nvim/packer_hererocks/2.1.0-beta3/lib/luarocks/rocks-5.1/?.lua;/root/.cache/nvim/packer_hererocks/2.1.0-beta3/lib/luarocks/rocks-5.1/?/init.lua"
local install_cpath_pattern = "/root/.cache/nvim/packer_hererocks/2.1.0-beta3/lib/lua/5.1/?.so"
if not string.find(package.path, package_path_str, 1, true) then
  package.path = package.path .. ';' .. package_path_str
end

if not string.find(package.cpath, install_cpath_pattern, 1, true) then
  package.cpath = package.cpath .. ';' .. install_cpath_pattern
end

time([[Luarocks path setup]], false)
time([[try_loadstring definition]], true)
local function try_loadstring(s, component, name)
  local success, result = pcall(loadstring(s), name, _G.packer_plugins[name])
  if not success then
    vim.schedule(function()
      vim.api.nvim_notify('packer.nvim: Error running ' .. component .. ' for ' .. name .. ': ' .. result, vim.log.levels.ERROR, {})
    end)
  end
  return result
end

time([[try_loadstring definition]], false)
time([[Defining packer_plugins]], true)
_G.packer_plugins = {
  ["fzf-lua"] = {
    config = { "\27LJ\2\nz\0\0\6\0\t\0\v6\0\0\0'\2\1\0005\3\5\0005\4\3\0005\5\2\0=\5\4\4=\4\6\0035\4\a\0=\4\b\3B\0\3\1K\0\1\0\tgrep\1\0\1\vhidden\2\fwinopts\1\0\0\fpreview\1\0\0\1\0\1\vlayout\rvertical\ffzf-lua\nsetup\0" },
    loaded = true,
    path = "/root/.local/share/nvim/site/pack/packer/start/fzf-lua",
    url = "https://github.com/ibhagwan/fzf-lua"
  },
  ["mini.clue"] = {
    config = { "\27LJ\2\nÅ\6\0\0\n\0.\1_6\0\0\0006\2\1\0'\3\2\0B\0\3\3\14\0\0\0X\2\1€K\0\1\0009\2\3\0015\4\24\0004\5\r\0005\6\5\0005\a\4\0=\a\6\6>\6\1\0055\6\a\0>\6\2\0055\6\b\0>\6\3\0055\6\t\0>\6\4\0055\6\v\0005\a\n\0=\a\6\6>\6\5\0055\6\r\0005\a\f\0=\a\6\6>\6\6\0055\6\15\0005\a\14\0=\a\6\6>\6\a\0055\6\17\0005\a\16\0=\a\6\6>\6\b\0055\6\19\0005\a\18\0=\a\6\6>\6\t\0055\6\20\0>\6\n\0055\6\22\0005\a\21\0=\a\6\6>\6\v\0055\6\23\0>\6\f\5=\5\25\0044\5\t\0009\6\26\0019\6\27\6B\6\1\2>\6\1\0059\6\26\0019\6\28\6B\6\1\2>\6\2\0059\6\26\0019\6\29\6B\6\1\2>\6\3\0059\6\26\0019\6\30\6B\6\1\2>\6\4\0059\6\26\0019\6\31\6B\6\1\2>\6\5\0059\6\26\0019\6 \6B\6\1\2>\6\6\0059\6\26\0019\6!\6B\6\1\2>\6\a\0055\6\"\0>\6\b\5=\5#\0045\5+\0005\6)\0006\a$\0009\a%\a6\t&\0009\t'\t9\t(\t\24\t\0\tB\a\2\2=\a*\6=\6,\5=\5-\4B\2\2\1K\0\1\0\vwindow\vconfig\1\0\0\nwidth\1\0\0\fcolumns\6o\bvim\nfloor\tmath\nclues\1\0\3\tdesc\14+Surround\tmode\6n\tkeys\acs\6z\fwindows\14registers\nmarks\6g\23builtin_completion\20square_brackets\14gen_clues\rtriggers\1\0\0\1\0\2\tkeys\6c\tmode\6n\1\0\1\tkeys\6z\1\3\0\0\6n\6x\1\0\2\tkeys\n<C-w>\tmode\6n\1\0\1\tkeys\n<C-r>\1\3\0\0\6i\6c\1\0\1\tkeys\6\"\1\3\0\0\6n\6x\1\0\1\tkeys\6`\1\3\0\0\6n\6x\1\0\1\tkeys\6'\1\3\0\0\6n\6x\1\0\1\tkeys\6g\1\3\0\0\6n\6x\1\0\2\tkeys\n<C-x>\tmode\6i\1\0\2\tkeys\6]\tmode\6n\1\0\2\tkeys\6[\tmode\6n\tmode\1\0\1\tkeys\r<Leader>\1\3\0\0\6n\6x\nsetup\14mini.clue\frequire\npcallÍ™³æ\fæÌÙþ\3\0" },
    loaded = true,
    path = "/root/.local/share/nvim/site/pack/packer/start/mini.clue",
    url = "https://github.com/nvim-mini/mini.clue"
  },
  ["mini.completion"] = {
    config = { "\27LJ\2\n-\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\20mini.completion\nsetup\0" },
    loaded = true,
    path = "/root/.local/share/nvim/site/pack/packer/start/mini.completion",
    url = "https://github.com/nvim-mini/mini.completion"
  },
  ["mini.pairs"] = {
    config = { "\27LJ\2\n(\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\15mini.pairs\nsetup\0" },
    loaded = true,
    path = "/root/.local/share/nvim/site/pack/packer/start/mini.pairs",
    url = "https://github.com/nvim-mini/mini.pairs"
  },
  ["nvim-web-devicons"] = {
    loaded = true,
    path = "/root/.local/share/nvim/site/pack/packer/start/nvim-web-devicons",
    url = "https://github.com/nvim-tree/nvim-web-devicons"
  },
  ["packer.nvim"] = {
    loaded = true,
    path = "/root/.local/share/nvim/site/pack/packer/start/packer.nvim",
    url = "https://github.com/wbthomason/packer.nvim"
  }
}

time([[Defining packer_plugins]], false)
-- Config for: mini.pairs
time([[Config for mini.pairs]], true)
try_loadstring("\27LJ\2\n(\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\15mini.pairs\nsetup\0", "config", "mini.pairs")
time([[Config for mini.pairs]], false)
-- Config for: mini.clue
time([[Config for mini.clue]], true)
try_loadstring("\27LJ\2\nÅ\6\0\0\n\0.\1_6\0\0\0006\2\1\0'\3\2\0B\0\3\3\14\0\0\0X\2\1€K\0\1\0009\2\3\0015\4\24\0004\5\r\0005\6\5\0005\a\4\0=\a\6\6>\6\1\0055\6\a\0>\6\2\0055\6\b\0>\6\3\0055\6\t\0>\6\4\0055\6\v\0005\a\n\0=\a\6\6>\6\5\0055\6\r\0005\a\f\0=\a\6\6>\6\6\0055\6\15\0005\a\14\0=\a\6\6>\6\a\0055\6\17\0005\a\16\0=\a\6\6>\6\b\0055\6\19\0005\a\18\0=\a\6\6>\6\t\0055\6\20\0>\6\n\0055\6\22\0005\a\21\0=\a\6\6>\6\v\0055\6\23\0>\6\f\5=\5\25\0044\5\t\0009\6\26\0019\6\27\6B\6\1\2>\6\1\0059\6\26\0019\6\28\6B\6\1\2>\6\2\0059\6\26\0019\6\29\6B\6\1\2>\6\3\0059\6\26\0019\6\30\6B\6\1\2>\6\4\0059\6\26\0019\6\31\6B\6\1\2>\6\5\0059\6\26\0019\6 \6B\6\1\2>\6\6\0059\6\26\0019\6!\6B\6\1\2>\6\a\0055\6\"\0>\6\b\5=\5#\0045\5+\0005\6)\0006\a$\0009\a%\a6\t&\0009\t'\t9\t(\t\24\t\0\tB\a\2\2=\a*\6=\6,\5=\5-\4B\2\2\1K\0\1\0\vwindow\vconfig\1\0\0\nwidth\1\0\0\fcolumns\6o\bvim\nfloor\tmath\nclues\1\0\3\tdesc\14+Surround\tmode\6n\tkeys\acs\6z\fwindows\14registers\nmarks\6g\23builtin_completion\20square_brackets\14gen_clues\rtriggers\1\0\0\1\0\2\tkeys\6c\tmode\6n\1\0\1\tkeys\6z\1\3\0\0\6n\6x\1\0\2\tkeys\n<C-w>\tmode\6n\1\0\1\tkeys\n<C-r>\1\3\0\0\6i\6c\1\0\1\tkeys\6\"\1\3\0\0\6n\6x\1\0\1\tkeys\6`\1\3\0\0\6n\6x\1\0\1\tkeys\6'\1\3\0\0\6n\6x\1\0\1\tkeys\6g\1\3\0\0\6n\6x\1\0\2\tkeys\n<C-x>\tmode\6i\1\0\2\tkeys\6]\tmode\6n\1\0\2\tkeys\6[\tmode\6n\tmode\1\0\1\tkeys\r<Leader>\1\3\0\0\6n\6x\nsetup\14mini.clue\frequire\npcallÍ™³æ\fæÌÙþ\3\0", "config", "mini.clue")
time([[Config for mini.clue]], false)
-- Config for: mini.completion
time([[Config for mini.completion]], true)
try_loadstring("\27LJ\2\n-\0\0\3\0\2\0\0046\0\0\0'\2\1\0B\0\2\1K\0\1\0\20mini.completion\nsetup\0", "config", "mini.completion")
time([[Config for mini.completion]], false)
-- Config for: fzf-lua
time([[Config for fzf-lua]], true)
try_loadstring("\27LJ\2\nz\0\0\6\0\t\0\v6\0\0\0'\2\1\0005\3\5\0005\4\3\0005\5\2\0=\5\4\4=\4\6\0035\4\a\0=\4\b\3B\0\3\1K\0\1\0\tgrep\1\0\1\vhidden\2\fwinopts\1\0\0\fpreview\1\0\0\1\0\1\vlayout\rvertical\ffzf-lua\nsetup\0", "config", "fzf-lua")
time([[Config for fzf-lua]], false)

_G._packer.inside_compile = false
if _G._packer.needs_bufread == true then
  vim.cmd("doautocmd BufRead")
end
_G._packer.needs_bufread = false

if should_profile then save_profiles() end

end)

if not no_errors then
  error_msg = error_msg:gsub('"', '\\"')
  vim.api.nvim_command('echohl ErrorMsg | echom "Error in packer_compiled: '..error_msg..'" | echom "Please check your config for correctness" | echohl None')
end
