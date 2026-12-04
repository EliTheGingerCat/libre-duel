-- ok for placement, mining and selection outline, so I put it in the root of this folder.
const Players = game:GetService("Players")

const function get_cube_raycast_params(): RaycastParams
	const local_player = Players.LocalPlayer

	local cube_ray_params = RaycastParams.new()
	cube_ray_params.FilterType = Enum.RaycastFilterType.Exclude

	local ignore_list = { local_player.Character }
	local overhang = workspace:FindFirstChild("sneak_overhang")
	if overhang then
		table.insert(ignore_list, overhang)
	end
	cube_ray_params.FilterDescendantsInstances = ignore_list
	return cube_ray_params
end

return get_cube_raycast_params
