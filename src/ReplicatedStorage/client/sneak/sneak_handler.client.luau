local UserInputService = game:GetService("UserInputService")

const GAMEPAD_KEYBINDS = require(script.Parent.Parent.util.GAMEPAD_KEYBINDS)
const KEYBINDS = require(script.Parent.Parent.util.KEYBINDS)
local sneak_util = require(script.Parent.sneak_util)

const function on_input_began(input: InputObject, gameProcessed: boolean)
	if gameProcessed then
		return
	end

	if input.KeyCode == KEYBINDS.player_sneak or input.KeyCode == GAMEPAD_KEYBINDS.player_sneak then
		sneak_util.set_player_sneak(true)
	end
end

const function on_input_ended(input: InputObject, gameProcessed: boolean)
	if gameProcessed then
		return
	end

	if input.KeyCode == KEYBINDS.player_sneak or input.KeyCode == GAMEPAD_KEYBINDS.player_sneak then
		sneak_util.set_player_sneak(false)
	end
end

UserInputService.InputBegan:Connect(on_input_began)
UserInputService.InputEnded:Connect(on_input_ended)
