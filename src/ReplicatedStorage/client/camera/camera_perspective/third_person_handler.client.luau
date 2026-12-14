const ReplicatedStorage = game:GetService("ReplicatedStorage")
const UserInputService = game:GetService("UserInputService")

const third_person_util = require(script.Parent.camera_perspective_util)
const KEYBINDS = require(ReplicatedStorage.client.util.KEYBINDS)
const GAMEPAD_KEYBINDS = require(ReplicatedStorage.client.util.GAMEPAD_KEYBINDS)

const function on_input_began(input: InputObject, game_processed: boolean): ()
	if game_processed then
		return
	end

	if
		not (
			input.KeyCode == KEYBINDS.change_camera_perspective
			or input.KeyCode == GAMEPAD_KEYBINDS.change_camera_perspective
		)
	then
		return
	end

	third_person_util.cycle()
end

UserInputService.InputBegan:Connect(on_input_began)
