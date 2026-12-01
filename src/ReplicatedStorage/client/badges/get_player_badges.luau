const ReplicatedStorage = game:GetService("ReplicatedStorage")
const zap_client_network = require(ReplicatedStorage.client.network.zap_client_network)
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)

const function get_player_badges(player: Player): { badge_defs.badge_id }
	const res = zap_client_network.get_player_badges.call(player.Name) :: { any }
	return res
end

return get_player_badges
