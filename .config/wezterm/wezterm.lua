-- Pull in the wezterm API
local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- One Dark color scheme
config.colors = {
	foreground = "#ABB2BF", -- Light Gray
	background = "#282C34", -- Dark Gray (Background)
	cursor_bg = "#FFFFFF", -- White (Cursor)
	cursor_border = "#FFFFFF",
	cursor_fg = "#282C34",
	selection_bg = "#56B6C2", -- Cyan (Selection)
	selection_fg = "#282C34",
	-- Normal ANSI Colors
	ansi = {
		"#282C34", -- Black
		"#E06C75", -- Red
		"#98C379", -- Green
		"#E5C07B", -- Yellow
		"#61AFEF", -- Blue
		"#C678DD", -- Magenta
		"#57EAEA", -- Cyan
		"#ABB2BF", -- White
	},
	-- Bright ANSI Colors
	brights = {
		"#5C6370", -- Bright Black (Grayish)
		"#E06C75", -- Bright Red
		"#98C379", -- Bright Green
		"#E5C07B", -- Bright Yellow
		"#61AFEF", -- Bright Blue
		"#C678DD", -- Bright Magenta
		"#57F5F5", -- Bright Cyan
		"#FFFFFF", -- Bright White
	},
}
-- Font settings
config.font = wezterm.font("Lilex Nerd Font", { weight = "Medium" })
config.font_size = 11.5
config.line_height = 1.1
config.cell_width = 0.9

-- Window sidze
config.initial_cols = 140
config.initial_rows = 40

-- Padding
config.window_padding = {
	left = 2,
	right = 2,
	top = 2,
	bottom = 2,
}

-- Tab bar settings
config.enable_tab_bar = false
config.default_cursor_style = "SteadyBlock"

config.keys = {
	{
		key = "LeftArrow",
		mods = "OPT",
		action = wezterm.action({ SendString = "\x1bb" }),
	},
	{
		key = "RightArrow",
		mods = "OPT",
		action = wezterm.action({ SendString = "\x1bf" }),
	},
	{
		key = "LeftArrow",
		mods = "CMD",
		action = wezterm.action({ SendString = "\x1bOH" }),
	},
	{
		key = "RightArrow",
		mods = "CMD",
		action = wezterm.action({ SendString = "\x1bOF" }),
	},
}

return config
