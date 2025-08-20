return {
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("nvim-tree").setup({
				on_attach = my_on_attach,
				view = {
					width = 30,
					side = "left",
				},
				update_focused_file = {
					enable = true,
					update_cwd = true,
				},
				filters = {
					dotfiles = false,
				},
			})

			vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file tree" })
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({ options = { theme = "auto" } })
		end,
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("kanagawa").setup({
				theme = "wave",
				background = {
					dark = "wave",
					light = "lotus"
				},
				overrides = function(colors)
					return {
						-- custom overrides put here
					}
				end,
			})
			vim.cmd("colorscheme kanagawa")
		end,
	},
	{
		"goolord/alpha-nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		lazy = false,
		priority = 100,
		opts = function()
			require("alpha")
			require("alpha.term")
			local dashboard = require("alpha.themes.dashboard")

			dashboard.section.header.val = ""
			dashboard.section.terminal.command = "cat | bash $HOME/.config/nvim/ansi/thisisfine.sh"
			dashboard.section.terminal.width = 46
			dashboard.section.terminal.height = 25
			dashboard.section.terminal.opts.redraw = true

			-- Add buttons
			dashboard.section.buttons.val = {
				dashboard.button("f", "󰈞  Find file", ":Telescope find_files<CR>"),
				dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
				dashboard.button("c", "  Config", ":e $MYVIMRC<CR>"),
				dashboard.button("q", "󰿅  Quit", ":qa<CR>"),
			}

			dashboard.section.footer.val = "Sukses bukanlah akhir,\n Melainkan awal."
			dashboard.section.footer.opts.hl = "Comment"

			dashboard.config.layout = {
				{ type = "padding", val = 2 },
				dashboard.section.terminal,
				{ type = "padding", val = 1 },
				dashboard.section.header,
				{ type = "padding", val = 2 },
				dashboard.section.buttons,
				{ type = "padding", val = 1 },
				dashboard.section.footer,
			}

			return dashboard
		end,
		config = function(_, opts)
			require("alpha").setup(opts.config)
		end,
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = "BufReadPost",
		config = function()
			require("ibl").setup({
				scope = {
					enabled = true,
					show_start = false,
					show_end = false,
				},
				indent = {
					char = "|",
				},
			})
		end,
	},
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		config = function()
			require("noice").setup({
				lsp = {
					progress = {
						enabled = true,
					},
					override = {
						["vim.lsp.util.convert_input_to_markdown_lines"] = true,
						["vim.lsp.util.stylize_markdown"] = true,
						["cmp.entry.get_documentation"] = true,
					},
				},
				presets = {
					command_palette = true,
					bottom_search = true,
					long_message_to_split = true,
					lsp_doc_border = true,
				},
			})
		end,
	},
	{
		"rcarriga/nvim-notify",
		config = function()
			vim.notify = require("notify")
		end,
	}
}
