local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local remotes = ReplicatedStorage:FindFirstChild("WerkzeugRemotes")

if remotes == nil then
	remotes = Instance.new("Folder")
	remotes.Name = "WerkzeugRemotes"
	remotes.Parent = ReplicatedStorage
end

local RequestAuraAttack = remotes:FindFirstChild("SpitzhackenTreffer")
if not RequestAuraAttack then
	RequestAuraAttack = Instance.new("RemoteEvent")
	RequestAuraAttack.Name = "SpitzhackenTreffer"
	RequestAuraAttack.Parent = remotes
end

local Radius_Spitzhacke = 8
local Schaden = 5
local abklingzeit = 0.5

local lastHit = {}

RequestAuraAttack.OnServerEvent:Connect(function(player)
	local char = player.Character
	if not char then return end

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	for _, part in ipairs(Workspace:GetPartBoundsInRadius(root.Position, Radius_Spitzhacke)) do
		local model = part:FindFirstAncestorWhichIsA("Model")
		if model and model ~= char then
			local hum = model:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local now = os.clock()
				if not lastHit[hum] or now - lastHit[hum] > abklingzeit then
					lastHit[hum] = now
					hum:TakeDamage(Schaden)
				end
			end
		end
	end
end)
