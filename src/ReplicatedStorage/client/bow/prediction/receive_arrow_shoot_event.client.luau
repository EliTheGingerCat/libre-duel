const ReplicatedStorage = game:GetService("ReplicatedStorage")
const Players = game:GetService("Players")

const FastCast2 = require(ReplicatedStorage.Packages.FastCast2)
const zap_client_network = require(ReplicatedStorage.client.network.zap_client_network)

-- TODO clean this up (DRY principle, server repeats a lot of this code)

const BEHAVIOUR = require(ReplicatedStorage.shared.bow.bow_fastcast_behaviour)

const behaviour = FastCast2.newBehavior()
behaviour.MaxDistance = BEHAVIOUR.MAX_PROJ_DISTANCE
behaviour.HighFidelityBehavior = BEHAVIOUR.HD_BEHAVIOUR
behaviour.HighFidelitySegmentSize = BEHAVIOUR.HD_SEGMENT_SIZE
behaviour.Acceleration = BEHAVIOUR.ACCELERATION
behaviour.CosmeticBulletContainer = BEHAVIOUR.BULLET_CONTAINER
behaviour.CosmeticBulletTemplate = BEHAVIOUR.BULLET_TEMPLATE

type active_cast = {
	UserData: {
		id: number,
	},
	RayInfo: {
		CosmeticBulletObject: Instance?,
	},
}
type hit_handler = (active_cast, RaycastResult, Vector3, Instance?) -> ()
type caster_api = {
	Hit: {
		Connect: (self: unknown, callback: hit_handler) -> unknown,
	},
	CastTerminating: {
		Connect: (self: unknown, callback: (active_cast) -> ()) -> unknown,
	},
	RaycastFire: (self: unknown, Vector3, Vector3, number, typeof(FastCast2.newBehavior())) -> active_cast,
}

const caster = (FastCast2.new() :: unknown) :: caster_api
FastCast2.Init("BulkMoveTo")

local flying_projectiles: { [number]: active_cast } = {}

const function on_client_hit(cast: active_cast): ()
	const bullet = cast.RayInfo.CosmeticBulletObject
	if bullet then
		bullet:Destroy()
	end
	print(cast.UserData)
end

const function on_server_hit(id: number)
	if flying_projectiles and flying_projectiles[id] then
		const bullet = flying_projectiles[id].RayInfo.CosmeticBulletObject
		if bullet then
			bullet:Destroy()
		end
	end
end

const function on_new_arrow_to_predict(origin: Vector3, direction: Vector3, speed: number, id: number): ()
	local character = Players.LocalPlayer and Players.LocalPlayer.Character or nil

	const cast_params = RaycastParams.new()
	cast_params.FilterDescendantsInstances = { character, BEHAVIOUR.BULLET_CONTAINER }
	cast_params.FilterType = Enum.RaycastFilterType.Exclude
	cast_params.IgnoreWater = true

	const shot_behaviour = table.clone(behaviour)
	shot_behaviour.RaycastParams = cast_params
	shot_behaviour.UserData = {
		id = id,
	}

	const cast = caster:RaycastFire(origin, direction, speed, shot_behaviour)
	table.insert(flying_projectiles, { id = cast })
end

caster.Hit:Connect(on_client_hit)
zap_client_network.predict_arrow.set_callback(on_new_arrow_to_predict)
zap_client_network.arrow_hit.set_callback(on_server_hit)
