-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Настройка нумерации строк в файле и относительная нумерация
vim.opt.nu = true
vim.opt.relativenumber = true

-- Комфортная прокрутка окна относительно курсора
vim.opt.scrolloff = 5

-- Чтобы лучше отображались цвета
vim.o.termguicolors = true

-- Интеграция системного буфера обмена
vim.o.clipboard = "unnamedplus"

-- Настройки отступов
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Автоматическая расстановка отступов
vim.opt.smartindent = true

-- Скрытые буферы
vim.opt.hidden = true

-- Отображение дополнительных окон (снизу и справа, а не вверху, по умолчанию)
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Поддержка Nerd Font (иконок, для Lualine)
vim.g.have_nerd_font = true

-- Проверка орфографии (по умолчанию отключена; переключение через `<leader>sp`, настроено в keymaps.lua)
vim.opt.spell = true
vim.opt.spelllang = "en_us,ru"

-- Метод отображения парных скобок (в плавающем окне)
vim.g.matchup_matchparen_offscreen = { method = "popup" }

-- Новый интерфейс для командного режима
require("vim._core.ui2").enable()

-- Настройка независимости ввода команд от раскладки клавиатуры (в дополнение к плагину langmapper.nvim)
-- local function escape(str)
-- 	local escape_chars = [[;,."|\]]
-- 	return vim.fn.escape(str, escape_chars)
-- end
--
-- local en = [[`qwertyuiop[]asdfghjkl;'zxcvbnm]]
-- local ru = [[ёйцукенгшщзхъфывапролджэячсмить]]
-- local en_shift = [[~QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]
-- local ru_shift = [[ËЙЦУКЕНГШЩЗХЪФЫВАПРОЛДЖЭЯЧСМИТЬБЮ]]
--
-- vim.opt.langmap = vim.fn.join({
-- 	escape(ru_shift) .. ";" .. escape(en_shift),
-- 	escape(ru) .. ";" .. escape(en),
-- }, ",")
--
-- -- Тестовая привязка
-- vim.keymap.set("n", "<leader>b", ':echo "ok"<CR>')

vim.o.conceallevel = 2

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim" } },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
		},
	},
})

-- Заебали эти тупые сообщения о swap-файлах, которые непонятно от чего создаются
vim.opt.swapfile = false
