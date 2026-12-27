local icons = require("config.icons")

return {
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				icons_enabled = true,
				theme = "auto",
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = {
						"snacks_dashboard",
						"NvimTree",
					},
				},
				ignore_focus = {},
				always_divide_middle = true,
				always_show_tabline = true,
				globalstatus = true,
				refresh = {
					statusline = 1000,
					-- tabline = 1000,
					-- winbar = 1000,
					refresh_time = 16, -- ~60fps
					events = {
						"WinEnter",
						"BufEnter",
						"BufWritePost",
						"SessionLoadPost",
						"FileChangedShellPost",
						"VimResized",
						"Filetype",
						"CursorMoved",
						"CursorMovedI",
						"ModeChanged",
					},
				},
			},
			sections = {
				lualine_a = {
					"mode",
				},
				lualine_b = {
					{
						"branch",
						icon = icons.git,
					},
				},
				lualine_c = {
					{
						"diff",
						symbols = {
							added = icons.added,
							modified = icons.modified,
							removed = icons.removed,
						},
					},
					{
						"filename",
						path = 4,
					},
				},
				lualine_x = {
					{
						"diagnostics",
						symbols = {
							error = icons.error,
							warn = icons.warn,
							info = icons.info,
							hint = icons.hint,
						},
					},
				},
				lualine_y = { "filetype" },
				lualine_z = {
					function()
						return os.date("%R")
					end,
				},
			},
			tabline = {},
			winbar = {},
			inactive_winbar = {},
			extensions = {},
		},
	},
	{
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		dependencies = "nvim-tree/nvim-web-devicons",
		opts = {
			options = {
				show_buffer_close_icons = false,
				show_close_icon = false,
				always_show_bufferline = false,
				separator_style = "slant",
				sort_by = "directory",
				offsets = {
					{
						filetype = "NvimTree",
						text = "File Explorer",
						highlight = "Directory",
						separator = true, -- use a "true" to enable the default, or set your own character
					},
				},
			},
			highlights = {
				buffer_selected = {
					bold = true,
					italic = false,
				},
			},
		},
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
			dashboard = {
				enabled = true,
				preset = {
					keys = {
						{ icon = "", key = "f", desc = "Find File", action = ":Telescope find_files" },
						{
							icon = "",
							key = "t",
							desc = "Todo List",
							action = ":e ~/Documents/SFU-Coursework/GeneralTodo.md",
						},
						{
							icon = "",
							key = "l",
							desc = "Load Session",
							action = ":SessionManager load_session",
						},
						{
							icon = "󰑓",
							key = "s",
							desc = "Restore Session",
							action = ":SessionManager load_last_session",
						},
						{
							icon = "󰒲",
							key = "L",
							desc = "Lazy",
							action = ":Lazy",
							enabled = package.loaded.lazy ~= nil,
						},
						{ icon = "󰈆", key = "q", desc = "Quit", action = ":qa" },
					},
					header = [[
                                                                    
      ████ ██████           █████      ██                     
     ███████████             █████                             
     █████████ ███████████████████ ███   ███████████   
    █████████  ███    █████████████ █████ ██████████████   
   █████████ ██████████ █████████ █████ █████ ████ █████   
 ███████████ ███    ███ █████████ █████ █████ ████ █████  
██████  █████████████████████ ████ █████ █████ ████ ██████ 
                                                                         ]],
				},
				sections = {
					-- { section = "header" },
					{ section = "keys", gap = 1, padding = 1 },
					-- { section = "startup" },
				},
			},
			indent = { enabled = true },
			picker = { enabled = true }, -- Required for session manager, vimtex, and yanky
			lazygit = { enabled = true },
			quickfile = { enabled = true },
			scroll = { enabled = true },
			statuscolumn = {
				enabled = true,
				folds = {
					open = true, -- show open fold icons
					git_hl = true, -- use Git Signs hl for fold icons
				},
			},
			zen = {
				enabled = true,
				toggles = {
					dim = true,
					diagnostics = false,
					line_number = false,
					relative_number = false,
				},
				win = {
					width = function()
						-- Fetch the actual column count of your terminal window
						local total_cols = vim.o.columns

						-- Adjust 120 based on your monitor's fullscreen column width (check with :lua print(vim.o.columns))
						if total_cols > 180 then
							-- Term is fullscreen or very wide -> Use a static character limit
							return 100
						else
							-- Term is split next to another window (E.g. Zathura) -> Scale to 95% of the terminal width
							return 0.95
						end
					end,
					backdrop = {
						transparent = false,
						blend = 99,
					},
				},
				on_open = function()
					vim.fn.system("tmux set status off")
				end,
				on_close = function()
					vim.fn.system("tmux set status on")
				end,
			},
		},
	},
}
