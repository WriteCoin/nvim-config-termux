return {
	{
		"tadmccorkle/markdown.nvim",
		ft = "markdown", -- or 'event = "VeryLazy"'
		opts = {
			-- configuration here or empty for defaults
			mappings = {
				-- Отключить привязку gx по умолчанию
				link_follow = false,
			},
		},
		config = function()
			-- Явно привязать gx в буфере markdown к команде url-open
			vim.keymap.set("n", "gx", "<esc>:URLOpenUnderCursor<cr>", {
				buffer = true,
				desc = "Открыть URL под курсором",
			})
			-- Переход по ссылкам привязать к другой клавише (вместо gx, будет использоваться для открытия URL плагином url-open)
			vim.keymap.set(
				"n",
				"gL",
				"<Plug>(markdown_follow_link)",
				{ buffer = true, desc = "Markdown: переход по ссылке" }
			)
		end,
	},
	{
		"preservim/vim-markdown",
		ft = "markdown", -- загружать только для markdown файлов
		dependencies = { "godlygeek/tabular" }, -- требуется для форматирования таблиц
		init = function()
			-- Отключить складывание (если вы предпочитаете использовать другие плагины для складывания)
			vim.g.vim_markdown_folding_disabled = 1
		end,
		config = function()
			-- Явно привязать gx в буфере markdown к команде url-open
			vim.keymap.set("n", "gx", "<esc>:URLOpenUnderCursor<cr>", {
				buffer = true,
				desc = "Открыть URL под курсором",
			})
			vim.keymap.set(
				"n",
				"gL",
				"<Plug>Markdown_OpenUrlUnderCursor",
				{ desc = "vim-markdown: открыть ссылку" }
			)
		end,
	},
	{
		"obsidian-nvim/obsidian.nvim",
		version = "*", -- recommended, use latest release instead of latest commit
		lazy = true,
		ft = "markdown",
		-- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
		-- event = {
		--   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
		--   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
		--   -- refer to `:h file-pattern` for more examples
		--   "BufReadPre path/to/my-vault/*.md",
		--   "BufNewFile path/to/my-vault/*.md",
		-- },
		dependencies = {
			-- Required.
			"nvim-lua/plenary.nvim",

			-- see below for full list of optional dependencies 👇
		},
		opts = {
			legacy_commands = false, -- отключить устаревшие команды, чтобы избежать предупреждений
			workspaces = {
				{
					name = "QuickNotes",
					path = "$STORAGE/SyncDocuments/QuickNotes",
				},
			},

			-- see below for full list of options 👇
		},
		-- config = function()
		-- 	-- 	vim.keymap.set("ca", "Obsidian_backlinks", "Obsidian backlinks")
		-- 	vim.api.nvim_create_user_command("Obsidian_backlinks", function()
		-- 		vim.cmd("Obsidian backlinks")
		-- 	end, {})
		-- end,
	},
}
