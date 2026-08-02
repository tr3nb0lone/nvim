local local_plugins = {
	{
		"devin.nvim",
		dir = "~/personal/devin.nvim/",
		config = function()
			require("devin").setup({
				devin_command = "devin",

				-- Options: nil (default), "swe-1.6-fast", "swe-1.6-slow", or any Devin model
				model = "swe-1.6-fast",

				-- Timeout for completion requests in milliseconds
				timeout = 10000,

				-- Number of lines of context to include
				context_lines = 20,

				-- Enable debug logging for troubleshooting
				debug = false,
			})
		end,
	},
}

return local_plugins
