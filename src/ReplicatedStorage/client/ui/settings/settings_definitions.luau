const ReplicatedStorage = game:GetService("ReplicatedStorage")
const keybinds = require(ReplicatedStorage.client.util.keybinds)
const snake_to_pascal_with_spaces = require(ReplicatedStorage.client.util.snake_to_pascal_with_spaces)
local editor_state = require(script.Parent.Parent.hud.editor.editor_state)
local settings_registry = require(script.Parent.settings_registry)

const function open_hud_editor(): ()
	editor_state.request_enabled(true)
end

const function settings_definitions(): ()
	settings_registry.register_category({
		id = "interface",
		text = "Interface",
		icon = "rbxassetid://75711772548687",
	})
	settings_registry.register_category({
		id = "privacy",
		text = "Privacy",
		icon = "rbxassetid://80524814855827",
	})
	settings_registry.register_category({
		id = "controls",
		text = "Controls",
		icon = "rbxassetid://80524814855827",
	})
	settings_registry.register_category({
		id = "visuals",
		text = "Visuals",
		icon = "rbxassetid://121337450209631",
	})
	settings_registry.register_category({
		id = "about",
		text = "About",
		icon = "rbxassetid://126734453814705",
		bottom = true,
	})
	const entries: { settings_registry.entry } = {
		{
			category = "interface",
			id = "hud_editor",
			kind = "big_button",
			icon = "rbxassetid://115802146437284",
			text = 'Enter HUD editor\n<font color="rgb(180,180,180)" size="18">Rearrange or insert HUD elements</font>',
			on_activated = open_hud_editor,
		},
		{
			category = "interface",
			id = "ui_animation_scale",
			kind = "slider",
			text = "UI animation scale",
			default = 100,
			minimum = 0,
			maximum = 400,
			step = 10,
			suffix = "%",
		},
	}

	-- the empty strings are defined later, i just don't wanna anger the type checker
	const keybind_entry: settings_registry.entry = {
		category = "controls",
		id = "",
		kind = "character",
		text = "",
		default = "",
		on_activated = function() end,
	}

	for keybind, bind in keybinds do
		-- slot is an array of hotbar binds, so it has no single keyboard key to rebind here
		if keybind == "slot" then
			continue
		end
		const keyboard_mouse = bind.keyboard_mouse
		if typeof(keyboard_mouse) ~= "EnumItem" or keyboard_mouse.EnumType ~= Enum.KeyCode then
			continue
		end

		const template = table.clone(keybind_entry)

		template.id = "keybind_" .. tostring(keybind)
		template.text = snake_to_pascal_with_spaces(keybind)
		template.default = keyboard_mouse
		const function set_keyboard_mouse(new_bind: Enum.KeyCode): ()
			bind.keyboard_mouse = new_bind
		end
		template.on_changed = set_keyboard_mouse
		settings_registry.register(template)
	end

	for _, entry in entries do
		settings_registry.register(entry)
	end
end

return settings_definitions
