local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local React = require(ReplicatedStorage.Packages.react)
const keybinds = require(ReplicatedStorage.client.util.keybinds)

local use_effect = React.useEffect
local use_state = React.useState

const function use_if_action_held(action: keyof<typeof(keybinds)>): boolean
	local held, set_held = use_state(false)

	-- only keyboard and controller keys, mouse binds would need UserInputType
	const function is_action_input(input: InputObject): boolean
		const bind = (keybinds :: any)[action]
		return input.KeyCode == bind.keyboard_mouse or input.KeyCode == bind.controller
	end

	const function track_key()
		const function on_input_began(input: InputObject): ()
			if is_action_input(input) then
				set_held(true)
			end
		end

		local connection_began = UserInputService.InputBegan:Connect(on_input_began)

		const function on_input_ended(input: InputObject): ()
			if is_action_input(input) then
				set_held(false)
			end
		end

		local connection_ended = UserInputService.InputEnded:Connect(on_input_ended)

		const function destroy()
			connection_began:Disconnect()
			connection_ended:Disconnect()
		end

		return destroy
	end
	use_effect(track_key, {}) -- Zero dependencies since `key` is constant.

	return held :: boolean
end

return use_if_action_held
