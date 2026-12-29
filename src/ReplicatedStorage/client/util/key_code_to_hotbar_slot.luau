const keybinds = require(script.Parent.keybinds)

-- keybinds.slot is an array of binds, so it can't be flipped like a flat table to get key to slot
const key_code_to_hotbar_slot: { [Enum.KeyCode]: number } = {}
for slot, slot_bind in keybinds.slot do
	key_code_to_hotbar_slot[slot_bind.keyboard_mouse] = slot
end

return key_code_to_hotbar_slot
