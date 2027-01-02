-- CTRL l spell correction keymap (From Gilles Castel's setup)
vim.keymap.set("i", "<C-h>", "<c-g>u<Esc>[s1z=`]a<c-g>u", { noremap = true })
vim.keymap.set("i", "<C-l>", "<c-g>u<Esc>]s1z=`]a<c-g>u", { noremap = true })

-- CTRL arrows for window resizing
vim.keymap.set("n", "<C-Up>", "<cmd>resize +5<CR>")
vim.keymap.set("n", "<C-Down>", "<cmd>resize -5<CR>")
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +5<CR>")
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -5<CR>")

return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "modern",
		},
		config = function(_, opts)
			local wk = require("which-key")
			wk.setup(opts)

			wk.add({

				-- SINGLE KEY --

				{ "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle NvimTree" },
				{ "<leader>q", "<cmd>wa! | qa!<CR>", desc = "Quit", mode = "n" },
				{
					"<leader>z",
					function()
						Snacks.zen()
					end,
					desc = "Toggle Zen Mode",
					mode = "n",
				},

				-- FIND GROUP --

				{ "<leader>f", group = "Find", mode = "n" },
				{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "File" },
				{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffer" },
				{ "<leader>fz", "<cmd>Telescope bibtex<cr>", desc = "Zotero Citations" },
				{ "<leader>fl", "<cmd>Telescope resume<cr>", desc = "Last Search" },
				{ "<leader>fg", "<cmd>Telescope git_commits<cr>", desc = "Git History" },
				{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
				{ "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
				{ "<leader>fy", "<cmd>YankyRingHistory<cr>", desc = "Yank History" },
				{ "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics", mode = "n" },
				{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent File", mode = "n" },
				{ "<leader>fu", "<cmd>lua require('telescope').extensions.undo.undo()<cr>", desc = "Undo", mode = "n" },
				{ "<leader>fm", "<cmd>Telescope man_pages<cr>", desc = "Man Pages", mode = "n" },
				{
					"<leader>fc",
					"<cmd>Telescope find_files cwd=~/.config/nvim<cr>",
					desc = "Config File",
					mode = "n",
				},
				{ "<leader>ft", "<cmd>Telescope live_grep<cr>", desc = "Text", mode = "n" },
				{ "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Symbols", mode = "n" },
				{ "<leader>fT", "<cmd>TodoTelescope<cr>", desc = "Todos", mode = "n" },

				-- GIT GROUP --

				{ "<leader>g", group = "Git" },
				{ "<leader>gg", "<cmd>lua Snacks.lazygit()<cr>", desc = "LazyGit" },
				{ "<leader>gb", "<cmd>Telescope git_branches<CR>", desc = "Branches" },
				{ "<leader>gc", "<cmd>Telescope git_commits<CR>", desc = "Commits" },
				{ "<leader>gs", "<cmd>Telescope git_status<CR>", desc = "Status" },
				{ "<leader>gk", "<cmd>Gitsigns prev_hunk<CR>", desc = "Prev Hunk", icon = "󰮲" },
				{ "<leader>gj", "<cmd>Gitsigns next_hunk<CR>", desc = "Next Hunk", icon = "󰮰" },
				{ "<leader>gl", "<cmd>Gitsigns blame_line<CR>", desc = "Line Blame", icon = "󰊢" },
				{ "<leader>gp", "<cmd>Gitsigns preview_hunk<CR>", desc = "Preview Hunk", icon = "󰆈" },
				{ "<leader>gw", "<cmd>Gitsigns toggle_word_diff<CR>", desc = "Toggle Word Diff" },

				-- LSP GROUP --

				{ "<leader>l", group = "LSP", icon = "󰅴" },
				{ "<leader>lm", "<cmd>Mason<cr>", desc = "Open Mason", mode = "n" },
				{ "<leader>lu", "<cmd>MasonUpdate<cr>", desc = "Mason Update", mode = "n" },
				{ "<leader>ll", "<cmd>MasonLog<cr>", desc = "Mason Log", mode = "n" },

				-- BUFFER GROUP

				{ "<leader>b", group = "Buffer" },
				{ "<leader>bd", "<cmd>bdelete<cr>", desc = "Delete Buffer", mode = "n" },
				{ "<leader>bn", "<cmd>BufferLineMoveNext<cr>", desc = "Move Buffer Right", mode = "n" },
				{ "<leader>bp", "<cmd>BufferLineMovePrev<cr>", desc = "Move Buffer Left", mode = "n" },
				{ "<leader>bP", "<cmd>BufferLineTogglePin<cr>", desc = "Pin Buffer", mode = "n" },
				{ "<leader>bf", "<cmd>BufferLinePick<cr>", desc = "Pick Buffer", mode = "n" },
				{ "<leader>br", "<cmd>BufferLineCloseRight <cr>", desc = "Close Right Buffers", mode = "n" },
				{ "<leader>bl", "<cmd>BufferLineCloseLeft<cr>", desc = "Close Left Buffers", mode = "n" },
				{
					"<leader>bb",
					"<cmd>enew | setlocal buftype=nofile | setlocal bufhidden=wipe | setlocal noswapfile | setlocal filetype=markdown<cr>",
					desc = "Open Scratch Buffer",
					mode = "n",
				},

				{ "<Tab>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer", mode = "n" },
				{ "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous Buffer", mode = "n" },

				{ "<leader>b\\", "<cmd>vsplit<CR>", desc = "Vertical Split", icon = "󰤼" },
				{ "<leader>b-", "<cmd>split<CR>", desc = "Horizontal Split", icon = "󰤼" },
				{ "<leader>bq", "<C-w>q", desc = "Close Window", icon = "" },

				-- TOOLS GROUP
				{ "<leader>t", group = "Tools", icon = "" },
				{ "<leader>ts", "<cmd>set spell!<cr>", desc = "Toggle Spell Check", mode = "n" },
				{ "<leader>tc", "<cmd>CloakToggle<cr>", desc = "Toggle Cloak", mode = "n" },
				{
					"<leader>tf",
					function()
						require("conform").format({
							lsp_fallback = true,
							async = false,
							timeout_ms = 500,
						})
					end,
					desc = "Format",
					mode = "n",
				},
				{
					"<leader>tl",
					function()
						require("lint").try_lint()
					end,
					desc = "Lint",
					mode = "n",
				},
				{ "<leader>tt", "<cmd>InspectTree<CR>", desc = "Inspect Treesitter Tree" },

				-- DIAGNOSTICS GROUP --

				{ "<leader>d", group = "Diagnostics" },
				{ "<leader>dp", "<cmd>Trouble diagnostics toggle<cr>", desc = "Project Diagnostics" },
				{ "<leader>db", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics" },
				{ "<leader>ds", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
				{ "<leader>dq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
				{ "<leader>dd", vim.diagnostic.open_float, desc = "Open diagnostic under cursor" },
				{
					"<leader>dT",
					function()
						local current = vim.diagnostic.config().virtual_text
						vim.diagnostic.config({ virtual_text = not current })
					end,
					desc = "Toggle virtual text",
				},
				{ "<leader>dt", "<cmd>Trouble todo<cr>", desc = "Todos (Trouble)" },

				-- SESSION GROUP --

				{ "<leader>s", group = "Sessions", icon = "󰆔" },
				{ "<leader>sd", "<cmd>SessionManager delete_session<CR>", desc = "Delete", icon = "󰚌" },
				{ "<leader>sl", "<cmd>SessionManager load_session<CR>", desc = "Load", icon = "󰉖" },
				{ "<leader>ss", "<cmd>SessionManager save_current_session<CR>", desc = "Save", icon = "󰆓" },

				-- PANDOC GROUP --

				{ "<leader>p", group = "Pandoc", icon = "󰈙" },
				{
					"<leader>pd",
					"<cmd>!pandoc %:p -o %:p:r.docx --citeproc --bibliography=/home/ericfan/Documents/SFU-Coursework/Zotero.bib<cr>",
					desc = "Docx",
					icon = "",
				},
				{
					"<leader>pm",
					"<cmd>!pandoc %:p -o %:p:r.md --citeproc --bibliography=/home/ericfan/Documents/SFU-Coursework/Zotero.bib<cr>",
					desc = "Markdown",
					icon = "",
				},
				{
					"<leader>pt",
					"<cmd>!pandoc %:p -o %:p:r.tex --citeproc --bibliography=/home/ericfan/Documents/SFU-Coursework/Zotero.bib<cr>",
					desc = "LaTeX",
					icon = "",
				},
				{
					"<leader>pp",
					"<cmd>!pandoc %:p -o %:p:r.pdf --citeproc --bibliography=/home/ericfan/Documents/SFU-Coursework/Zotero.bib<cr>",
					desc = "PDF",
					icon = "󰈦",
				},
			})
		end,
	},
}
