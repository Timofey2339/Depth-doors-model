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
        local model = workspace:FindFirstChild("G-26", 5)
        if model then model:Destroy() end
    end
end)

local roomConn = currentRooms.ChildAdded:Connect(function(child)
    if child.Name == "50" then
        shouldCancel = true
        local model = workspace:FindFirstChild("G-26", 5)
        if model then model:Destroy() end
    end
end)

local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()	
local entity = spawner.Create({
        Entity = {
            Name = "G-26",
            Asset = "rbxassetid://73723128990605",
            HeightOffset = 0
        },
        Lights = {
            Flicker = { Enabled = false, Duration = 0},
            Shatter = false, Repair = false
        },
        Earthquake = { Enabled = true },
        CameraShake = { Enabled = true, Range = 125, Values = {2, 6, 4, 1} },
        Movement = { Speed = 100, Delay = 6.5, Reversed = true },
        Rebounding = { Enabled = false, Type = "Ambush", Min = 2, Max = 2, Delay = 1 },
        Damage = { Enabled = true, Range = 45, Amount = 0.1 },
        Crucifixion = { Enabled = true, Range = 15, Resist = false, Break = false },
        Death = {
            Type = "Yellow",
            Hints = {"you died to G-26", "when he spawns you gonna hear loud sound", "when you hear it find a hidding spot"}, 
            Cause = "G-26"
        }
    })

