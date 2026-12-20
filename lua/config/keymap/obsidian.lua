-- vim.keymap.set("ca", "Obsidian_backlinks", "Obsidian backlinks")

-- vim.cmd([[cabbrev Obsidian_backlinks Obsidian backlinks]])

-- vim.keymap.set("ca", "Obsidian_backlinks", function()
-- 	if vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == "Obsidian_backlinks" then
-- 		return "Obsidian backlinks"
-- 	end
-- 	return "Obsidian_backlinks"
-- end, { expr = true })

-- vim.cmd(
-- [[cabbrev <expr> Obsidian_backlinks (getcmdtype() == ':' && getcmdline() ==# 'Obsidian_backlinks') ? 'Obsidian backlinks' : 'Obsidian_backlinks']]
-- )

-- vim.api.nvim_create_user_command("Obsidian_backlinks", function()
-- 	vim.cmd("Obsidian backlinks")
-- end, {})
