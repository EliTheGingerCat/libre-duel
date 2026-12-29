type input = Enum.KeyCode | Enum.UserInputType
type bind = { keyboard_mouse: input?, controller: Enum.KeyCode? }

type keybinds = {
	change_camera_perspective: bind,
	components_showcase: bind,
	debug_local: bind,
	debug_server: bind,
	guild_menu_preview: bind,
	hud_editor: bind,
	inventory: bind,
	menu_close: bind,
	play: bind,
	player_profile_preview: bind,
	player_sneak: bind,
	slot: { [number]: bind },
	slot_next: bind,
	slot_previous: bind,
	tablist: bind,
	toggle_mouse_lock: bind,
	tool_attack: bind,
	tool_switch: bind,
	tool_use: bind,
}

local keybinds: keybinds = {
	change_camera_perspective = { keyboard_mouse = Enum.KeyCode.R, controller = Enum.KeyCode.Thumbstick2Down },
	components_showcase = { keyboard_mouse = Enum.KeyCode.C },
	debug_local = { keyboard_mouse = Enum.KeyCode.P },
	debug_server = { keyboard_mouse = Enum.KeyCode.M },
	guild_menu_preview = { keyboard_mouse = Enum.KeyCode.G },
	hud_editor = { keyboard_mouse = Enum.KeyCode.RightShift },
	inventory = { keyboard_mouse = Enum.KeyCode.E, controller = Enum.KeyCode.ButtonY },
	menu_close = { controller = Enum.KeyCode.ButtonB },
	play = { controller = Enum.KeyCode.DPadUp },
	player_profile_preview = { keyboard_mouse = Enum.KeyCode.J },
	player_sneak = { keyboard_mouse = Enum.KeyCode.LeftShift, controller = Enum.KeyCode.ButtonB },
	slot = {
		[1] = { keyboard_mouse = Enum.KeyCode.One },
		[2] = { keyboard_mouse = Enum.KeyCode.Two },
		[3] = { keyboard_mouse = Enum.KeyCode.Three },
		[4] = { keyboard_mouse = Enum.KeyCode.Four },
		[5] = { keyboard_mouse = Enum.KeyCode.Five },
		[6] = { keyboard_mouse = Enum.KeyCode.Six },
		[7] = { keyboard_mouse = Enum.KeyCode.Seven },
		[8] = { keyboard_mouse = Enum.KeyCode.Eight },
		[9] = { keyboard_mouse = Enum.KeyCode.Nine },
	},
	slot_next = { controller = Enum.KeyCode.ButtonR1 },
	slot_previous = { controller = Enum.KeyCode.ButtonL1 },
	tablist = { keyboard_mouse = Enum.KeyCode.Tab, controller = Enum.KeyCode.ButtonX },
	toggle_mouse_lock = { keyboard_mouse = Enum.KeyCode.LeftControl },
	tool_attack = { keyboard_mouse = Enum.UserInputType.MouseButton1, controller = Enum.KeyCode.ButtonR2 },
	tool_switch = { keyboard_mouse = Enum.KeyCode.E },
	tool_use = { keyboard_mouse = Enum.UserInputType.MouseButton2, controller = Enum.KeyCode.ButtonL2 },
}

return keybinds
