const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")

const conch = require(ReplicatedStorage.Packages.conch)
const get_badge_from_badge_id = require(ReplicatedStorage.shared.badges.get_badge_from_badge_id)
const player_schema = require(ServerScriptService.player_data.schema.player_schema)
const read_player_data = require(ServerScriptService.player_data.read_player_data)
const write_player_data = require(ServerScriptService.player_data.write_player_data)

const function get_arguments()
	return conch.args.userid("user", "The username or user id to give the badge to"),
		   conch.args.string("badge_id", "The id of the badge to give")
end

const function give_badge(user_id: number, requested_badge_id: string): string
	const badge = get_badge_from_badge_id(requested_badge_id)
	if not badge then
		return "That badge does not exist"
	end
	const badge_id = badge.badge_id

	const data = read_player_data(user_id)
	if data == nil then
		return `Could not read the data of {user_id}`
	end
	if table.find(data.badges, badge_id) then
		return `{user_id} already has badge {badge_id}`
	end

	-- checks again since the data can change between the read and the write
	const function add_badge(current_data: player_schema.player_data): player_schema.player_data?
		if table.find(current_data.badges, badge_id) then
			return nil
		end
		const new_data = table.clone(current_data)
		new_data.badges = table.clone(current_data.badges)
		table.insert(new_data.badges, badge_id)
		return new_data
	end

	if not write_player_data(user_id, add_badge) then
		return `Could not write the data of {user_id}`
	end
	return `Gave badge {badge_id} to {user_id}`
end

conch.register("give_badge", {
	description = "Gives a player a badge",
	permissions = { "administrator" },
	arguments = get_arguments,
	callback = give_badge,
})
