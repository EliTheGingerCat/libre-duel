const ReplicatedStorage = game:GetService("ReplicatedStorage")
const CUBE_SIZE = require(ReplicatedStorage.shared.cube.CUBE_SIZE)

const function create_cube_selection_part(): Part
	const part = Instance.new("Part")
	-- prev. z fighting
	const SLIGHTLY_BIGGER_SIZE = CUBE_SIZE + 0.05
	part.Size = Vector3.one * SLIGHTLY_BIGGER_SIZE
	part.Color = Color3.fromRGB(0, 0, 0)
	part.Material = Enum.Material.SmoothPlastic
	part.Transparency = 0.6
	part.CanCollide = false
	part.CanQuery = false
	part.Anchored = true

	const outline = Instance.new("SelectionBox")
	outline.Adornee = part
	outline.Parent = part
	outline.Color3 = Color3.fromRGB(255, 255, 255)
	outline.LineThickness = 0.04

	return part
end

return create_cube_selection_part
