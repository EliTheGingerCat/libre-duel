const ReplicatedStorage = game:GetService("ReplicatedStorage")
const signal = require(ReplicatedStorage.Packages.signal)
local camera_perspective_util = {}

export type camera_perspective = "first" | "back" | "front"
const PERSPECTIVES: { camera_perspective } = { "first", "back", "front" }

local current_perspective: camera_perspective = "first"

camera_perspective_util.perspective_changed = signal.new()

function camera_perspective_util.get(): camera_perspective
	return current_perspective
end

function camera_perspective_util.set(perspective: camera_perspective): ()
	current_perspective = perspective

	camera_perspective_util.perspective_changed:Fire(current_perspective)
end

function camera_perspective_util.cycle(): camera_perspective
	local current_perspective_index = table.find(PERSPECTIVES, current_perspective) :: number
	current_perspective_index += 1

	-- https://devforum.roblox.com/t/wrapping-index-in-an-array/1476197/4
	current_perspective_index = (current_perspective_index - 1) % #PERSPECTIVES + 1

	const new_perspective: camera_perspective = PERSPECTIVES[current_perspective_index]
	current_perspective = new_perspective

	camera_perspective_util.perspective_changed:Fire(current_perspective)

	return new_perspective
end

return table.freeze(camera_perspective_util)
