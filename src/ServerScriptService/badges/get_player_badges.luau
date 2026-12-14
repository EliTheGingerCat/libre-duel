const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)
const registry = require(ReplicatedStorage.shared.entity.registry)

const read_player_data = require(ServerScriptService.player_data.read_player_data)

const function get_player_badges(player: registry.entity): { badge_defs.badge_id }
	if type(player) == "string" then
		return {}
	end

	const data = read_player_data(player.UserId)
	if not data then
		return {}
	end

	return data.badges or {}
end

return get_player_badges
