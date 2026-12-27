local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

const gamepad_keybinds = require(script.Parent.gamepad_keybinds)
const keybinds = require(script.Parent.keybinds)
const zap_client_network = require(ReplicatedStorage.client.network.zap_client_network)

type click_type = "attack" | "use"

const CLICK_TYPES: { [Enum.UserInputType]: click_type } = {
	[keybinds.tool_attack] = "attack",
	[keybinds.tool_use] = "use",
}

-- trigger pulls count towards the server's cps check like a mouse click would
const GAMEPAD_CLICK_TYPES: { [Enum.KeyCode]: click_type } = {
	[gamepad_keybinds.tool_attack] = "attack",
	[gamepad_keybinds.tool_use] = "use",
}

const function on_input_began(input: InputObject): ()
	const click_type: click_type? = CLICK_TYPES[input.UserInputType] or GAMEPAD_CLICK_TYPES[input.KeyCode]
	if click_type ~= nil then
		zap_client_network.mouse_click.fire(click_type)
	end
end

UserInputService.InputBegan:Connect(on_input_began)
