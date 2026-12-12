const ReplicatedStorage = game:GetService("ReplicatedStorage")
const RunService = game:GetService("RunService")

const React = require(ReplicatedStorage.Packages.react)

const function blur(props: { [string]: unknown })
 	if not RunService:IsStudio() then
 		return nil
 	end
	return React.createElement("UIBlur", props)
end

return blur
