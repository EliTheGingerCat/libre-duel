const Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")
const camera_perspective_util = require(ReplicatedStorage.client.camera.camera_perspective.camera_perspective_util)
const localplayer = Players.LocalPlayer

const function on_perspective_changed(new_perspective: camera_perspective_util.camera_perspective)
	const character = localplayer and localplayer.Character or localplayer.CharacterAdded:Wait()
	const root_part = character:WaitForChild("HumanoidRootPart")
	const hitbox = root_part:WaitForChild("hitbox")

	if new_perspective == "first" then
		hitbox.SelectionBox.Transparency = 1
	else
		hitbox.SelectionBox.Transparency = 0
	end
end

camera_perspective_util.perspective_changed:Connect(on_perspective_changed)
