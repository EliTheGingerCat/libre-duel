const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")

const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)
const add_player_profile_fields = require(ServerScriptService.player_data.schema.migrations.migration_04_add_player_profile_fields)

export type with_player_badges = add_player_profile_fields.with_player_profile_fields & {
	badges: { badge_defs.badge_id }, -- seconds
}

const function add_player_badges(data: add_player_profile_fields.with_player_profile_fields): with_player_badges
	const new_data = table.clone(data) :: with_player_badges
	new_data.badges = {} :: { badge_defs.badge_id }
	return new_data
end

return add_player_badges
