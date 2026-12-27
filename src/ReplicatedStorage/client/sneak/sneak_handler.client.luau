local UserInputService = game:GetService("UserInputService")

const gamepad_keybinds = require(script.Parent.Parent.util.gamepad_keybinds)
const keybinds = require(script.Parent.Parent.util.keybinds)
local sneak_util = require(script.Parent.sneak_util)

const function on_input_began(input: InputObject, gameProcessed: boolean)
	if gameProcessed then
		return
	end

	if input.KeyCode == keybinds.player_sneak or input.KeyCode == gamepad_keybinds.player_sneak then
		sneak_util.set_player_sneak(true)
	end
end

const function on_input_ended(input: InputObject, gameProcessed: boolean)
	if gameProcessed then
		return
	end

	if input.KeyCode == keybinds.player_sneak or input.KeyCode == gamepad_keybinds.player_sneak then
		sneak_util.set_player_sneak(false)
	end
end

UserInputService.InputBegan:Connect(on_input_began)
UserInputService.InputEnded:Connect(on_input_ended)
