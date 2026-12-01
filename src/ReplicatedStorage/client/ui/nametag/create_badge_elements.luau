const ReplicatedStorage = game:GetService("ReplicatedStorage")
const FONTS = require(ReplicatedStorage.shared.ui.FONTS)
local React = require(ReplicatedStorage.Packages.react)
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)
const get_badge_from_badge_id = require(ReplicatedStorage.shared.badges.get_badge_from_badge_id)
local shadow = require(script.Parent.Parent.components.decoration.shadow)

local create_element = React.createElement

const function create_badge_elements(badges: {badge_defs.badge_id} )
	const badge_elements: { [string]: {} } = {
			layout = create_element("UIListLayout", {
				FillDirection = "Horizontal",
				SortOrder = "LayoutOrder",
				VerticalAlignment = "Center",
			}),
		}
	for i, badge in badges do
		const full_badge = get_badge_from_badge_id(badge)

		if not full_badge then
			return
		end

		badge_elements[full_badge.badge_id] = create_element("Frame", {
			AutomaticSize = "X",
			BackgroundTransparency = 1,
			LayoutOrder = i,
			-- huge width on purpose, the aspect constraint shrinks it down to a square of the container height
			Size = UDim2.new(0, 9999999, .7, 0),
		}, {
			aspect_ratio = create_element("UIAspectRatioConstraint"),
			icon = create_element("ImageLabel", {
				AnchorPoint = Vector2.new(0.2, 0.5),
				BackgroundTransparency = 1,
				Image = `rbxassetid://{full_badge.image_id}`,
				Position = UDim2.fromScale(0, 0.5),
				Size = UDim2.fromScale(0.9, 0.9),
			}, {
				corner = create_element("UICorner", { CornerRadius = UDim.new(1, 0) }),
			}),
		})
	end
	return badge_elements
end

return create_badge_elements
