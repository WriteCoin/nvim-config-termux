return {
	{
		-- "guns/vim-sexp",
		"benknoble/vim-sexp", -- предполагаемый форк
		lazy = false,
		init = function()
			vim.g.sexp_filetypes = "clojure,scheme,lisp,timl,fennel,janet,racket"
			vim.g.sexp_enable_insert_mode_mappings = 0
		end,
	},
	{
		"https://github.com/tpope/vim-sexp-mappings-for-regular-people",
		lazy = false,
		-- dependencies = { "guns/vim-sexp" },
		dependencies = { "benknoble/vim-sexp" },
	},
	{
		"Olical/conjure",
		ft = { "clojure", "fennel" },
		lazy = true,
		init = function()
			-- Здесь можно разместить глобальные настройки
			vim.g["conjure#log#hud#enabled"] = false
			-- Замените префикс по умолчанию <localleader> на клавишу, которая у вас свободна
			vim.g["conjure#mapping#prefix"] = ";" -- пример: используйте ; в качестве префикса

			vim.g["conjure#mapping#prefix"] = "\\"
		end,
	},
}
