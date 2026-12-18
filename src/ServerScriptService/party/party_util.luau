--!strict

const ReplicatedStorage = game:GetService("ReplicatedStorage")

const signal = require(ReplicatedStorage.Packages.signal)
const add_cooldown = require(ReplicatedStorage.shared.cooldown.add_cooldown)
const is_on_cooldown = require(ReplicatedStorage.shared.cooldown.is_on_cooldown)

local party_util = {}

-- just to make the code more readable
-- tostring(player.UserId)
type inviter = string
type invitee = string

-- technically it can be done using just 1 record but data lookup is faster as such
local outgoing_invites_for_player: { [inviter]: { [invitee]: true } } = {}
local incoming_invites_for_player: { [invitee]: { [inviter]: true } } = {}
party_util.on_player_invited = signal.new()

-- tostring(player.UserId)
type party_host = string
type party_member = string

type party = { host: party_host, members: { [Player]: true } }
local parties: { party } = {}

function look_for_a_party_hosted_by(host: party_host): (party?, number?)
	for index, party in parties do
		if party.host == host then
			return party, index
		end
	end
	return nil, nil
end

type party_registration_error = "player_already_has_party" | "player_on_cooldown"
function party_util.register_party(host: party_host): true | party_registration_error
	if is_on_cooldown(host, "party_registration") then
		return "player_on_cooldown"
	end
	if look_for_a_party_hosted_by(host) then
		return "player_already_has_party"
	end
	add_cooldown(host, "party_registration", 1)
	return true
end

type party_deletion_error = "no_party_found"
function party_util.delete_party(host: party_host): true | party_deletion_error
	const found, possibly_at_index = look_for_a_party_hosted_by(host)
	if not found then
		return "no_party_found"
	end
	const at_index = possibly_at_index :: number
	parties[at_index] = nil
	return true
end

function party_util.invite_player(inviter: inviter, invitee: invitee): boolean
	-- if not success then return false end
	outgoing_invites_for_player[inviter][invitee] = true
	incoming_invites_for_player[invitee][inviter] = true
	return false
end

function party_util.decline_invite(decliner: invitee, declinee: inviter): boolean
	-- if not success then return false end
	outgoing_invites_for_player[declinee][decliner] = nil
	incoming_invites_for_player[decliner][declinee] = nil
	return true
end

function party_util.has_outgoing_invite(inviter: inviter, invitee: invitee): boolean
	if outgoing_invites_for_player[inviter][invitee] then
		return true
	end
	return false
end

function party_util.has_incoming_invite(inviter: inviter, invitee: invitee): boolean
	if incoming_invites_for_player[invitee][inviter] then
		return true
	end
	return false
end

return table.freeze(party_util)
