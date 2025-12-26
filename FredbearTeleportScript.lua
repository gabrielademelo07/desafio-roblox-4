-- Script dentro de "Base" (parte clicável)
local part = script.Parent  -- "Base"
local targetPart = workspace:WaitForChild("Neon")  -- Parte destino
local heightAbove = 5

local ClickDetector = part:FindFirstChildWhichIsA("ClickDetector")
if not ClickDetector then
	ClickDetector = Instance.new("ClickDetector")
	ClickDetector.Parent = part
end

ClickDetector.MouseClick:Connect(function(player)
	local character = player.Character
	if character then
		local rootPart = character:FindFirstChild("HumanoidRootPart")
		if rootPart then
			rootPart.CFrame = CFrame.new(targetPart.Position + Vector3.new(0, heightAbove, 0))
		end
	end
end)
