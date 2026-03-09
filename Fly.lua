local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,420,0,140)
frame.Position = UDim2.new(0.3,0,0.3,0)
frame.BackgroundColor3 = Color3.fromRGB(40,40,40)
frame.Active = true
frame.Draggable = true

local speed = 1
local flying = false
local bv
local bg

local function createButton(text,x,y,color)
	local b = Instance.new("TextButton", frame)
	b.Size = UDim2.new(0,80,0,40)
	b.Position = UDim2.new(0,x,0,y)
	b.Text = text
	b.BackgroundColor3 = color
	b.TextScaled = true
	return b
end

local close = createButton("X",0,0,Color3.fromRGB(255,0,0))
local minusTop = createButton("-",80,0,Color3.fromRGB(180,150,200))
local arriba = createButton("ARRIBA",0,40,Color3.fromRGB(120,255,170))
local plus = createButton("+",80,40,Color3.fromRGB(120,150,255))
local abajo = createButton("ABAJO",0,80,Color3.fromRGB(200,255,120))
local minus = createButton("-",80,80,Color3.fromRGB(120,220,220))

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(0,260,0,40)
title.Position = UDim2.new(0,160,0,0)
title.Text = "FLY GUI V3"
title.BackgroundColor3 = Color3.fromRGB(255,0,200)
title.TextScaled = true

local speedLabel = Instance.new("TextLabel", frame)
speedLabel.Size = UDim2.new(0,80,0,40)
speedLabel.Position = UDim2.new(0,160,0,80)
speedLabel.Text = tostring(speed)
speedLabel.BackgroundColor3 = Color3.fromRGB(255,120,0)
speedLabel.TextScaled = true

local fly = Instance.new("TextButton", frame)
fly.Size = UDim2.new(0,180,0,40)
fly.Position = UDim2.new(0,240,0,80)
fly.Text = "volar"
fly.BackgroundColor3 = Color3.fromRGB(255,255,120)
fly.TextScaled = true

close.MouseButton1Click:Connect(function()
	gui:Destroy()
end)

plus.MouseButton1Click:Connect(function()
	speed += 1
	speedLabel.Text = tostring(speed)
end)

minus.MouseButton1Click:Connect(function()
	if speed > 1 then
		speed -= 1
	end
	speedLabel.Text = tostring(speed)
end)

fly.MouseButton1Click:Connect(function()
	flying = not flying
	
	if flying then
		bg = Instance.new("BodyGyro", hrp)
		bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
		
		bv = Instance.new("BodyVelocity", hrp)
		bv.MaxForce = Vector3.new(9e9,9e9,9e9)
		
		while flying do
			task.wait()
			bg.CFrame = workspace.CurrentCamera.CFrame
			bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * (speed*20)
		end
	else
		if bg then bg:Destroy() end
		if bv then bv:Destroy() end
	end
end)

arriba.MouseButton1Click:Connect(function()
	hrp.Velocity = Vector3.new(0,50,0)
end)

abajo.MouseButton1Click:Connect(function()
	hrp.Velocity = Vector3.new(0,-50,0)
end)
