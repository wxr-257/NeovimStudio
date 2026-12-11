return {
	"jinzhongjia/LspUI.nvim",
	dependencies = {
		"OXY2DEV/markview.nvim",
	},
	keys = {
		{
			"<leader>la",
			function()
				vim.schedule(function()
					require("LspUI").api.code_action()
				end)
			end,
			desc = "Code Action",
		},
		{
			"<leader>lr",
			function()
				vim.schedule(function()
					require("LspUI").api.rename()
				end)
			end,
			desc = "Rename",
		},
		{
			"<leader>lh",
			function()
				vim.schedule(function()
					require("LspUI").api.hover()
				end)
			end,
			desc = "Hover",
		},
		{
			"<leader>ld",
			function()
				vim.schedule(function()
					require("LspUI").api.diagnostic("next")
				end)
			end,
			desc = "Diagnostic Next",
		},
		{
			"<leader>lg",
			function()
				vim.schedule(function()
					require("LspUI").api.definition()
				end)
			end,
			desc = "Go to Definition",
		},
		{
			"<leader>lt",
			function()
				vim.schedule(function()
					require("LspUI").api.type_definition()
				end)
			end,
			desc = "Type Definition",
		},
		{
			"<leader>lD",
			function()
				vim.schedule(function()
					require("LspUI").api.declaration()
				end)
			end,
			desc = "Declaration",
		},
		{
			"<leader>lf",
			function()
				vim.schedule(function()
					require("LspUI").api.reference()
				end)
			end,
			desc = "Find References",
		},
		{
			"<leader>li",
			function()
				vim.schedule(function()
					require("LspUI").api.implementation()
				end)
			end,
			desc = "Implementation",
		},
		{
			"<leader>lI",
			function()
				vim.schedule(function()
					require("LspUI").api.inlay_hint()
				end)
			end,
			desc = "Toggle Inlay Hint",
		},
		{
			"<leader>lc",
			function()
				vim.schedule(function()
					require("LspUI").api.call_hierarchy()
				end)
			end,
			desc = "Call Hierarchy",
		},
		{
			"<leader>lj",
			function()
				vim.schedule(function()
					require("LspUI").api.jump_history()
				end)
			end,
			desc = "Jump History",
		},
	},
	opts = {
		lightbulb = {
			enable = false,
		},
	},
}
