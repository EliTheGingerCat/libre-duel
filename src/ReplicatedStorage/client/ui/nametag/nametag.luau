local ReplicatedStorage = game:GetService("ReplicatedStorage")

const FONTS = require(ReplicatedStorage.shared.ui.FONTS)
local React = require(ReplicatedStorage.Packages.react)
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)
local shadow = require(script.Parent.Parent.components.decoration.shadow)
const create_badge_elements = require(script.Parent.create_badge_elements)

local create_element = React.createElement

const PADDING_CHARACTER = "  "

const function nametag(props: {
	adornee: BasePart | Attachment,
	extra_text: string,
	name: string,
	colour: Color3,
	badges: { badge_defs.badge_id },
})
	return create_element(
		"BillboardGui",
		{
			Active = true,
			Adornee = props.adornee,
			AlwaysOnTop = true,
			ClipsDescendants = false,
			ExtentsOffsetWorldSpace = Vector3.new(0, 4, 0),
			LightInfluence = 0,
			Name = "Nametag",
			Size = UDim2.fromScale(32, 1.5),
			ZIndexBehavior = "Sibling",
		},
		create_element(
			"Frame",
			{
				AnchorPoint = Vector2.new(0.5, 1),
				AutomaticSize = "X",
				BackgroundColor3 = Color3.fromRGB(0, 0, 0),
				BackgroundTransparency = 0.5,
				BorderSizePixel = 0,
				Name = "container",
				Position = UDim2.fromScale(0.5, 1),
				Size = UDim2.fromScale(0, 0.6),
			},
			create_element(shadow, { ShowBehindParent = false, BlurRadius = UDim.new(0, 8), Transparency = 0.3 }),
			create_element("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
			create_element(
				"UIStroke",
				{
					ApplyStrokeMode = "Border",
					Color = Color3.fromRGB(255, 255, 255),
					StrokeSizingMode = "ScaledSize",
					Thickness = 0.04,
				},
				create_element("UIGradient", {
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, props.colour),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 52, 52)),
					}),
					Rotation = -90,
				})
			),
			create_element("UISizeConstraint", {
				-- this is because textscaled stops growing at 100, so let's cap the background height with it
				MaxSize = Vector2.new(math.huge, 100),
			}),
			create_element("UIListLayout", {
				FillDirection = "Horizontal",
				SortOrder = "LayoutOrder",
			}),
			create_element("TextLabel", {
				AutomaticSize = "X",
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				FontFace = FONTS.regular,
				LayoutOrder = 0,
				Name = "name",
				Size = UDim2.fromScale(0, 1),
				Text = `{PADDING_CHARACTER}{props.name}{PADDING_CHARACTER}`,
				TextColor3 = props.colour,
				TextScaled = true,
				TextSize = 100,
				TextWrapped = true,
				TextXAlignment = "Center",
				TextYAlignment = "Center",
			}),
			-- badges get rendered in here later, each one a square frame sized off the container height
			create_element(
				"Frame",
				{
					AutomaticSize = "X",
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					LayoutOrder = 1,
					Name = "badges_container",
					Size = UDim2.fromScale(0, 1),
				},
				create_badge_elements(props.badges)
			)
		),
		create_element("TextLabel", {
			AnchorPoint = Vector2.new(0.5, 0),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			FontFace = FONTS.regular,
			Name = "health",
			Position = UDim2.fromScale(0.5, 0),
			Size = UDim2.fromScale(1, 0.4),
			Text = props.extra_text,
			TextColor3 = Color3.fromRGB(255, 53, 53),
			TextScaled = true,
			TextSize = 40,
			TextWrapped = true,
			TextXAlignment = "Center",
			TextYAlignment = "Bottom",
		})
	)
end

return nametag
