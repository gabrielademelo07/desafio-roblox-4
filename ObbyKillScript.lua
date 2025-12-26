local Parent:Part = script.Parent 

Parent.Touched: Connect(function(hit)
	local character:Model = hit.Parent
	local humanoid:Humanoid = character: FindFirstChild("Humanoid")
	
	humanoid.Health = 0
	
end)