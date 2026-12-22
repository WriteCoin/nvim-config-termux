return {
	-- выравнивание строк
	{
		"junegunn/vim-easy-align",
		config = function()
			vim.api.nvim_set_keymap("x", "ga", "<Plug>(EasyAlign)", {})
			vim.api.nvim_set_keymap("n", "ga", "<Plug>(EasyAlign)", {})
		end,
	},
	-- add this to your lua/plugins.lua, lua/plugins/init.lua,  or the file you keep your other plugins:
	{
		"numToStr/Comment.nvim",
		opts = {
			-- add any options here
		},
		config = function()
			require("Comment.ft").set("racket", ";; %s")
		end,
	},
	-- Автоматическое добавление закрывающей скобки (как в редакторах VS Code и IDE)
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
		-- 	config = function()
		-- 		local npairs = require("nvim-autopairs")
		-- 		local Rule = require("nvim-autopairs.rule")
		-- 		local ts_conds = require("nvim-autopairs.ts-conds") -- требуется версия с поддержкой ts-conds
		--
		-- 		npairs.setup({
		-- 			check_ts = true,
		-- 		})
		--
		-- 		npairs.remove_rule("(")
		-- 		npairs.remove_rule("[")
		-- 		npairs.remove_rule("{")
		--
		-- 		-- Отключить автоматическое добавление парных символов в строках и комментариях
		-- 		npairs.add_rules({
		-- 			Rule("(", ")"):with_pair(ts_conds.is_not_ts_node({ "string", "comment" })),
		-- 			Rule("[", "]"):with_pair(ts_conds.is_not_ts_node({ "string", "comment" })),
		-- 			Rule("{", "}"):with_pair(ts_conds.is_not_ts_node({ "string", "comment" })),
		-- 		})
		-- 	end,
		-- 	-- config = true,
		-- 	-- use opts = {} for passing setup options
		-- 	-- this is equivalent to setup({}) function
	},
	-- позволяет повторять сложные действия `vim-sexp` с помощью команды `.`
	{
		"tpope/vim-repeat",
		event = "VeryLazy",
	},
	{
		"kylechui/nvim-surround",
		version = "^4.0.0", -- Use for stability; omit to use `main` branch for the latest features
		event = "VeryLazy",
		-- Optional: See `:h nvim-surround.configuration` and `:h nvim-surround.setup` for details
		-- config = function()
		--     require("nvim-surround").setup({
		--         -- Put your configuration here
		--     })
		-- end
	},
}
