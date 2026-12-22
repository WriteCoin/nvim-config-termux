return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")

			-- Устанавливаем парсеры (это асинхронно)
			ts.install({
				"bash",
				"c",
				"diff",
				"html",
				"query",
				"rust",
				"lua",
				"luadoc",
				"vim",
				"vimdoc",
				"python",
				"javascript",
				"typescript",
				"tsx",
				"markdown",
				"markdown_inline",
				"commonlisp",
				"fennel",
				"typst",
				"racket",
				"clojure",
				"elixir",
			})

			-- Включаем подсветку БЕЗОПАСНО: проверяем, готов ли парсер
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(ev)
					local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
					-- Безопасный вызов: если парсер не готов, Neovim просто молчит
					pcall(vim.treesitter.start, ev.buf, lang)
				end,
			})

			-- Инкрементальное выделение встроено начиная с версии Treesitter 0.12
			vim.keymap.set("n", "<leader>ss", "van", { remap = true, desc = "TS [S]election [s]tart" })
			vim.keymap.set("x", "<leader>si", "an", { remap = true, desc = "TS selection [i]ncrement" })
			-- vim.keymap.set("x", "<leader>sc", "an", { remap = true, desc = "TS selection s[c]ope (approx)" })
			vim.keymap.set("x", "<leader>sd", "in", { remap = true, desc = "TS selection [d]ecrement" })

			-- require("nvim-treesitter.configs").setup({
			-- 	highlight = {
			-- 		enable = true,
			-- 		additional_vim_regex_highlighting = { "racket" },
			-- 	},
			-- })
		end,
		-- highlight = {
		-- 	enable = true,
		-- 	additional_vim_regex_highlighting = { "racket" },
		-- },
	},
	{
		-- Текстовые объекты af/if/ac/ic (функции/классы)
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = { lookahead = true },
			})
			local select = require("nvim-treesitter-textobjects.select")
			for lhs, query in pairs({
				-- Блоки
				ab = "@block.outer",
				ib = "@block.inner",
				-- Функции
				af = "@function.outer",
				["if"] = "@function.inner",
				-- Классы
				ac = "@class.outer",
				ic = "@class.inner",
				-- Условные конструкции
				ai = "@conditional.outer",
				ii = "@conditional.inner",
				-- Циклы
				al = "@loop.outer",
				il = "@loop.inner",
				-- Комментарии
				am = "@comment.outer",
				-- Вызовы функций
				aa = "@call.outer",
				ia = "@call.inner",
				-- Возвраты значений
				ar = "@return.outer",
				ir = "@return.inner",
				-- Присваивания
				as = "@assignment.outer",
				is = "@assignment.inner",
				-- Параметры
				ap = "@parameter.outer",
				ip = "@parameter.inner",
			}) do
				vim.keymap.set({ "x", "o" }, lhs, function()
					select.select_textobject(query, "textobjects")
				end, { desc = "TS textobject " .. query })
			end

			-- Навигация по текстовым объектам
			local move = require("nvim-treesitter-textobjects.move")

			local function keymap_move_set(lhs, query, f, desc)
				vim.keymap.set({ "n", "x", "o" }, lhs, function()
					f(query, "textobjects")
				end, { desc = desc })
			end

			-- Навигация по функциям
			keymap_move_set(
				"]f",
				"@function.outer",
				move.goto_next_start,
				"Начало следующей функции"
			)
			keymap_move_set(
				"[f",
				"@function.outer",
				move.goto_previous_start,
				"Начало предыдущей функции"
			)
			keymap_move_set("]F", "@function.outer", move.goto_next_end, "Конец следующей функции")
			keymap_move_set(
				"[F",
				"@function.outer",
				move.goto_previous_end,
				"Конец предыдущей функции"
			)

			-- Навигация по классам
			keymap_move_set(
				"]c",
				"@class.outer",
				move.goto_next_start,
				"Начало следующего класса"
			)
			keymap_move_set(
				"[c",
				"@class.outer",
				move.goto_previous_start,
				"Начало предыдущего класса"
			)
			keymap_move_set("]C", "@class.outer", move.goto_next_end, "Конец следующего класса")
			keymap_move_set(
				"[C",
				"@class.outer",
				move.goto_previous_end,
				"Конец предыдущего класса"
			)

			-- Навигация по условным конструкциям
			local query = "@conditional.outer"
			keymap_move_set(
				"]i",
				query,
				move.goto_next_start,
				"Начало следующей условной конструкции"
			)
			keymap_move_set(
				"[i",
				query,
				move.goto_previous_start,
				"Начало предыдущей условной конструкции"
			)
			keymap_move_set(
				"]I",
				query,
				move.goto_next_end,
				"Конец следующей условной конструкции"
			)
			keymap_move_set(
				"[I",
				query,
				move.goto_previous_end,
				"Конец предыдущей условной конструкции"
			)

			-- Навигация по параметрам
			query = "@parameter.outer"
			keymap_move_set("]p", query, move.goto_next_start, "Начало следующего параметра")
			keymap_move_set(
				"[p",
				query,
				move.goto_previous_start,
				"Начало предыдущего параметра"
			)
			keymap_move_set("]P", query, move.goto_next_end, "Конец следующего параметра")
			keymap_move_set("[P", query, move.goto_previous_end, "Конец предыдущего параметра")

			-- Навигация по присваиваниям
			query = "@assignment.outer"
			keymap_move_set(
				"]s",
				query,
				move.goto_next_start,
				"Начало следующего присваивания"
			)
			keymap_move_set(
				"[s",
				query,
				move.goto_previous_start,
				"Начало предыдущего присваивания"
			)
			keymap_move_set("]S", query, move.goto_next_end, "Конец следующего присваивания")
			keymap_move_set(
				"[S",
				query,
				move.goto_previous_end,
				"Конец предыдущего присваивания"
			)

			-- Навигация по циклам
			query = "@loop.outer"
			keymap_move_set("]l", query, move.goto_next_start, "Начало следующего цикла")
			keymap_move_set("[l", query, move.goto_previous_start, "Начало предыдущего цикла")
			keymap_move_set("]L", query, move.goto_next_end, "Конец следующего цикла")
			keymap_move_set("[L", query, move.goto_previous_end, "Конец предыдущего цикла")

			-- Навигация по блокам кода
			query = "@block.outer"
			keymap_move_set("]b", query, move.goto_next_start, "Начало следующего блока")
			keymap_move_set("[b", query, move.goto_previous_start, "Начало предыдущего блока")
			keymap_move_set("]B", query, move.goto_next_end, "Конец следующего блока")
			keymap_move_set("[B", query, move.goto_previous_end, "Конец предыдущего блока")

			-- Навигация по комментариям
			query = "@comment.outer"
			keymap_move_set(
				"]m",
				query,
				move.goto_next_start,
				"Начало следующего комментария"
			)
			keymap_move_set(
				"[m",
				query,
				move.goto_previous_start,
				"Начало предыдущего комментария"
			)

			-- Навигация по вызовам функций
			query = "@call.outer"
			keymap_move_set("]a", query, move.goto_next_start, "Начало следующего вызова")
			keymap_move_set("[a", query, move.goto_previous_start, "Начало предыдущего вызова")
			keymap_move_set("]A", query, move.goto_next_end, "Конец следующего вызова")
			keymap_move_set("[A", query, move.goto_previous_end, "Конец предыдущего вызова")

			-- Навигация по операторам возврата значения функции
			query = "@return.outer"
			keymap_move_set(
				"]r",
				query,
				move.goto_next_start,
				"Начало следующего возврата значения функции"
			)
			keymap_move_set(
				"[r",
				query,
				move.goto_previous_start,
				"Начало предыдущего возврата значения функции"
			)
			keymap_move_set(
				"]R",
				query,
				move.goto_next_end,
				"Конец следующего возврата значения функции"
			)
			keymap_move_set(
				"[R",
				query,
				move.goto_previous_end,
				"Конец предыдущего возврата значения функции"
			)
		end,
	},
}
