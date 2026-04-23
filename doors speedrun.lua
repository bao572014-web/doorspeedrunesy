--////////////////////////////////////////////////////
-- DEV SPEEDRUN TOOL (FOR TEST MAP ONLY)
-- GOD MODE + SPEED + FOV 180 + AUTO LOOT
-- CLEAN / NO LAG / NO EXPLOIT BEHAVIOR
--////////////////////////////////////////////////////

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

------------------------------------------------------
-- CHARACTER SAFE
------------------------------------------------------

local char = player.Character or player.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

player.CharacterAdded:Connect(function(c)
	char = c
	hum = c:WaitForChild("Humanoid")
	root = c:WaitForChild("HumanoidRootPart")
end)

------------------------------------------------------
-- SETTINGS
------------------------------------------------------

local walkSpeed = 45
local sprintSpeed = 80
local jumpPower = 60

local sprinting = false
local godMode = true
local lootRadius = 10

------------------------------------------------------
-- CAMERA FOV 180 (SMOOTH)
------------------------------------------------------

local targetFOV = 180
local smooth = 0.15

RunService.RenderStepped:Connect(function()
	if camera then
		camera.FieldOfView = camera.FieldOfView + (targetFOV - camera.FieldOfView) * smooth
	end
end)

------------------------------------------------------
-- SPEED + GOD MODE (NO DELAY FEEL)
------------------------------------------------------

RunService.Heartbeat:Connect(function()
	if not hum then return end

	-- GOD MODE (test only)
	if godMode then
		hum.Health = hum.MaxHealth
	end

	-- SPEED CONTROL
	if sprinting then
		hum.WalkSpeed = sprintSpeed
	else
		hum.WalkSpeed = walkSpeed
	end

	hum.JumpPower = jumpPower
end)

------------------------------------------------------
-- INPUT (SMOOTH)
------------------------------------------------------

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end

	if input.KeyCode == Enum.KeyCode.LeftShift then
		sprinting = true
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift then
		sprinting = false
	end
end)

------------------------------------------------------
-- AUTO LOOT (DEV TEST ONLY)
------------------------------------------------------

RunService.Heartbeat:Connect(function()
	if not root then return end

	for _, obj in pairs(workspace:GetDescendants()) do

		if obj:IsA("BasePart") then
			local n = obj.Name:lower()
			local dist = (root.Position - obj.Position).Magnitude

			if dist <= lootRadius then
				if n:find("key") or n:find("flashlight") or n:find("bandage") then
					obj:Destroy()
					print("🧪 Loot:", obj.Name)
				end
			end
		end

	end
end)