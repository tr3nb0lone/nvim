---@brief
--- https://github.com/manic-systems/nib/
--- Check the repository README for more information.

---@type vim.lsp.Config
return {
	cmd = { "nib", "lsp" },
	filetypes = { "nix" },
	root_markers = { ".nib.toml", ".nib", "flake.nix", ".git" },
	settings = {
		nib = {
			configuration = { lint = { ignore = { "unused-with" } } },
		},
	},
}
