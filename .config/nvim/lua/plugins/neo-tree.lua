local excluded_files = require("config.excluded_files")

return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		opts = {
			filesystem = {
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignored = false,
					hide_by_name = excluded_files,
				},
			},
		},
	},
}
