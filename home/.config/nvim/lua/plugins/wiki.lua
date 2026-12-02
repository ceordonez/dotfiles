return {
	{
		"lervag/wiki.vim",
		dependencies = {
			--{ "lervag/wiki-ft.vim" },
			--{ "nabla" },
			{
				"lervag/lists.vim",
				config = function()
					vim.api.nvim_create_autocmd("FileType", {
						pattern = "markdown",
						callback = function()
							vim.cmd("ListsEnable")
						end,
					})
				end,
			},
		},
		-- tag = "v0.8",
		lazy = true,
		cmd = "WikiIndex",
		keys = {
			{ "<leader>wst", "<cmd>:WikiTags<cr>", desc = "Search tags." },
			{ "<leader>ww", "<cmd>:WikiIndex<cr>", desc = "Wiki Index" },
		},
		init = function()
			-- Root folder
			vim.g.wiki_root = "~/Documents/Notes/"
		end,
		config = function()
			vim.opt.autochdir = true
		end,
	},
	{
		"jalvesaq/zotcite",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-telescope/telescope.nvim",
		},
		opts = {
			zotero_sqlite_path = vim.fn.expand("~/Zotero/zotero.sqlite"),
			citation_template = "{author}_{year}",
			filetypes = { "markdown", "pandoc", "rmd", "vimwiki" },
		},
	},
}
