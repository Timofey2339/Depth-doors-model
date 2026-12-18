local workspace = game:GetService("Workspace")
local replicatedStorage = game:GetService("ReplicatedStorage")
local currentRooms = workspace:WaitForChild("CurrentRooms")

if workspace:FindFirstChild("SeekMovingNewClone") or currentRooms:FindFirstChild("50") then
    return
end

local shouldCancel = false

local seekConn = workspace.ChildAdded:Connect(function(child)
    if child.Name == "SeekMovingNewClone" then
        shouldCancel = true
        local model = workspace:FindFirstChild("Greg", 5)
        if model then model:Destroy() end
    end
end)

local roomConn = currentRooms.ChildAdded:Connect(function(child)
    if child.Name == "50" then
        shouldCancel = true
        local model = workspace:FindFirstChild("Greg", 5)
        if model then model:Destroy() end
    end
end)
	
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()	
local entity = spawner.Create({
        Entity = {
            Name = "Greg",
            Asset = "rbxassetid://129484593728743",
            HeightOffset = 0
        },
        Lights = {
            Flicker = { Enabled = true, Duration = 6},
            Shatter = true, Repair = true
        },
        Earthquake = { Enabled = false },
        CameraShake = { Enabled = true, Range = 100, Values = {5, 5, 0.1, 1} },
                Jumpscare = {
            false, -- Enabled
            {
                Image1 = "rbxassetid://10483855823", -- A-60 Jumpscare Image
                Image2 = "rbxassetid://11360803115",
                Shake = true,
                Sound1 = {18459521002, 1}, -- Jumpscare sound
                Sound2 = {18459521002, 1},
                Flashing = {true, Color3.fromRGB(255, 0, 0)},
                Tease = {true, Min = 1, Max = 3},
            },
        },
        Movement = { Speed = 100, Delay = 2, Reversed = false },
        Rebounding = { Enabled = false, Type = "Ambush", Min = 1, Max = 1, Delay = 1.0 },
        Damage = { Enabled = true, Range = 40, Amount = 1 },
        Crucifixion = { Enabled = true, Range = 40, Resist = false, Break = false },
        Death = {
            Type = "Curious",
            Hints = {"You died by Greg", "If the light starts to flicker", "hide","Bye Bye"}, 
            Cause = "Greg"
        }
    })

    entity:SetCallback("OnSpawned", function()

    end)

entity:SetCallback("OnDamagePlayer", function()

end)

    entity:SetCallback("OnDespawning", function()
local lock = workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door"):FindFirstChild("Lock")
wait(0.01)
if lock then
    workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("SpoopyDoor").Union.Transparency = 0
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.Break:Stop()
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.Open.PlaybackSpeed = 0.96
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Sign.Enabled = true
end
if not lock then
local doorPart = workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)].SpoopyDoor.Union
local clone = doorPart:Clone()
clone.Parent = workspace
clone.CanCollide = false
clone.CFrame = doorPart.CFrame * CFrame.new(0, -4, 8) * CFrame.Angles(math.rad(90), 0, 0)
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("SpoopyDoor").Union.Transparency = 1
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.Break:Play()
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.CanCollide = false
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("SpoopyDoor").Door.CanCollide = false
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.Open.PlaybackSpeed = 0
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Sign.Enabled = false
end
	local exitPart = workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)].RoomExit
		game.TweenService:Create(
			workspace.Greg.RushNew,
			TweenInfo.new(0.01),
			{CFrame = exitPart.CFrame}
		):Play()
        wait(0.01)
        workspace.Greg.Despawn:Play()
        workspace.Greg.RushNew.CFrame = exitPart.CFrame
        game.TweenService:Create(
			workspace.Greg.RushNew,
			TweenInfo.new(999),
			{CFrame = exitPart.CFrame}
		):Play()
                game.TweenService:Create(
			workspace.Greg.RushNew.Attachment.A1,
			TweenInfo.new(4),
			{TimeScale = 0}
		):Play()
        game.TweenService:Create(
			workspace.Greg.RushNew.Attachment.BlackTrail,
			TweenInfo.new(4),
			{TimeScale = 0}
		):Play()
        game.TweenService:Create(
			workspace.Greg.RushNew.PlaySound,
			TweenInfo.new(4),
			{PlaybackSpeed = 0}
		):Play()
        game.TweenService:Create(
			workspace.Greg.RushNew.Footsteps,
			TweenInfo.new(4),
			{PlaybackSpeed = 0}
		):Play()
        game.TweenService:Create(
			workspace.Greg.RushNew.Attachment.PointLight,
			TweenInfo.new(4),
			{Range = 0}
		):Play()
task.spawn(function()
	local DURATION = 4
	local startColor = workspace.Greg.RushNew.Attachment.BlackTrail.Color.Keypoints[1].Value
	local targetColor = Color3.fromRGB(0, 0, 0)
	local startTime = os.clock()

	while true do
		local alpha = math.clamp((os.clock() - startTime) / DURATION, 0, 1)
		local current = startColor:Lerp(targetColor, alpha)
		workspace.Greg.RushNew.Attachment.BlackTrail.Color = ColorSequence.new(current)
		if alpha >= 1 then
			break
		end
		task.wait()
	end
end)
task.spawn(function()
    local DURATION = 4
	local startColor = workspace.Greg.RushNew.Attachment.A1.Color.Keypoints[1].Value
	local targetColor = Color3.fromRGB(0, 0, 0)
	local startTime = os.clock()

	while true do
		local alpha = math.clamp((os.clock() - startTime) / DURATION, 0, 1)
		local current = startColor:Lerp(targetColor, alpha)
		workspace.Greg.RushNew.Attachment.A1.Color = ColorSequence.new(current)
		if alpha >= 1 then
			break
		end
		task.wait()
	end
end)
task.spawn(function()
	local DURATION = 4
	local startTransparency = workspace.Greg.RushNew.Attachment.BlackTrail.Transparency.Keypoints[1].Value
	local targetTransparency = 1
	local startTime = os.clock()

	while true do
		local alpha = math.clamp((os.clock() - startTime) / DURATION, 0, 1)
		local current = startTransparency + (targetTransparency - startTransparency) * alpha
		workspace.Greg.RushNew.Attachment.BlackTrail.Transparency = NumberSequence.new(current)
		if alpha >= 1 then
			break
		end
		task.wait()
	end
end)
task.spawn(function()
	local DURATION = 4
	local startTransparency = workspace.Greg.RushNew.Attachment.A1.Transparency.Keypoints[1].Value
	local targetTransparency = 1
	local startTime = os.clock()

	while true do
		local alpha = math.clamp((os.clock() - startTime) / DURATION, 0, 1)
		local current = startTransparency + (targetTransparency - startTransparency) * alpha
		workspace.Greg.RushNew.Attachment.A1.Transparency = NumberSequence.new(current)
		if alpha >= 1 then
			break
		end
		task.wait()
	end
    workspace.Greg:Destroy()
end)
    end)
    entity:Run()
