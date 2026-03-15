local player = game.Players.LocalPlayer
local enabled = false

local gui = Instance.new("ScreenGui")
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,140,0,50)
frame.Position = UDim2.new(0.5,-70,0.8,0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

local button = Instance.new("TextButton")
button.Parent = frame
button.Size = UDim2.new(1,-10,1,-10)
button.Position = UDim2.new(0,5,0,5)
button.Text = "Limit 12.5: OFF"
button.TextColor3 = Color3.new(1,1,1)
button.BackgroundColor3 = Color3.fromRGB(50,50,50)

button.MouseButton1Click:Connect(function()

	enabled = not enabled

	if enabled then
		button.Text = "Limit 12.5: ON"
	else
		button.Text = "Limit 12.5: OFF"
	end

end)

-- limitar velocidade real
game:GetService("RunService").Heartbeat:Connect(function()

	if not enabled then return end

	local char = player.Character
	if not char then return end

	local root = char:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local vel = root.Velocity
	local horizontal = Vector3.new(vel.X,0,vel.Z)

	if horizontal.Magnitude > 12.5 then
		local new = horizontal.Unit * 12.5
		root.Velocity = Vector3.new(new.X,vel.Y,new.Z)
	end

end)
