return {
	"zaldih/themery.nvim",
	lazy = false,
	priority = 1000,
	cmd = { "Themery" },
	keys = {
		{ "<leader>ns", "<cmd>Themery<CR>", desc = "Choose Colorscheme" },
	},
	opts = function()
		local themes = {}
		local seen = {}
		for _, p in pairs(require("lazy.core.config").plugins) do
			if p.dir then
				local dir = p.dir .. "/colors"
				if vim.fn.isdirectory(dir) == 1 then
					for _, f in ipairs(vim.fn.readdir(dir)) do
						local name = f:gsub("%.vim$", ""):gsub("%.lua$", "")
						if not seen[name] then
							seen[name] = true
							themes[#themes + 1] = name
						end
					end
				end
			end
		end

		local localThemes = vim.fn.getcompletion("", "color")
		for _, name in pairs(localThemes) do
			if not seen[name] then
				seen[name] = true
				themes[#themes + 1] = name
			end
		end

		return {
			themes = themes,
			livePreview = true,
		}
	end,
}
