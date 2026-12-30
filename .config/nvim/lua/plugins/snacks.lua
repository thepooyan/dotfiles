local excluded_files = require("config.excluded_files")

return {
	{
		"folke/snacks.nvim",
		opts = {
			picker = {
				sources = {
					files = {
						hidden = true,
						ignored = true,
						exclude = excluded_files,
					},
				},
			},
		},
	},
}
