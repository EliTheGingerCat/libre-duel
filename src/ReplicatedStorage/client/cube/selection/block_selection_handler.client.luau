const ReplicatedStorage = game:GetService("ReplicatedStorage")
const RunService = game:GetService("RunService")
const Workspace = game:GetService("Workspace")
const cached_ray_result = require(script.Parent.cached_ray_result)
const create_cube_selection_part = require(script.Parent.create_cube_selection_part)
const get_aim_ray = require(ReplicatedStorage.client.aim.get_aim_ray)
const get_cube_raycast_params = require(ReplicatedStorage.client.cube.get_cube_raycast_params)
const ENTITY_RANGE = require(ReplicatedStorage.shared.combat.ENTITY_RANGE)
const snap_coordinate = require(ReplicatedStorage.shared.cube.snap_coordinate)

const cube_selection_part = create_cube_selection_part()
cube_selection_part.Parent = Workspace.runtime_instances
print(cube_selection_part)

const function pre_render()
	const aim_ray = get_aim_ray()
	const ray_result = workspace:Raycast(aim_ray.Origin, aim_ray.Direction * 1000, get_cube_raycast_params())
	if ray_result and ray_result.Distance > ENTITY_RANGE then
		cube_selection_part.Position = Vector3.one * math.huge
		return
	end
	if ray_result == cached_ray_result[1] then
		return
	end
	cached_ray_result[1] = ray_result
	const raypos = cached_ray_result[1] and cached_ray_result[1].Position
	if not raypos then
		return
	end
	if not cube_selection_part then
		return
	end
	-- Subtracting the normal is necessary or the selection box will show *above* the cube instead of on top
	cube_selection_part.Position = Vector3.new(
		snap_coordinate(raypos.X - ray_result.Normal.X * 1.5),
		snap_coordinate(raypos.Y - ray_result.Normal.Y * 1.5),
		snap_coordinate(raypos.Z - ray_result.Normal.Z * 1.5)
	)
end

RunService.PreRender:Connect(pre_render)
