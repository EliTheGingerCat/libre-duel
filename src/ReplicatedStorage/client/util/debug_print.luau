local UserInputService = game:GetService("UserInputService")

const keybinds = require(script.Parent.keybinds)

local debug_enabled = true

const function debug_print(...: any): ()
	if debug_enabled then
		local source = debug.info(2, "s")
		print(source, ...)
	end
end

const function on_input_began(input: InputObject): ()
	if input.KeyCode == keybinds.debug_local.keyboard_mouse then
		debug_enabled = not debug_enabled

		if debug_enabled then
			print("Enabled debug printing.")
		else
			print("Disabled debug printing.")
		end
	end
end

UserInputService.InputBegan:Connect(on_input_began)

return debug_print
