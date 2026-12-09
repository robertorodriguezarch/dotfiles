-- Migrated from hyprland.conf for Hyprland 0.56.2.
-- Keep your original .conf until you have tested this file.

-- MONITORS
local external_monitor = "desc:AOC Q27G3XMN 1APQ9JA002594"

hl.monitor({
	output = external_monitor,
	mode = "2560x1440@180",
	position = "0x0",
	scale = 1,
})

hl.monitor({
	output = "desc:Lenovo Group Limited 0x41B5",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

hl.workspace_rule({
	workspace = "1",
	monitor = external_monitor,
})

-- Disable ThinkPad screen when lid closes
hl.bind("switch:on:Lid Switch", function()
	hl.monitor({
		output = "eDP-1",
		disabled = true,
	})
end, { locked = true })

-- Enable ThinkPad screen when lid opens
hl.bind("switch:off:Lid Switch", function()
	hl.monitor({
		output = "eDP-1",
		disabled = false,
		mode = "preferred",
		position = "auto",
		scale = "1",
	})
end, { locked = true })

-- PROGRAMS
local browser = "firefox"
local terminal = "kitty"
local fileManager = "yazi"
local menu = "wofi --show drun"

-- AUTOSTART (only at session start, not on reload)
hl.on("hyprland.start", function()
	hl.exec_cmd("~/.local/bin/auto-touchpad.sh")
	hl.exec_cmd("waybar")
	hl.exec_cmd("swaync")
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd(browser)
	hl.exec_cmd("hyprctl dispatch workspace 1")
	hl.exec_cmd("kanshi")
	hl.exec_cmd("hyprsunset")
end)

-- ENVIRONMENT
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- LOOK AND FEEL
hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 1,
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",
	},
	render = { direct_scanout = 0 },
	decoration = {
		rounding = 0,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = { enabled = false, range = 4, render_power = 3, color = "rgba(1a1a1aee)" },
		blur = { enabled = false, size = 3, passes = 1, vibrancy = 0.1696 },
	},
	animations = { enabled = false },
	master = { new_status = "master" },
	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = true,
		middle_click_paste = false,
		disable_splash_rendering = true,
		vrr = 0,
	},
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_rules = "",
		repeat_rate = 40,
		repeat_delay = 250,
		follow_mouse = 1,
		sensitivity = 1.0,
		numlock_by_default = true,
		touchpad = { natural_scroll = false, disable_while_typing = true },
	},
})

-- Original custom curves/animation settings retained even though animations are off.
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
for _, spec in ipairs({
	{ "global", 10, "default" },
	{ "border", 5.39, "easeOutQuint" },
	{ "windows", 4.79, "easeOutQuint" },
	{ "windowsIn", 4.1, "easeOutQuint", "popin 87%" },
	{ "windowsOut", 1.49, "linear", "popin 87%" },
	{ "fadeIn", 1.73, "almostLinear" },
	{ "fadeOut", 1.46, "almostLinear" },
	{ "fade", 3.03, "quick" },
	{ "layers", 3.81, "easeOutQuint" },
	{ "layersIn", 4, "easeOutQuint", "fade" },
	{ "layersOut", 1.5, "linear", "fade" },
	{ "fadeLayersIn", 1.79, "almostLinear" },
	{ "fadeLayersOut", 1.39, "almostLinear" },
	{ "workspaces", 1.94, "almostLinear", "fade" },
	{ "workspacesIn", 1.21, "almostLinear", "fade" },
	{ "workspacesOut", 1.94, "almostLinear", "fade" },
}) do
	hl.animation({ leaf = spec[1], enabled = true, speed = spec[2], bezier = spec[3], style = spec[4] })
end

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.device({ name = "logitech-g502-hero-gaming-mouse", accel_profile = "custom 1.0 0.0 1.25", scroll_factor = 1.5 })

-- KEYBINDINGS
local mod = "ALT"
local function bind(key, action, flags)
	hl.bind(key, action, flags)
end
bind(mod .. " + F", hl.dsp.exec_cmd(browser))
bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
bind(mod .. " + X", hl.dsp.window.close())
bind(mod .. " + M", hl.dsp.exit())

-- Yazi is terminal-based: run it inside Kitty.
bind("CTRL + SHIFT + F", hl.dsp.exec_cmd(terminal .. " -e " .. fileManager))
bind(mod .. " + P", hl.dsp.window.float({ action = "toggle" }))
bind(mod .. " + SPACE", hl.dsp.exec_cmd(menu))
bind("SUPER + U", hl.dsp.exec_cmd("killall -SIGUSR1 waybar"))
bind(mod .. " + C", hl.dsp.window.center())

for _, s in ipairs({
	{ "L", 100, 0 },
	{ "H", -100, 0 },
	{ "K", 0, -100 },
	{ "J", 0, 100 },
}) do
	bind(
		mod .. " + SHIFT + " .. s[1],
		hl.dsp.window.resize({ x = s[2], y = s[3], relative = true }),
		{ repeating = true }
	)
end
for _, s in ipairs({
	{ "H", "l" },
	{ "L", "r" },
	{ "K", "u" },
	{ "J", "d" },
}) do
	bind("SUPER + SHIFT + " .. s[1], hl.dsp.window.move({ direction = s[2] }))
end

bind(mod .. " + W", hl.dsp.exec_cmd("hyprshot -m window"))
bind(mod .. " + R", hl.dsp.exec_cmd("hyprshot -m region"))
bind("CTRL + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

for _, s in ipairs({
	{ "H", "l" },
	{ "L", "r" },
	{ "K", "u" },
	{ "J", "d" },
}) do
	bind(mod .. " + " .. s[1], hl.dsp.focus({ direction = s[2] }))
end

for i = 1, 10 do
	local key = tostring(i % 10)
	bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Workspace cycling and mouse movement: preserve original direction.
bind(mod .. " + TAB", hl.dsp.focus({ workspace = "e+1" }))
bind(mod .. " + SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))
bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Multimedia
bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"))
bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"))
bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"))
bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })
bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- WINDOW RULES
hl.window_rule({
	name = "windowrule-1",
	match = { class = ".*" },
	suppress_event = "maximize",
})
hl.window_rule({
	name = "windowrule-2",
	match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
	no_focus = true,
})

-- Screen magnification
local function zoom_screen(amount)
	local current = hl.get_config("cursor.zoom_factor") or 1.0
	local target = math.max(1.0, math.min(3.0, current + amount))

	hl.config({
		cursor = {
			zoom_factor = target,
		},
	})
end

-- Zoom in
hl.bind(mod .. " + mouse_up", function()
	zoom_screen(0.50)
end, { repeating = false })

-- Zoom out
hl.bind(mod .. " + mouse_down", function()
	zoom_screen(-0.50)
end, { repeating = false })

-- NIGHT LIGHT
hl.bind("F7", hl.dsp.exec_cmd("hyprctl hyprsunset temperature 6500"), { repeating = false })

hl.bind("F8", hl.dsp.exec_cmd("hyprctl hyprsunset temperature -500"), { repeating = false })

hl.bind("F9", hl.dsp.exec_cmd("hyprctl hyprsunset temperature +500"), { repeating = false })
