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
			local m_menu = {
				name = "&F Файл",
				items = {
					{
						name = "&N Новый файл",
						cmd = ":enew<CR>",
						key = ":enew" --[[ "<C-n>"  ]],
					},
					{
						name = "&O Открыть",
						cmd = ":e ",
						key = ":e", --[[ "<C-o>"  ]]
					},
					{ name = "&S Сохранить", cmd = ":w<CR>", key = ":w" },
					{ name = "separator" },
					{
						name = "&Q Выйти",
						cmd = ":qa<CR>",
						key = ":qa" --[[ key = "<C-q>", rtxt = "Ctrl-q" ]],
					},
					{
						name = "&X Сохранить и выйти",
						cmd = ":x<CR>",
						key = ":x",
						-- key = "<C-x>",
						-- rtxt = "Ctrl-x",
					},
					{
						name = "Выйти без сохранения",
						cmd = ":qa!<CR>",
						key = ":qa",
						-- key = "<C-M-q>",
						-- rtxt = "Ctrl-Alt-q",
					},
					{
						name = "Сохранить как",
						cmd = ":saveas ",
						key = ":saveas",
						-- key = "<C-Shift-s>",
						-- rtxt = "Ctrl-Shift-s",
					},
					{
						name = "Сохранить все буферы",
						cmd = ":wa",
						key = ":wa",
					},
					{
						name = "Сохранить все буферы и выйти",
						cmd = ":wqa",
						key = ":wqa",
					},
					{
						name = "Сохранить файлы в текущих окнах",
						cmd = ":windo w",
						key = ":windo w",
					},
					{ name = "separator" },
					{
						name = "Закрыть вкладку",
						cmd = ":q<CR>",
						key = ":q" --[[ key = "q", rtxt = "q" ]],
					},
					{
						name = "Закрыть вкладку без сохранения",
						cmd = ":q!<CR>",
						key = ":q!",
						-- key = "Q",
						-- rtxt = "Q",
					},
					{
						name = "К предыдущей вкладке",
						cmd = ":gt<CR>",
						key = ":gt",
						-- key = "e",
					},
					{
						name = "К следующей вкладке",
						cmd = ":gT<CR>",
						key = ":gT",
						-- key = "r",
					},
					{
						name = "Закрыть буфер",
						cmd = ":bd<CR>",
						key = ":bd" --[[ key = "<C-w>" ]],
					},
					{
						name = "Дополнительные команды",
						items = {},
					},
				},
			}
			local m_edit = {
				name = "&E Правка",
				items = {
					{
						name = "&U Отмена",
						cmd = "u",
						key = "u" --[[ key = "<C-z>" ]],
						conditions = condition_normal,
					},
					{ name = "&R Повтор", cmd = "<C-r>", key = "<C-r>", rtxt = "Ctrl-R" },
					{ name = "Повтор изменения", cmd = ".", key = "." },
					{ name = "separator" },
					{
						name = "Режим вставки перед курсором",
						cmd = "i",
						key = "i",
						conditions = condition_normal,
					},
					{
						name = "Режим вставки после курсора",
						cmd = "a",
						key = "a",
						conditions = condition_normal,
					},
					{
						name = "Режим вставки в начало строки",
						cmd = "I",
						key = "I",
						conditions = condition_normal,
					},
					{
						name = "Режим вставки в конец строки",
						cmd = "A",
						key = "A",
						conditions = condition_normal,
					},
					{
						name = "Режим вставки после курсора",
						cmd = "a",
						key = "a",
						conditions = condition_normal,
					},
					{
						name = "Режим замены символов",
						cmd = "R",
						key = "R",
						conditions = condition_normal,
					},
					{ name = "separator" },
					{
						name = "Вырезать символ",
						cmd = "x",
						key = "x",
						conditions = condition_normal,
					},
					{
						name = "Скопировать символ",
						cmd = "vy",
						key = "vy",
						conditions = condition_normal,
					},
					{
						name = "Заменить символ(-ы)",
						cmd = "r",
						key = "r",
					},
					{
						name = "Удалить символ и войти в режим вставки",
						cmd = "s",
						key = "s",
					},
					{
						name = "Удалить строку и войти в режим вставки",
						cmd = "S",
						key = "S",
					},
					{
						name = "Удалить до конца строки и войти в режим вставки",
						cmd = "C",
						key = "C",
					},
					{
						name = "Удалить до конца строки",
						cmd = "D",
						key = "D",
					},
					{ name = "separator" },
					{
						name = "&T Вырезать",
						cmd = "d",
						key = "d",
						conditions = condition_visual,
					},
					{
						name = "Изменить",
						cmd = "c",
						key = "c",
						conditions = condition_visual,
					},
					{
						name = "Выделить",
						cmd = "v",
						key = "v",
						conditions = condition_normal,
					},
					{
						name = "Выделить построчно",
						cmd = "V",
						key = "V",
						conditions = condition_normal,
					},
					{
						name = "Выделить блочно",
						cmd = "<C-v>",
						key = "<C-v>",
						conditions = condition_normal,
					},
					{
						name = "Выделить предыдущий выделенный блок",
						cmd = "gv",
						key = "gv",
						conditions = condition_normal,
					},
					{
						name = "Выделить все",
						cmd = "ggVG",
						key = "ggVG",
						conditions = condition_normal,
					},
					{
						name = "Вырезать все",
						cmd = "ggVGd",
						key = "ggVGd",
						conditions = condition_normal,
					},
					{
						name = "Копировать буфер",
						cmd = 'ggVG"+y',
						key = "ggVGy",
						conditions = condition_normal,
					},
					{
						name = "&C Копировать",
						cmd = '"+y',
						key = "y" --[[ key = "<C-c>" ]],
						conditions = condition_visual,
					},
					{
						name = "&U Вставить перед курсором",
						cmd = '"+p',
						key = "p" --[[ key = "<C-v>" ]],
					},
					{
						name = "&P Вставить после курсора",
						cmd = '"+P',
						key = "P",
					},
					{
						name = "Текстовые объекты",
						items = {
							{
								name = "Изменить слово",
								cmd = "ciw",
								key = "ciw",
								conditions = condition_normal,
							},
							{
								name = "Изменить слово",
								cmd = "iwc",
								key = "iwc",
								conditions = condition_visual,
							},
							{
								name = "Изменить слово с пустым символом",
								cmd = "caw",
								key = "caw",
								conditions = condition_normal,
							},
							{
								name = "Изменить слово с пустым символом",
								cmd = "awc",
								key = "awc",
								conditions = condition_visual,
							},
							{
								name = "Удалить предложение",
								cmd = "dis",
								key = "dis",
								conditions = condition_normal,
							},
							{
								name = "Удалить предложение",
								cmd = "isd",
								key = "isd",
								conditions = condition_visual,
							},
							{
								name = "Удалить предложение с пустым символом",
								cmd = "das",
								key = "das",
								conditions = condition_normal,
							},
							{
								name = "Удалить предложение с пустым символом",
								cmd = "asd",
								key = "asd",
								conditions = condition_visual,
							},
							{
								name = "Справка по текстовым объектам",
								cmd = ":h text-objects",
								key = "<C-h>",
								conditions = condition_normal,
							},
						},
					},
					{
						name = "Написать символы n раз",
						cmd = "i",
						key = "i",
						conditions = condition_visual,
					},
					{
						name = "Обратить в верхний регистр",
						cmd = "<S-u>",
						key = "<S-u>",
						conditions = condition_visual,
					},
					{
						name = "Обратить в нижний регистр",
						cmd = "u",
						key = "u",
						conditions = condition_visual,
					},
					{
						name = "Сдвинуть влево",
						cmd = "<",
						key = "<",
						conditions = condition_visual,
					},
					{
						name = "Сдвинуть вправо",
						cmd = ">",
						key = ">",
						conditions = condition_visual,
					},
					{
						name = "Переместить вверх",
						cmd = "K",
						key = "K",
						conditions = condition_visual,
					},
					{
						name = "Переместить вниз",
						cmd = "J",
						key = "J",
						conditions = condition_visual,
					},
					{
						name = "Увеличить на единицу",
						cmd = "<C-a>",
						key = "<C-a>",
						conditions = condition_visual,
					},
					{
						name = "Увеличить на единицу и выстроить последовательность",
						cmd = "g<C-a>",
						key = "g<C-a>",
						conditions = condition_visual,
					},
					{
						name = "Исправить слово",
						cmd = "<C-w>",
						key = "<C-w>",
						conditions = function(opt)
							return vim.fn.mode() == "i"
						end,
					},
					{
						name = "Исправить предложение",
						cmd = "<C-u>",
						key = "<C-u>",
						conditions = function(opt)
							return vim.fn.mode() == "i"
						end,
					},
					{
						name = "Выполнить одну команду в Normal-режиме",
						cmd = "<C-o>",
						key = "<C-o>",
						conditions = function(opt)
							return vim.fn.mode() == "i"
						end,
					},
					{
						name = "Справка по операторам",
						cmd = ":h operator",
						key = "<C-h>",
						conditions = condition_normal,
					},
				},
			}
			local m_navigation = {
				name = "&N Навигация",
				items = {
					{ name = "&j Переместить курсор вниз", cmd = "j", key = "<Down>" },
					{ name = "&k Переместить курсор вверх", cmd = "k", key = "<Up>" },
					{ name = "&h Переместить курсор влево", cmd = "h", key = "<Left>" },
					{ name = "&l Переместить курсор вправо", cmd = "l", key = "<Right>" },
					{ name = "separator" },
					{ name = "&w Следующее слово", cmd = "w", key = "w" },
					{ name = "Следующее большое слово", cmd = "W", key = "W" },
					{ name = "&b Предыдущее слово", cmd = "b", key = "b" },
					{ name = "Предыдущее большое слово", cmd = "B", key = "B" },
					{ name = "&e Конец слова", cmd = "e", key = "e" },
					{ name = "Конец большого слова", cmd = "E", key = "E" },
					{ name = "&ge Конец предыдущего слова", cmd = "ge", key = "ge" },
					{ name = "Конец предыдущего большого слова", cmd = "gE", key = "gE" },
					{ name = "separator" },
					{ name = "Начало строки", cmd = "0", key = "0" },
					{ name = "Первый непустой символ", cmd = "^", key = "^" },
					{ name = "Конец строки", cmd = "$", key = "$" },
					{ name = "Последний непустой символ", cmd = "g_", key = "g_" },
					{ name = "separator" },
					{ name = "Предыдущее предложение", cmd = "(", key = "(" },
					{ name = "Следующее предложение", cmd = ")", key = ")" },
					{ name = "Предыдущий абзац", cmd = "{", key = "{" },
					{ name = "Следующий абзац", cmd = "}", key = "}" },
					{ name = "separator" },
					{
						name = "Поиск",
						items = {
							{
								name = "Прыгнуть на символ впереди в строке",
								cmd = "f",
								key = "f",
							},
							{
								name = "Прыгнуть на символ сзади в строке",
								cmd = "F",
								key = "F",
							},
							{
								name = "Прыгнуть перед символом впереди в строке",
								cmd = "t",
								key = "t",
							},
							{
								name = "Прыгнуть перед символом сзади в строке",
								cmd = "T",
								key = "T",
							},
							{
								name = "Поиск в прямом направлении",
								cmd = "/",
								key = "/",
							},
							{
								name = "Поиск в обратном направлении",
								cmd = "?",
								key = "?",
							},
							{
								name = "Поиск слова под курсором в прямом направлении",
								cmd = "*",
								key = "*",
							},
							{
								name = "Поиск слова под курсором в обратном направлении",
								cmd = "#",
								key = "#",
							},
							{
								name = "Поиск слова под курсором в составе других слов в прямом направлении",
								cmd = "g*",
								key = "g*",
							},
							{
								name = "Поиск слова под курсором в составе других слов в обратном направлении",
								cmd = "g#",
								key = "g#",
							},
							{
								name = "Справка по поиску слова",
								cmd = ":h *",
								key = "<C-h>",
								conditions = condition_normal,
							},
						},
					},
					{ name = "separator" },
					{ name = "Перейти на парную скобке скобку", cmd = "%", key = "%" },
					{
						name = "Текстовые объекты",
						items = {
							{
								name = "Слово внутри",
								cmd = "iw",
								key = "iw",
							},
							{
								name = "Слово с пробелом",
								cmd = "aw",
								key = "aw",
							},
							{
								name = "Предложение",
								cmd = "as",
								key = "as",
							},
						},
						conditions = condition_visual,
					},
					{
						name = "Перевести курсор в начало выделения",
						cmd = "o",
						key = "o",
						conditions = condition_visual,
					},
					{ name = "separator" },
					{
						name = "Справка по движениям",
						cmd = ":h motion",
						key = "<C-h>",
						conditions = condition_normal,
					},
				},
			}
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
					m_menu,
					m_edit,
					m_navigation,
				},
			})
		end,
	},
}
