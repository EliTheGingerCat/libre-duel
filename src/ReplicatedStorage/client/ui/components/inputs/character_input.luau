--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
const UserInputService = game:GetService("UserInputService")

const COLOURS = require(ReplicatedStorage.shared.ui.COLOURS)
const FONTS = require(ReplicatedStorage.shared.ui.FONTS)
local React = require(ReplicatedStorage.Packages.react)

const function character_input(props: {
	description_text: string?,
	placeholder_character: string?,
	layout_order: number?,
	on_changed: ((Enum.KeyCode?) -> ()),
})
	const listening, set_listening = React.useState(false)
	const character, change_character = React.useState(props.placeholder_character or "")

	const function toggle_listening(): ()
		set_listening(not listening)
	end

	React.useEffect(function()
		const function on_input_began(input: InputObject, game_processed: boolean)
			if game_processed or not listening then
				return
			end

			props.on_changed(input.KeyCode)
			change_character(tostring(input.KeyCode))
		end

		const connection = UserInputService.InputBegan:Connect(on_input_began)

		return function()
			connection:Disconnect()
		end
	end, { listening })

	return React.createElement("Frame", {
		LayoutOrder = props.layout_order,
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = COLOURS.surface,
		BackgroundTransparency = 0.5,
	}, {
		layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
		}),
		text = React.createElement("TextLabel", {
			Name = "text",
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1, 1, 1),
			FontFace = FONTS.regular,
			TextSize = 24,
		}),
		input = React.createElement("TextButton", {
			Name = "input",
			BackgroundTransparency = 0.5,
			BackgroundColor = Color3.fromRGB(17, 17, 17),
			Position = UDim2.fromOffset(20, 0),
			Size = UDim2.new(0, 32, 1, 0),
			FontFace = FONTS.regular,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 28,
			Text = character or props.placeholder_character or "",
			TextXAlignment = Enum.TextXAlignment.Left,
			[React.Event.Activated] = toggle_listening,
		}),
	})
end

return character_input
