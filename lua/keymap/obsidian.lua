-- vim.api.nvim_create_user_command("Obsidian_backlinks", function()
-- 	vim.cmd("Obsidian backlinks")
-- end, {})

-- vim.cmd([[command! Obsidian_backlinks Obsidian backlinks]])

-- vim.api.nvim_create_autocmd("BufReadPost", {
-- 	pattern = "*.md",
-- 	callback = function()
-- 		vim.api.nvim_create_user_command("Obsidian_backlinks", function()
-- 			vim.cmd("Obsidian backlinks")
-- 		end, {})
-- 	end,
-- })
