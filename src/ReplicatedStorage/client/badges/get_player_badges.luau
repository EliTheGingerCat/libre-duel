const ReplicatedStorage = game:GetService("ReplicatedStorage")
const zap_client_network = require(ReplicatedStorage.client.network.zap_client_network)
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)
const registry = require(ReplicatedStorage.shared.entity.registry)

const function get_player_badges(entity: registry.entity): { badge_defs.badge_id }
	const res = zap_client_network.get_player_badges.call(entity) :: { any }
	return res
end

return get_player_badges
