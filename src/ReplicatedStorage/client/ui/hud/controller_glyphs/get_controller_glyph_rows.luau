const ReplicatedStorage = game:GetService("ReplicatedStorage")

const gamepad_keybinds = require(ReplicatedStorage.client.util.gamepad_keybinds)
const controller_glyph_types = require(script.Parent.controller_glyph_types)

type controller_glyph_context = controller_glyph_types.controller_glyph_context
type controller_glyph_row = controller_glyph_types.controller_glyph_row

-- top to bottom, the most situational rows first so the always-there ones stay put against the bottom edge
const function get_controller_glyph_rows(context: controller_glyph_context): { controller_glyph_row }
	if context.menu == "closable" then
		return { { label = "Close", key_codes = { gamepad_keybinds.menu_close } } }
	elseif context.menu == "other" then
		return {}
	end

	const rows: { controller_glyph_row } = {}
	if context.play_available then
		table.insert(rows, { label = "Play", key_codes = { gamepad_keybinds.play } })
	end
	if context.attack_label ~= nil then
		table.insert(rows, { label = context.attack_label, key_codes = { gamepad_keybinds.tool_attack } })
	end
	if context.use_label ~= nil then
		table.insert(rows, { label = context.use_label, key_codes = { gamepad_keybinds.tool_use } })
	end
	if context.sneak_relevant then
		table.insert(rows, { label = "Sneak", key_codes = { gamepad_keybinds.player_sneak } })
	end
	if context.hotbar_relevant then
		table.insert(
			rows,
			{ label = "Hotbar", key_codes = { gamepad_keybinds.slot_previous, gamepad_keybinds.slot_next } }
		)
	end
	table.insert(rows, { label = "Inventory", key_codes = { gamepad_keybinds.inventory } })
	return rows
end

return get_controller_glyph_rows
