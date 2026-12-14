--!strict

--[[

Author: DarkenedRing (he consented to have this used in the repo)
Modified by breter98 to fit the codebase better

]]

const ContextActionService = game:GetService("ContextActionService")
const Players = game:GetService("Players")
const RunService = game:GetService("RunService")
const UserGameSettings = UserSettings():GetService("UserGameSettings")
const UserInputService = game:GetService("UserInputService")
const camera_perspective_util = require(script.Parent.camera_perspective.camera_perspective_util)

const R15_HEAD_OFFSET = Vector3.new(0, 1.5, 0)
const HUMANOID_ROOT_PART_SIZE = Vector3.new(2, 2, 1)
const ROTATION_SPEED_MOUSE = Vector2.new(1, 0.77) * math.rad(0.5)
const ROTATION_SPEED_TOUCH = Vector2.new(1, 0.66) * math.rad(1)
const ROTATION_SPEED_GAMEPAD = Vector2.new(1, 0.77) * math.rad(4)
const MIN_TOUCH_SENSITIVITY_FRACTION = 0.25
const MAX_ROTATION = math.pi / 2 - 0.01
const HIDE_IN_FIRST_PERSON = {
	"BasePart",
	"Decal",
	"Beam",
	"ParticleEmitter",
	"Trail",
	"Fire",
	"Smoke",
	"Sparkles",
	"Explosion",
}

const camera = workspace:WaitForChild("Camera")
const local_player = Players.LocalPlayer
local last_position = Vector3.zero
local modifiable_items: { Instance } = {}
local transparency_connections: { RBXScriptConnection } = {}

local function get_position(): Vector3
	local position: Vector3?
	const subject = camera.CameraSubject :: Humanoid | BasePart | nil
	local height_offset = Vector3.zero

	if subject then
		if subject:IsA("Humanoid") then
			height_offset = R15_HEAD_OFFSET

			local character = subject.Parent :: Model
			local head = if character then character:FindFirstChild("Head") :: BasePart else nil
			if subject and subject:GetState() == Enum.HumanoidStateType.Dead and head then
				position = head.Position
			elseif character and character.PrimaryPart then
				position = character.PrimaryPart.Position
				local root_part_size_offset = (character.PrimaryPart.Size.Y / 2) - (HUMANOID_ROOT_PART_SIZE.Y / 2)
				height_offset += Vector3.new(0, root_part_size_offset, 0)
				if subject and position then
					position += subject.CameraOffset
				end
			elseif head then
				position = head.Position
			end
		elseif subject:IsA("BasePart") then
			position = subject.Position
		end
	end

	if position then
		last_position = position + height_offset
		return position + height_offset
	else
		return last_position
	end
end

local function descendant_added(instance: Instance): ()
	for _, class_name in HIDE_IN_FIRST_PERSON do
		if instance:IsA(class_name) then
			table.insert(modifiable_items, instance)
			break
		end
	end
end

local function descendant_removing(instance: Instance): ()
	local index = table.find(modifiable_items, instance)
	if index then
		table.remove(modifiable_items, index)
	end
end

local function camera_subject_changed(): ()
	local subject = camera.CameraSubject
	for _, connection in transparency_connections do
		connection:Disconnect()
	end
	table.clear(transparency_connections)
	for _, item: any in modifiable_items do
		item.LocalTransparencyModifier = 0
	end
	table.clear(modifiable_items)
	if subject and subject:IsA("Humanoid") then
		local character: Model = subject.Parent
		for _, instance in character:GetDescendants() do
			descendant_added(instance)
		end
		table.insert(transparency_connections, character.DescendantAdded:Connect(descendant_added))
		table.insert(transparency_connections, character.DescendantRemoving:Connect(descendant_removing))
	end
end
camera_subject_changed()
camera:GetPropertyChangedSignal("CameraSubject"):Connect(camera_subject_changed)

