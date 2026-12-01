const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)

const read_player_data = require(ServerScriptService.player_data.read_player_data)

const function get_player_badges(player: Player): {badge_defs.badge_id}
	const data = read_player_data(player.UserId)
	if not data then
		return {}
	end

	return data.badges or {}
end

return get_player_badges
