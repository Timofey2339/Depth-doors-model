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

entity:SetCallback("OnDamagePlayer", function(newHealth)
		local function triggerDeathHint(hints, hintType)
    local players = game:GetService("Players")
    local replicatedStorage = game:GetService("ReplicatedStorage")
    local player = players.LocalPlayer
    if not player then return end

    local playerGui = player:FindFirstChildOfClass("PlayerGui")
    local mainUI = playerGui and playerGui:FindFirstChild("MainUI")
    local deathGui = mainUI and mainUI:FindFirstChild("Death")

    if deathGui and not deathGui.Visible then
        deathGui:GetPropertyChangedSignal("Visible"):Wait()
    end

    local remotes = replicatedStorage:FindFirstChild("RemotesFolder") or replicatedStorage:FindFirstChild("Remotes")
    local deathHintRemote = remotes and remotes:FindFirstChild("DeathHint")

    if deathHintRemote and deathHintRemote:IsA("RemoteEvent") and typeof(firesignal) == "function" then
        pcall(function()
            firesignal(deathHintRemote.OnClientEvent, hints, hintType or "Yellow")
        end)
    end
end
		-- UI Construction
    local JumpscareGui = Instance.new("ScreenGui")
    local Background = Instance.new("Frame")
    local Face = Instance.new("ImageLabel")
	local SizeValue = Instance.new("NumberValue")

	SizeValue.Name = "SizeValue"
	SizeValue.Value = -0.15

    JumpscareGui.Name = "Jumpscare"
    JumpscareGui.IgnoreGuiInset = true
    JumpscareGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    JumpscareGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

    Background.Name = "Frame"
    Background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Background.BorderSizePixel = 0
    Background.Size = UDim2.new(1, 0, 1, 0)
    Background.ZIndex = 50

    Face.Name = "ImageLabel"
    Face.AnchorPoint = Vector2.new(0.5, 0.5)
    Face.BackgroundTransparency = 1
    Face.Position = UDim2.new(0.5, 0, 0.5, 0)
    Face.ResampleMode = Enum.ResamplerMode.Pixelated
    Face.Size = UDim2.new(0.1, 0, 0.13, 0)
    Face.Image = "rbxassetid://10949341739"

local scare = Instance.new("Sound")
scare.Parent = Background
scare.Name = "Jumpscare"
scare.SoundId = "rbxassetid://135750666095391"
scare.PlaybackSpeed = 2
scare.Volume = 10

local shift = Instance.new("PitchShiftSoundEffect")
shift.Octave = 1
shift.Parent = scare

local distort = Instance.new("DistortionSoundEffect")
distort.Parent = scare
distort.Level = 1

    Background.Parent = JumpscareGui
    Face.Parent = Background
	SizeValue.Parent = Background
local ModelEntity = game.Workspace:FindFirstChild("Greg")
if ModelEntity then
    ModelEntity.RushNew.Footsteps.Volume = 0
    ModelEntity.RushNew.PlaySound.Volume = 0
end
wait(2)
Face.Size = UDim2.new(0.25, 0, 0.5, 0)
wait(2)
local v2 = Random.new()
SizeValue.Value = -0.15
scare:Play()
game.ReplicatedStorage.GameStats["Player_" .. game.Players.LocalPlayer.Name]["Total"].DeathCause.Value = "Greg"
local reasons = {"You died by Greg", "If lights starts blinking hide"}
local v4 = math.random(1, 2)
for v5 = 1, 30 do
	local v6 = math.random(1, 3)
	if v6 == 1 then
		Background.BackgroundColor3 = Color3.new(0, 0, 0)
		Face.ImageColor3 = Color3.new(1, 1, 1)
	end
	if v6 == 2 then
		Background.BackgroundColor3 = Color3.new(0.596078, 0.596078, 0.596078)
		Face.ImageColor3 = Color3.new(0.858824, 1, 0.796078)
	end
	if v6 == 3 then
		Background.BackgroundColor3 = Color3.new(1, 1, 1)
		Face.ImageColor3 = Color3.new(0.647059, 0.647059, 0.647059)
	end
	Face.Position = UDim2.new(v2:NextNumber(0.4, 0.6), 0,v2:NextNumber(0.4, 0.6), 0)
	Face.Size = Face.Size + UDim2.new(SizeValue.Value, 0, SizeValue.Value, 0)
	Face.Rotation = math.random(-50, 50)
	SizeValue.Value = SizeValue.Value + 0.02
	wait(0)
		end
game.ReplicatedStorage.GameStats["Player_" .. game.Players.LocalPlayer.Name]["Total"].DeathReason.Value = reasons[1]
Face.ImageColor3 = Color3.new(1, 1, 1)
Background.BackgroundColor3 = Color3.new(0, 0, 0)
		task.spawn(function()
    triggerDeathHint(
        {
            "You died by Greg",
            "when he spawns the light starts to flicker",
            "when this happends find a hidding spot"
        },
        "Yellow"
    )
end)
game.Players.LocalPlayer.Character.Humanoid.Health = 0
JumpscareGui.Enabled = false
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
clone.CFrame = doorPart.CFrame * CFrame.new(0, -3.7, 8) * CFrame.Angles(math.rad(90), 0, 0)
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
