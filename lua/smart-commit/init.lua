local M = {}

-- Run `smart-commit generate` and return output
local function run_smart_commit()
	-- Use vim.fn.systemlist to capture output lines
	local output = vim.fn.system("smart-commit generate 2>/dev/null")

	-- Handle errors (systemlist returns exit code)
	if vim.v.shell_error ~= 0 then
		return nil, "smart-commit command failed"
	end

	return output, nil
end

local function insert_text(text)
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row = row - 1

	-- Split text into lines
	local lines = {}
	for line in text:gmatch("([^\n]*)\n?") do
		table.insert(lines, line)
	end

	-- First line: insert inline at cursor
	local current = vim.api.nvim_get_current_line()
	local before = current:sub(1, col)
	local after = current:sub(col + 1)

	lines[1] = before .. lines[1]
	lines[#lines] = lines[#lines] .. after

	-- Replace text in buffer
	vim.api.nvim_buf_set_text(0, row, 0, row, #current, lines)

	-- Move cursor to end of inserted text
	local last_line = row + #lines - 1
	local last_col = #lines[#lines] - #after
	vim.api.nvim_win_set_cursor(0, { last_line + 1, last_col })
end

-- -- Insert at cursor (works in insert or normal mode)
-- local function insert_text(text)
-- 	-- `normal! i` forces insert mode without triggering mappings
-- 	-- If already in insert mode, simply paste
-- 	local mode = vim.fn.mode()

-- 	if mode == "i" then
-- 		-- Direct insert
-- 		vim.api.nvim_put({ text }, "c", true, true)
-- 	else -- Insert mode then put
-- 		vim.api.nvim_feedkeys("i", "n", true)
-- 		vim.api.nvim_put({ text }, "c", true, true)
-- 	end
-- end

function M.generate()
	local text, err = run_smart_commit()
	if not text then
		vim.notify("smart-commit: " .. err, vim.log.levels.ERROR)
		return
	end

	insert_text(text)
end

-- create a nice command
vim.api.nvim_create_user_command("SmartCommitGenerate", function()
	M.generate()
end, {})

M.setup = function(opts)
	opts = opts
		or {
			keymap = {
				mode = "n",
				lhs = "<leader>xc",
				rhs = ":SmartCommitGenerate<CR>",
				opts = { noremap = true, silent = false },
			},
		}
	M.setup_keymaps(opts)
end

function M.setup_keymaps(opts)
	if opts.keymap then
		vim.api.nvim_set_keymap(opts.keymap.mode, opts.keymap.lhs, opts.keymap.rhs, opts.keymap.opts)
	end
end

return M
