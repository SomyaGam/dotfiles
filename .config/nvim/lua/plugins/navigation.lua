return {
	{
		"stevearc/oil.nvim",
		opts = {
			view_options = { show_hidden = true },
			keymaps = {
				["<C-p>"] = { "actions.preview", opts = { vertical = true, split = "botright" } },
			},
		},
		keys = {
			{
				"<leader>e",
				function()
					require("oil").open(nil, {
						preview = { vertical = true, split = "botright" },
					})
				end,
				desc = "File Browser",
			},
		},
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			bigfile = { enabled = true },
			quickfile = { enabled = true },
			picker = {
				enabled = true,
				hidden = true,
				ignored = true,
			},
			notifier = { enabled = true },
			input = { enabled = true },
		},
		keys = {
			{
				"<leader>f",
				function()
					Snacks.picker.files({ hidden = true, ignored = true })
				end,
				desc = "Find Files",
			},
			{
				"<leader>s",
				function()
					Snacks.picker.grep()
				end,
				desc = "Search Text",
			},
			{
				"<leader>b",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Buffers",
			},
		},
	},
}
