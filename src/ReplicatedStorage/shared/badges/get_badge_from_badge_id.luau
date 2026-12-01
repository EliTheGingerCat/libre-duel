const ReplicatedStorage = game:GetService("ReplicatedStorage")
const badge_defs = require(ReplicatedStorage.shared.badges.badge_defs)

const function get_badge_from_badge_id(badge_id: string): badge_defs.badge?
	for _, badge in badge_defs do
		if badge.badge_id == badge_id then
			return badge
		end
	end
	return nil
end

return get_badge_from_badge_id
