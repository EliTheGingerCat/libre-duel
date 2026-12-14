const UserInputService = game:GetService("UserInputService")
local mouse_lock_util = {}

local mouse_lock_state = true

function mouse_lock_util.get(): boolean
	return mouse_lock_state
end

function mouse_lock_util.set(new_state: boolean): ()
	if new_state then
		UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
	else
		UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	end
	mouse_lock_state = new_state
end

return mouse_lock_util
