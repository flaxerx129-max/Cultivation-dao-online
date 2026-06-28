local Players = game:GetService("Players")

local player = Players.LocalPlayer

local herbsFolder = workspace:WaitForChild("Herbs")

local herbNames = {
	"Essence Leaf",
	"Ginseng",
	"Ice Lotus",
	"Lily",
	"Lotus",
	"Mandrake",
	"Meridian Root",
	"Spirit Grass"
}

local auto = false

pcall(function()
	player.PlayerGui.HerbFinder:Destroy()
end)

local gui = Instance.new("ScreenGui")
gui.Name = "HerbFinder"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,220,0,340)
frame.Position = UDim2.new(0.03,0,0.25,0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,35)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner",frame)
corner.CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "Herb TP"
title.Font = Enum.Font.GothamBold
title.TextSize = 22
title.TextColor3 = Color3.new(1,1,1)
title.Parent = frame

local autoButton = Instance.new("TextButton")
autoButton.Size = UDim2.new(1,-20,0,35)
autoButton.Position = UDim2.new(0,10,0,40)
autoButton.BackgroundColor3 = Color3.fromRGB(180,40,40)
autoButton.Text = "AUTO : OFF"
autoButton.Font = Enum.Font.GothamBold
autoButton.TextColor3 = Color3.new(1,1,1)
autoButton.TextSize = 18
autoButton.Parent = frame
Instance.new("UICorner",autoButton)

local scrolling = Instance.new("ScrollingFrame")
scrolling.Size = UDim2.new(1,-20,1,-90)
scrolling.Position = UDim2.new(0,10,0,80)
scrolling.CanvasSize = UDim2.new(0,0,0,#herbNames*42)
scrolling.BackgroundTransparency = 1
scrolling.BorderSizePixel = 0
scrolling.ScrollBarThickness = 5
scrolling.Parent = frame

for i,name in ipairs(herbNames) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1,-5,0,35)
	b.Position = UDim2.new(0,0,0,(i-1)*40)
	b.BackgroundColor3 = Color3.fromRGB(45,45,60)
	b.Text = name
	b.TextColor3 = Color3.new(1,1,1)
	b.Font = Enum.Font.Gotham
	b.TextSize = 17
	b.Parent = scrolling
	Instance.new("UICorner",b)

	b.MouseButton1Click:Connect(function()
		local herb = herbsFolder:FindFirstChild(name)
		if herb and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
			local root = player.Character.HumanoidRootPart

			if herb:IsA("Model") then
				local part = herb.PrimaryPart or herb:FindFirstChildWhichIsA("BasePart")
				if part then
					root.CFrame = part.CFrame + Vector3.new(0,3,0)
				end
			elseif herb:IsA("BasePart") then
				root.CFrame = herb.CFrame + Vector3.new(0,3,0)
			end
		end
	end)
end

autoButton.MouseButton1Click:Connect(function()
	auto = not auto

	if auto then
		autoButton.Text = "AUTO : ON"
		autoButton.BackgroundColor3 = Color3.fromRGB(40,180,60)

		task.spawn(function()
			while auto do
				for _,name in ipairs(herbNames) do
					if not auto then
						break
					end

					local herb = herbsFolder:FindFirstChild(name)

					if herb and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
						local root = player.Character.HumanoidRootPart

						if herb:IsA("Model") then
							local part = herb.PrimaryPart or herb:FindFirstChildWhichIsA("BasePart")
							if part then
								root.CFrame = part.CFrame + Vector3.new(0,3,0)
							end
						elseif herb:IsA("BasePart") then
							root.CFrame = herb.CFrame + Vector3.new(0,3,0)
						end

						task.wait(math.random(15,20)/10)
					end
				end
			end
		end)

	else
		autoButton.Text = "AUTO : OFF"
		autoButton.BackgroundColor3 = Color3.fromRGB(180,40,40)
	end
end)
