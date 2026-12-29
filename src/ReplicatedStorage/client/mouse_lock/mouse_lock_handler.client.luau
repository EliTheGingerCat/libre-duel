const ReplicatedStorage = game:GetService("ReplicatedStorage")
const UserInputService = game:GetService("UserInputService")
const keybinds = require(ReplicatedStorage.client.util.keybinds)
const mouse_lock_util = require(script.Parent.mouse_lock_util)

-- set it to locked by default on game join
mouse_lock_util.set(true)

const function on_input(input: InputObject, game_processed: boolean): ()
	if game_processed then
		return nil
	end
	if input.KeyCode ~= keybinds.toggle_mouse_lock.keyboard_mouse then
		return nil
	end

	mouse_lock_util.set(not mouse_lock_util.get())
end

UserInputService.InputBegan:Connect(on_input)
