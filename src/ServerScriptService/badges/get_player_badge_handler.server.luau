const ServerScriptService = game:GetService("ServerScriptService")
const get_player_badges = require(ServerScriptService.badges.get_player_badges)
const zap_server_network = require(ServerScriptService.network.zap_server_network)

-- This is an anonymous function but it does not matter since I just wanted to type cast an existing func.
zap_server_network.get_player_badges.set_callback(function(_caller, target)
	const res = get_player_badges(target) :: { any }
	return res
end)
