--!strict

const ContextActionService = game:GetService("ContextActionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
const UserInputService = game:GetService("UserInputService")

const COLOURS = require(ReplicatedStorage.shared.ui.COLOURS)
const FONTS = require(ReplicatedStorage.shared.ui.FONTS)
local React = require(ReplicatedStorage.Packages.react)

const ACTION_NAME = "character_input_listener"

const function character_input(props: {
	description_text: string?,
	placeholder_character: string?,
	layout_order: number?,
	on_changed: (Enum.KeyCode?) -> (),
})
	const listening, set_listening = React.useState(false)
	const character, change_character = React.useState(props.placeholder_character or "")

	const function toggle_listening(): ()
		set_listening(not listening)
	end

	React.useEffect(function()
		const function on_input_began(
			_: string, -- the blanked out is the action name (Useless here)
			state: Enum.UserInputState,
			input: InputObject
		): Enum.ContextActionResult
			if not listening or not (state == Enum.UserInputState.Begin) then
				return
			end
			props.on_changed(input.KeyCode)
			change_character(tostring(input.KeyCode))
			set_listening(false)
			return Enum.ContextActionResult.Sink
		end

		if listening then
			change_character("...")
		end
		-- this is used over UIS because UIS can't act like a "sink" for inputs
		ContextActionService:BindActionAtPriority(
			ACTION_NAME,
			on_input_began,
			false,
			Enum.ContextActionPriority.High.Value + 1,
			Enum.UserInputType.Keyboard,
			Enum.UserInputType.Gamepad1
		)

		return function()
			ContextActionService:UnbindAction(ACTION_NAME)
		end
	end, { listening })

	return React.createElement("Frame", {
		LayoutOrder = props.layout_order,
		Size = UDim2.new(1, 0, 0, 48),
		BackgroundColor3 = COLOURS.surface,
		BackgroundTransparency = 0.5,
	}, {
		corner = React.createElement("UICorner", {
			Name = "corner",
			CornerRadius = UDim.new(0, 16),
		}),
		padding = React.createElement("UIPadding", {
			Name = "padding",
			PaddingTop = UDim.new(0, 8),
			PaddingBottom = UDim.new(0, 8),
			PaddingLeft = UDim.new(0, 8),
			PaddingRight = UDim.new(0, 8),
		}),
		layout = React.createElement("UIListLayout", {
			Name = "layout",
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
		text = React.createElement("TextLabel", {
			LayoutOrder = 1,
			Name = "text",
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1, 1, 1),
			FontFace = FONTS.regular,
			TextSize = 32,
			Text = props.description_text,
			Size = UDim2.fromScale(0, 1),
			AutomaticSize = Enum.AutomaticSize.X,
		}),
		input = React.createElement("TextButton", {
			LayoutOrder = 2,
			Name = "input",
			BackgroundTransparency = 0.5,
			BackgroundColor3 = COLOURS.surface,
			Position = UDim2.fromOffset(20, 0),
			Size = UDim2.new(0, 64, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			FontFace = FONTS.regular,
			TextColor3 = Color3.new(1, 1, 1),
			TextSize = 32,
			TextXAlignment = Enum.TextXAlignment.Center,
			Text = (tostring(character) or tostring(props.placeholder_character))
				:gsub("Enum.KeyCode.", "")
				:gsub("Enum.UserInputType.", "") or "",
			[React.Event.Activated] = toggle_listening,
		}, {
			corner = React.createElement("UICorner", {
				Name = "corner",
				CornerRadius = UDim.new(0, 8),
			}),
			padding = React.createElement("UIPadding", {
				Name = "padding",
				PaddingLeft = UDim.new(0, 8),
				PaddingRight = UDim.new(0, 8),
			}),
		}),
	})
end

return character_input
