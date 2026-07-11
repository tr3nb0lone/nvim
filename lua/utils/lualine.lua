return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons", "VonHeikemen/fine-cmdline.nvim" },
	opts = function()
		local copilotStatus = {
			function()
				local clients = vim.lsp.get_clients()
				for _, client in ipairs(clients) do
					if client.name == "copilot" then
						return " "
					end
				end
				return ""
			end,
			color = { fg = "#6CC644" },
		}

		local lspStatus = {
			function()
				local msg = "" -- was "No LSP detected", dropped for the gospel of minimalism
				local buf_ft = vim.api.nvim_get_option_value("filetype", {})
				local clients = vim.lsp.get_clients()
				if next(clients) == nil then
					return msg
				end
				for _, client in ipairs(clients) do
					local filetypes = client.config.filetypes
					if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
						return client.name
					end
				end
				return msg
			end,
			icon = " ",
			color = { fg = "#d3d3d3" },
		}
		local theme = function()
			vim.api.nvim_create_autocmd({ "UiEnter", "ColorScheme" }, {
				callback = function()
					vim.api.nvim_set_hl(0, "StatusLine", { bg = "#121213" })
					-- vim.api.nvim_set_hl(0, "StatusLine", { bg = "NONE" }) -- gets you transparent lualine
				end,
			})

			local colors = {
				bg = "NONE",
				fg = "#B0BEC5",
				fg2 = "#3e445e",
				orange = "#e78a4e",
				highlight = "#89DDFF",
			}
			return {
				normal = {
					a = { fg = colors.highlight, bg = colors.bg, gui = "bold" },
					b = { fg = colors.orange, bg = colors.bg },
					c = { fg = colors.color2, bg = colors.bg },
				},
				insert = {
					a = { fg = colors.highlight, bg = colors.bg, gui = "bold" },
					b = { fg = colors.orange, bg = colors.bg },
				},
				visual = {
					a = { fg = colors.highlight, bg = colors.bg, gui = "bold" },
					b = { fg = colors.orange, bg = colors.bg },
				},
				replace = {
					a = { fg = colors.highlight, bg = colors.bg, gui = "bold" },
					b = { fg = colors.orange, bg = colors.bg },
				},
				inactive = {
					c = { fg = colors.fg2, bg = colors.bg },
					a = { fg = colors.fg2, bg = colors.bg, gui = "bold" },
					b = { fg = colors.fg2, bg = colors.bg },
				},
			}
		end

		local buffer = {
			"buffers",
			mode = 0,
			show_filename_only = true,
			show_modified_status = true,
			hide_filename_extension = false,
			symbols = { alternate_file = "" },
			buffers_color = {
				active = { fg = "#d3d3d3" },
				inactive = { fg = "#414141" },
			},
		}

		local diff = {
			"diff",
			symbols = {
				added = "+",
				removed = "-",
				modified = "",
			},
		}

		return {
			options = {
				icons_enabled = true,
				theme = theme(),
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = { "alpha", "lazy", "mason", "snacks_dashboard" },
				always_divide_middle = true,
				globalstatus = true,
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "" },
				lualine_c = { buffer },
				lualine_x = { diff },
				lualine_y = { copilotStatus, lspStatus, "" },
				lualine_z = { "branch" },
			},
		}
	end,
}