entity:SetCallback("OnSpawned", function()
    wait(0.1)
    workspace:FindFirstChild("G-26").RushNew.CFrame = CFrame.new(100000, 100000, 100000)
    wait(6.35)
    workspace:FindFirstChild("G-26").RushNew.CFrame = workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.CFrame
    local model = workspace:WaitForChild("G-26", 5)
    if not model then return end

    task.spawn(function()
        while model and model.Parent do
            local rush = model:FindFirstChild("RushNew")
            if not rush then break end

            local att2 = rush:FindFirstChild("Attachment2")
            local att = rush:FindFirstChild("Attachment")
            local sound = rush:FindFirstChild("PlaySound")

            if att2 and att2:FindFirstChild("Normal") and att2:FindFirstChild("Scream") then
                att2.Normal.Enabled = true
                att2.Scream.Enabled = false
            end
            if att and att:FindFirstChild("Awesome") and att:FindFirstChild("ParticleEmitter") and att:FindFirstChild("Electricity") then
                att.Awesome.Enabled = true
                att.ParticleEmitter.Enabled = false
                att.Electricity.Enabled = false
            end
            if sound then
                sound.PlaybackSpeed = 2.7
            end

            task.wait(3)
            if not (model and model.Parent) then break end

            if att2 and att2:FindFirstChild("Normal") and att2:FindFirstChild("Scream") then
                att2.Normal.Enabled = false
                att2.Scream.Enabled = true
            end
            if att and att:FindFirstChild("Awesome") and att:FindFirstChild("ParticleEmitter") and att:FindFirstChild("Electricity") then
                att.Awesome.Enabled = false
                att.ParticleEmitter.Enabled = true
                att.Electricity.Enabled = true
            end
            if sound then
                sound.PlaybackSpeed = 11.65
            end

            task.wait(0.3)
            if not (model and model.Parent) then break end

            if att and att:FindFirstChild("ParticleEmitter") then
                att.ParticleEmitter.Enabled = false
            end

            task.wait(2.7)
        end
    end)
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
    local ModelEntity = game.Workspace:FindFirstChild("G-26")
    if ModelEntity then
        ModelEntity.Despawn.Volume = 0
        ModelEntity.RushNew.PlaySound.Volume = 0
    end
           local JumpscareGui = Instance.new("ScreenGui")
        local Background = Instance.new("Frame")
        local Face = Instance.new("ImageLabel")
        local SizeValue = Instance.new("NumberValue")

        SizeValue.Name = "SizeValue"
        SizeValue.Value = 0.3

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
        Face.Size = UDim2.new(0.3, 0, 0.3, 0)
        Face.ImageTransparency = 1

        Face.Image = "rbxassetid://14922617666"

        local scare = Instance.new("Sound")
        scare.Parent = Background
        scare.Name = "Jumpscare"
        scare.SoundId = "rbxassetid://86761307620859"
        scare.PlaybackSpeed = 2
        scare.Volume = 2

        local ChorusScare = Instance.new("ChorusSoundEffect")
        ChorusScare.Depth = 0.15
        ChorusScare.Mix = 0.5
        ChorusScare.Rate = 0.15
        ChorusScare.Parent = scare

        local ohno = Instance.new("Sound")
        ohno.Parent = Background
        ohno.Name = "oh no"
        ohno.SoundId = "rbxassetid://5339510955"
        ohno.PlaybackSpeed = 0.6
        ohno.Volume = 2

        local doyoulisten = Instance.new("Sound")
        doyoulisten.Parent = Background
        doyoulisten.Name = "doyoulisten"
        doyoulisten.SoundId = "rbxassetid://5362062455"
        doyoulisten.PlaybackSpeed = 0.1
        doyoulisten.Volume = 0.2

        local yourDEAD = Instance.new("Sound")
        yourDEAD.Parent = Background
        yourDEAD.Name = "yourDEAD"
        yourDEAD.SoundId = "rbxassetid://172906410"
        yourDEAD.PlaybackSpeed = 0.2
        yourDEAD.Volume = 0.5

        local shift2 = Instance.new("PitchShiftSoundEffect")
        shift2.Octave = 1.25
        shift2.Parent = ohno

        local shift = Instance.new("PitchShiftSoundEffect")
        shift.Octave = 0.62
        shift.Parent = scare

        local revebscare = Instance.new("ReverbSoundEffect")
        revebscare.DecayTime = 0.3
        revebscare.Density = 1
        revebscare.Diffusion = 1
        revebscare.DryLevel = -6
        revebscare.Parent = scare

        local distort = Instance.new("DistortionSoundEffect")
        distort.Parent = scare
        distort.Level = 1

        Background.Parent = JumpscareGui
        Face.Parent = Background
        SizeValue.Parent = Background

        SizeValue.Value = -0.25
        
SizeValue.Value = -0.25
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(10000, 10000, 10000)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
wait(3)
game:GetService("TweenService"):Create(Face, TweenInfo.new(2, Enum.EasingStyle.Linear), {ImageTransparency = 0}):Play()
ohno:Play()
wait(7)
Face.Image = "rbxassetid://14922661534"
scare:Play()
for v3 = 1, 20 do
	if math.random(1, 3) == 1 then
		Background.BackgroundColor3 = Color3.new(0, 0, 0)
		Face.ImageColor3 = Color3.new(1, 1, 1)
	elseif math.random(1, 3) == 2 then
		Background.BackgroundColor3 = Color3.new(1, 1, 1)
		Face.ImageColor3 = Color3.new(0, 0, 0)
	elseif math.random(1, 3) == 3 then
		Background.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
		Face.ImageColor3 = Color3.new(0.8, 0.8, 0.8)
	end
	Face.Position = UDim2.new(Random.new():NextNumber(0.4, 0.6), 0, Random.new():NextNumber(0.4, 0.6), 0)
	Face.Size = Face.Size + UDim2.new(0, SizeValue.Value, 0, SizeValue.Value)
	Face.Rotation = math.random(-20, 20)
	SizeValue.Value = SizeValue.Value - 3
	wait(0)
end
for v3 = 1, 20 do
	if math.random(1, 3) == 1 then
		Background.BackgroundColor3 = Color3.new(0, 0, 0)
		Face.ImageColor3 = Color3.new(1, 1, 1)
	elseif math.random(1, 3) == 2 then
		Background.BackgroundColor3 = Color3.new(1, 1, 1)
		Face.ImageColor3 = Color3.new(0, 0, 0)
	elseif math.random(1, 3) == 3 then
		Background.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
		Face.ImageColor3 = Color3.new(0.8, 0.8, 0.8)
	end
	Face.Position = UDim2.new(Random.new():NextNumber(0.4, 0.6), 0, Random.new():NextNumber(0.4, 0.6), 0)
	Face.Size = Face.Size + UDim2.new(0, SizeValue.Value, 0, SizeValue.Value)
	Face.Rotation = math.random(-20, 20)
	SizeValue.Value = SizeValue.Value - 3
	wait(0)
end
task.spawn(function()
    triggerDeathHint(
        {
            "you died to G-26",
            "when he spawns you gonna hear loud sound",
            "when you hear it find a hidding spot"
        },
        "Yellow"
    )
end)
game.Players.LocalPlayer.Character.Humanoid.Health = 0
JumpscareGui.Enabled = false
wait(2.5)
JumpscareGui:Destroy()
end)

entity:SetCallback("OnStartMoving", function()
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
clone.CFrame = doorPart.CFrame * CFrame.new(0, -3.7, -8) * CFrame.Angles(math.rad(-90), 0, 0)
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("SpoopyDoor").Union.Transparency = 1
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.Break:Play()
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.CanCollide = false
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("SpoopyDoor").Door.CanCollide = false
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Door.Open.PlaybackSpeed = 0
workspace.CurrentRooms[tostring(game.ReplicatedStorage.GameData.LatestRoom.Value)]:FindFirstChild("Door").Sign.Enabled = false
end
end)

    entity:SetCallback("OnDespawned", function() ClearAtmosphere() end)
    entity:Run() 
