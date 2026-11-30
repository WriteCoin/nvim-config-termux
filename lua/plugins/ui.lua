return {
	-- подсказка привязок, команд
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
	-- Строка состояния (дополнительная информация)
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup()
		end,
	},
	-- Проводник файлов на боковой панели (neo-tree)
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false, -- neo-tree will lazily load itself
		keys = {
			{ "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree" },
			-- { "<leader>e", "<cmd>Neotree filesystem reveal left<CR>", desc = "Toggle Neo-tree" },
			-- { "<leader>ef", "<cmd>Neotree reveal<CR>", desc = "Reveal current file" },
		},
		config = function()
			require("neo-tree").setup({
				close_if_last_window = true, -- закрывать, если это последнее окно
				popup_border_style = "rounded",
				enable_git_status = true,
				enable_diagnostics = true,

				-- Файловая система
				filesystem = {
					filtered_items = {
						visible = true, -- скрытые файлы показаны
						hide_dotfiles = true, -- .gitignore и т.п. видны
					},
					follow_current_file = {
						enabled = true, -- автофокус на текущем файле
					},
					use_libuv_file_watcher = true, -- автообновление через uv
					-- Отключить следование Neo-tree за `cwd`
					bind_to_cwd = false,
				},
			})
		end,
	},

	-- Проводник файлов на боковой панели (nvim-tree)
	-- {
	--     "nvim-tree/nvim-tree.lua",
	--     dependencies = {
	--         "nvim-tree/nvim-web-devicons",
	--     },
	--     config = function()
	--         require("nvim-tree").setup({
	--             filesystem_watchers = {
	--                 enable = true,
	--                 debounce_delay = 50,
	--             }
	--         })

	--         vim.keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFile<CR>",
	--             { desc = "Показать текущий файл в дереве" })
	--         -- Перейти в проводник Nvim-tree
	--         vim.keymap.set('n', '<leader>e', ':NvimTreeOpen<CR>', { desc = 'Toggle Nvim-tree' })

	--     end,
	-- }
	{
		"mjmjm0101/quickui.nvim",
		lazy = false,
		config = function()
			require("quickui").setup({
				-- Переключение панели меню
				keymap = ",",
				-- Стиль границы (линия, двойная линия, круг, точки, пунктир и т.п.)
				border = "single",

				-- Устранить прозрачность окон
				-- Прозрачность от 0 до 100, число - как для панели, так и для меню, таблица - индивидуально
				-- По умолчанию 0 для панели, 40 - для меню
				winblend = { bar = 0, menu = 0 },

				-- Подавить все привязки, кроме тех, что определены для управления меню
				suppress_all_keys = true,

				-- Таблица различных меню
				menus = {
					{
						name = "&F Файл",
						items = {
							{ name = "&N Новый файл", cmd = ":enew<CR>", key = "<C-n>" },
							{ name = "&O Открыть", cmd = ":e ", key = "<C-o>" },
							{ name = "&S Сохранить", cmd = ":w<CR>", key = "<C-s>" },
							{ name = "separator" },
							{ name = "&Q Выйти", cmd = ":qa<CR>", key = "<C-q>", rtxt = "Ctrl-Q" },
						},
					},
					{
						name = "&E Правка",
						items = {
							{ name = "&U Отмена", cmd = "u", key = "<C-z>" },
							{ name = "&R Повтор", cmd = "<C-r>", key = "<C-r>", rtxt = "Ctrl-R" },
							{ name = "&C Копировать", cmd = '"+y', key = "<C-c>" },
							{ name = "&P Вставить", cmd = '"+p', key = "<C-v>" },
						},
					},
				},
			})
		end,
	},
}
