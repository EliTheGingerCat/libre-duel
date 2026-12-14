

local Players = game:GetService("Players")
const ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts")
const camera_perspective_util = require(ReplicatedStorage.client.camera.camera_perspective.camera_perspective_util)
const sneak_util = require(ReplicatedStorage.client.sneak.sneak_util)
local PlayerModule = require(PlayerScripts:WaitForChild("PlayerModule")) :: any

local movement_controller = PlayerModule:GetControls()

const function set_movement_inversion_type(inverted: boolean?)
	if sneak_util.get() then
		return
	end
	movement_controller.moveFunction = function(player, direction, relative)
		LocalPlayer.Move(player, if inverted then -direction else direction, relative)
	end
end

const function invert_if_front_view(new_perspective: camera_perspective_util.camera_perspective)
	if new_perspective == "front" then
		set_movement_inversion_type(true)
	else
		set_movement_inversion_type(false)
	end
end

camera_perspective_util.perspective_changed:Connect(invert_if_front_view :: (string | string | string) -> ())
