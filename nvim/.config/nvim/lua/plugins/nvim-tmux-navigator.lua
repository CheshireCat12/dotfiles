-- Move between nvim splits and tmux panes with the same keys.
-- The tmux side is the christoomey/vim-tmux-navigator plugin in tmux.conf.
return {
	"christoomey/vim-tmux-navigator",
	cmd = {
		"TmuxNavigateLeft",
		"TmuxNavigateDown",
		"TmuxNavigateUp",
		"TmuxNavigateRight",
		"TmuxNavigatePrevious",
	},
	keys = {
		{ "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Focus left window/pane" },
		{ "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Focus lower window/pane" },
		{ "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Focus upper window/pane" },
		{ "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Focus right window/pane" },
	},
}
