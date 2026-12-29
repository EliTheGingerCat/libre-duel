const ReplicatedStorage = game:GetService("ReplicatedStorage")

const keybinds = require(ReplicatedStorage.client.util.keybinds)
const controller_glyph_types = require(script.Parent.controller_glyph_types)

type controller_glyph_context = controller_glyph_types.controller_glyph_context
type controller_glyph_row = controller_glyph_types.controller_glyph_row

-- top to bottom, the most situational rows first so the always-there ones stay put against the bottom edge
const function get_controller_glyph_rows(context: controller_glyph_context): { controller_glyph_row }
	if context.menu == "closable" then
		return { { label = "Close", key_codes = { keybinds.menu_close.controller } } }
	elseif context.menu == "other" then
		return {}
	end

	const rows: { controller_glyph_row } = {}
	if context.play_available then
		table.insert(rows, { label = "Play", key_codes = { keybinds.play.controller } })
	end
	if context.attack_label ~= nil then
		table.insert(rows, { label = context.attack_label, key_codes = { keybinds.tool_attack.controller } })
	end
	if context.use_label ~= nil then
		table.insert(rows, { label = context.use_label, key_codes = { keybinds.tool_use.controller } })
	end
	if context.sneak_relevant then
		table.insert(rows, { label = "Sneak", key_codes = { keybinds.player_sneak.controller } })
	end
	if context.hotbar_relevant then
		table.insert(
			rows,
			{ label = "Hotbar", key_codes = { keybinds.slot_previous.controller, keybinds.slot_next.controller } }
		)
	end
	table.insert(rows, { label = "Inventory", key_codes = { keybinds.inventory.controller } })
	return rows
end

return get_controller_glyph_rows
