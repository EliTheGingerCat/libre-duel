const ServerScriptService = game:GetService("ServerScriptService")

const active_session_keys = require(ServerScriptService.player_data.session.active_session_keys)
const drop = require(ServerScriptService.ServerPackages.drop)
const player_schema = require(ServerScriptService.player_data.schema.player_schema)
const player_store = require(ServerScriptService.player_data.player_store)

export type player_data_transform = (data: player_schema.player_data) -> player_schema.player_data?

-- works for offline players too, in which case it yields for a datastore write
-- the transform can run more than once so it has to be pure, return nil from it to skip the write
-- false when the write fails
const function write_player_data(user_id: number, transform: player_data_transform): boolean
	const key = tostring(user_id)
	-- drop types the transform as (T) -> T but skips the write at runtime when it returns nil
	const drop_transform = transform :: (data: player_schema.player_data) -> player_schema.player_data
	if active_session_keys[key] then
		const ok = pcall(drop.update, player_store, key, drop_transform)
		return ok
	end
	const ok = pcall(drop.updateasync, player_store, key, drop_transform)
	return ok
end

return write_player_data
