-- Ordered based on importance (subjective)
export type badge_id 	= "owner" | "administrator" | "moderator" | "contributor" | "verified"
export type badge_name 	= "Owner" | "Administrator" | "Moderator" | "Contributor" | "Verified"

export type badge = {
	badge_id: badge_id,
	name: badge_name,
	image_id: number,
}

const badges: {badge} = {
	{
		badge_id = "owner",
		name = "Owner",
		image_id = 19283, --Placeholder
	},
	{
		badge_id = "administrator",
		name = "Administrator",
		image_id = 19283, --Placeholder
	},
	{
		badge_id = "moderator",
		name = "Moderator",
		image_id = 19283, --Placeholder
	},
	{
		badge_id = "contributor",
		name = "Contributor",
		image_id = 19283, --Placeholder
	},
	{
		badge_id = "verified",
		name = "Verified",
		image_id = 19283, --Placeholder
	},
}

return badges
