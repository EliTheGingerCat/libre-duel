const ReplicatedStorage = game:GetService("ReplicatedStorage")
const UserInputService = game:GetService("UserInputService")

const third_person_util = require(script.Parent.camera_perspective_util)
const keybinds = require(ReplicatedStorage.client.util.keybinds)

const function on_input_began(input: InputObject, game_processed: boolean): ()
	if game_processed then
		return
	end

	if
		not (
			input.KeyCode == keybinds.change_camera_perspective.keyboard_mouse
			or input.KeyCode == keybinds.change_camera_perspective.controller
		)
	then
		return
	end

	third_person_util.cycle()
end

UserInputService.InputBegan:Connect(on_input_began)