local function adjust_touch_pinch_sensitivity(delta: Vector2): Vector2
	local camera = workspace.CurrentCamera

	if not camera then
		return delta
	end

	local pitch = camera.CFrame:ToEulerAnglesYXZ()

	if delta.Y * pitch >= 0 then
		return delta
	end

	local curveY = 1 - (2 * math.abs(pitch) / math.pi) ^ 0.75

	local sensitivity = curveY * (1 - MIN_TOUCH_SENSITIVITY_FRACTION) + MIN_TOUCH_SENSITIVITY_FRACTION

	return Vector2.new(1, sensitivity) * delta
end

local function is_in_dynamic_thumbstick_area(pos: Vector3): boolean
	local playerGui = local_player:FindFirstChildOfClass("PlayerGui")
	local touchGui = playerGui and playerGui:FindFirstChild("TouchGui")
	local touchFrame = touchGui and touchGui:FindFirstChild("TouchControlFrame")
	local thumbstickFrame = touchFrame and touchFrame:FindFirstChild("DynamicThumbstickFrame")

	if not thumbstickFrame then
		return false
	end

	if not touchGui.Enabled then
		return false
	end

	local posTopLeft = thumbstickFrame.AbsolutePosition
	local posBottomRight = posTopLeft + thumbstickFrame.AbsoluteSize

	return pos.X >= posTopLeft.X and pos.Y >= posTopLeft.Y and pos.X <= posBottomRight.X and pos.Y <= posBottomRight.Y
end

local K_CURVATURE = 2
local K_DEADZONE = 0.1

local function thumbstickCurve(x: number): number
	local f_deadzone = (math.abs(x) - K_DEADZONE) / (1 - K_DEADZONE)
	local f_curve = (math.exp(K_CURVATURE * f_deadzone) - 1) / (math.exp(K_CURVATURE) - 1)

	return math.sign(x) * math.clamp(f_curve, 0, 1)
end

local thumbstick_movement = Vector2.zero
local mouse_movement = Vector2.zero
local touch_movement = Vector2.zero
local touches: { [InputObject]: boolean? } = {}
local dynamic_thumbstick_input: InputObject?

local function on_thumbstick_movement(_, _, input: InputObject)
	local position = input.Position
	thumbstick_movement = Vector2.new(thumbstickCurve(position.X), -thumbstickCurve(position.Y))
	return Enum.ContextActionResult.Pass
end

local function on_mouse_movement(input: InputObject)
	local delta = input.Delta
	mouse_movement = Vector2.new(delta.X, delta.Y)
end

local function on_touch_movement(input: InputObject, game_processed: boolean)
	if input == dynamic_thumbstick_input then
		return
	end

	if touches[input] == nil then
		touches[input] = game_processed
	end

	local unsunk_touches = {}
	for touch, sunk in touches do
		if not sunk then
			table.insert(unsunk_touches, touch)
		end
	end

	if #unsunk_touches == 1 then
		if touches[input] == false then
			local delta = input.Delta
			touch_movement += Vector2.new(delta.X, delta.Y)
		end
	end
end

local function on_touch_began(input: InputObject, game_processed: boolean): ()
	if dynamic_thumbstick_input == nil and is_in_dynamic_thumbstick_area(input.Position) and not game_processed then
		dynamic_thumbstick_input = input
		return
	end

	touches[input] = game_processed
end

local function on_touch_ended(input: InputObject, game_processed: boolean): ()
	if input == dynamic_thumbstick_input then
		dynamic_thumbstick_input = nil
	end

	touches[input] = nil
end

local function on_input_changed(input: InputObject, game_processed: boolean): ()
	if input.UserInputType == Enum.UserInputType.Touch then
		on_touch_movement(input, game_processed)
	elseif input.UserInputType == Enum.UserInputType.MouseMovement then
		on_mouse_movement(input)
	end
end

local function get_rotation(dt: number): Vector2
	local inversion_vector = Vector2.new(1, UserGameSettings:GetCameraYInvertValue())
	if camera_perspective_util.get() == "front" then
		inversion_vector *= Vector2.new(1, -1)
	end

	local result = mouse_movement * ROTATION_SPEED_MOUSE
		+ thumbstick_movement * UserGameSettings.GamepadCameraSensitivity * ROTATION_SPEED_GAMEPAD
		+ adjust_touch_pinch_sensitivity(touch_movement) * ROTATION_SPEED_TOUCH

	return result * inversion_vector
