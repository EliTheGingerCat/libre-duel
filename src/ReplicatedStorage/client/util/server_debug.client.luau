local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

const keybinds = require(script.Parent.keybinds)
const zap_client_network = require(ReplicatedStorage.client.network.zap_client_network)

const function on_input_began(input: InputObject): ()
	if input.KeyCode == keybinds.debug_server.keyboard_mouse then
		zap_client_network.debug_server.fire()
	end
end

UserInputService.InputBegan:Connect(on_input_began)
