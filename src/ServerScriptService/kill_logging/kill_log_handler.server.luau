const ReplicatedStorage = game:GetService("ReplicatedStorage")
const ServerScriptService = game:GetService("ServerScriptService")

const kill_log_util = require(script.Parent.kill_log_util)
const registry = require(ReplicatedStorage.shared.entity.registry)
const send_notification = require(ServerScriptService.notification.send_notification)

const function on_entity_died(character, entity)
	const attacker = kill_log_util.get_entity_who_marked(entity)
	const entity_team, attacker_team = registry.get_team(entity), registry.get_team(if attacker then attacker else entity)

	local entity_team_colour, attacker_team_colour: string = "fffff", "fffff"
	if entity_team then
		entity_team_colour = entity_team.TeamColor.Color:ToHex()
	end
	if attacker_team then
		attacker_team_colour = attacker_team.TeamColor.Color:ToHex()
	end

	const formatted_entity_name, formatted_attacker_name =
		`<font color="#{entity_team_colour}">{registry.get_name(entity)}</font>`,
		`<font color="#{attacker_team_colour}">{if attacker then registry.get_name(attacker) else ""}</font>`
	print(`{formatted_entity_name} died by {formatted_attacker_name}`)
	if not attacker or entity == attacker then
		send_notification("all", `{formatted_entity_name} killed themself`)
		return
	end
	send_notification(
		"all",
		`{formatted_entity_name} has been killed by {formatted_attacker_name}`
	)
end

registry.died:Connect(on_entity_died)
