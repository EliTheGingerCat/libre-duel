local UserInputService = game:GetService("UserInputService")

const keybinds = require(script.Parent.Parent.util.keybinds)
local sneak_util = require(script.Parent.sneak_util)

const function on_input_began(input: InputObject, gameProcessed: boolean)
	if gameProcessed then
		return
	end

	if input.KeyCode == keybinds.player_sneak.keyboard_mouse or input.KeyCode == keybinds.player_sneak.controller then
		sneak_util.set_player_sneak(true)
	end
end

const function on_input_ended(input: InputObject, gameProcessed: boolean)
	if gameProcessed then
		return
	end

	if input.KeyCode == keybinds.player_sneak.keyboard_mouse or input.KeyCode == keybinds.player_sneak.controller then
		sneak_util.set_player_sneak(false)
	end
end

UserInputService.InputBegan:Connect(on_input_began)
UserInputService.InputEnded:Connect(on_input_ended)
