const ReplicatedStorage = game:GetService("ReplicatedStorage")
const UserInputService = game:GetService("UserInputService")

const third_person_util = require(script.Parent.camera_perspective_util)
const keybinds = require(ReplicatedStorage.client.util.keybinds)
const gamepad_keybinds = require(ReplicatedStorage.client.util.gamepad_keybinds)

const function on_input_began(input: InputObject, game_processed: boolean): ()
	if game_processed then
		return
	end

	if
		not (
			input.KeyCode == keybinds.change_camera_perspective
			or input.KeyCode == gamepad_keybinds.change_camera_perspective
		)
	then
		return
	end

	third_person_util.cycle()
end

UserInputService.InputBegan:Connect(on_input_began)