end

local function get_total_transparency(part: BasePart): number
	return 1 - (1 - part.Transparency) * (1 - part.LocalTransparencyModifier)
end

local function can_occlude(part: BasePart): boolean
	return get_total_transparency(part) < 0.25 and part.CanCollide and not part:IsA("TrussPart")
end

local function get_collision_point(origin: Vector3, dir: Vector3): Vector3
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params:AddToFilter(camera)
	for _, player in Players:GetPlayers() do
		if player.Character then
			params:AddToFilter(player.Character)
		end
	end

	repeat
		local raycast = workspace:Raycast(origin, dir, params)

		if raycast then
			if can_occlude(raycast.Instance) then
				return raycast.Position
			end
			params:AddToFilter(raycast.Instance)
		end
	until not raycast

	return origin + dir
end

UserInputService.InputChanged:Connect(on_input_changed)
UserInputService.InputBegan:Connect(function(input, game_processed)
	if input.UserInputType == Enum.UserInputType.Touch then
		on_touch_began(input, game_processed)
	end
end)
UserInputService.InputEnded:Connect(function(input, game_processed)
	if input.UserInputType == Enum.UserInputType.Touch then
		on_touch_ended(input, game_processed)
	end
end)
ContextActionService:BindActionAtPriority(
	"libre_duel_camera_thumbstick",
	on_thumbstick_movement,
	false,
	Enum.ContextActionPriority.Medium.Value,
	Enum.KeyCode.Thumbstick2
)

RunService:BindToRenderStep("libre_duel_camera", Enum.RenderPriority.Camera.Value, function(dt: number)
	local position = get_position()
	camera.Focus = CFrame.new(position)

	local camera_perspective = camera_perspective_util.get()
	if camera_perspective ~= "first" then
		for _, item: any in modifiable_items do
			item.LocalTransparencyModifier = 0
		end
	else
		for _, item: any in modifiable_items do
			item.LocalTransparencyModifier = 1
		end
	end

	local rotation_input = get_rotation(dt)

	local cameraCFrame = camera.CFrame

	local _, _, _, _, _, r02, _, _, r12, _, _, r22 = cameraCFrame:GetComponents()
	local yaw = math.atan2(-r02, r22)
	local pitch = math.asin(r12)
	local camera_rotation = Vector2.new(yaw, pitch)

	camera_rotation += rotation_input
	local rotation_y = -camera_rotation.Y
	if MAX_ROTATION < rotation_y then
		rotation_y = MAX_ROTATION
	elseif rotation_y < -MAX_ROTATION then
		rotation_y = -MAX_ROTATION
	end
	camera_rotation = Vector2.new(camera_rotation.X, -rotation_y)
	local cframe = CFrame.new(position) * CFrame.Angles(0, -camera_rotation.X, 0) * CFrame.Angles(rotation_y, 0, 0)

	if camera_perspective ~= "first" then
		local pos = get_collision_point(position, cframe.LookVector * -8)
		-- not sure what this code does? but it was left in the original camera code, so ig it's worth keeping
		if camera_perspective == "back" then
			cframe += cframe.LookVector * -math.min((cframe.Position - pos).Magnitude - 0.3, 8)
		else
			cframe += cframe.LookVector * -math.min((cframe.Position - pos).Magnitude - 0.3, 8)
		end
	end

	camera.CFrame = cframe

	mouse_movement = Vector2.zero
	touch_movement = Vector2.zero
end)

const function on_perspective_changed(new_perspective: camera_perspective_util.camera_perspective)
	if new_perspective == "back" then
		return
	end
	camera.CFrame *= CFrame.Angles(0, math.pi, 0)
end

-- welcome to luau type checking...
--[[
TypeError: Expected this to be
	'(string | string | string) -> ()'
but got
	'("back" | "first" | "front") -> ()'
]]

camera_perspective_util.perspective_changed:Connect(on_perspective_changed :: (string | string | string) -> ())
