local sound = Instance.new("Sound") 
sound.Parent = workspace 
sound.SoundId = "rbxassetid://9114397505"
sound.Volume = 1
sound.Looped = false
sound.PlaybackSpeed = 1

local sound3 = Instance.new("Sound") 
sound3.Parent = workspace 
sound3.SoundId = "rbxassetid://9043335396"
sound3.Volume = 1
sound3.Looped = false
sound3.PlaybackSpeed = 1

local Cue = Instance.new("Sound") 
Cue.Parent = workspace 
Cue.SoundId = "rbxassetid://9114221034"
Cue.Volume = 5
Cue.Looped = false
Cue.TimePosition = 0
Cue.PlaybackSpeed = 0.7

local Spawn2 = Instance.new("Sound") 
Spawn2.Parent = workspace 
Spawn2.SoundId = "rbxassetid://130457325001606"
Spawn2.Volume = 5
Spawn2.Looped = false
Spawn2.TimePosition = 0
Spawn2.PlaybackSpeed = 1

local Distortion = Instance.new("DistortionSoundEffect")
Distortion.Parent = sound 
Distortion.Level = 1

local pitch2 = Instance.new("PitchShiftSoundEffect")
pitch2.Parent = Cue 
pitch2.Octave = 1

local pitch = Instance.new("PitchShiftSoundEffect")
pitch.Parent = sound 
pitch.Octave = 0.5

local pitch4 = Instance.new("PitchShiftSoundEffect")
pitch2.Parent = sound 
pitch2.Octave = 0.5

local pitch3 = Instance.new("PitchShiftSoundEffect")
pitch3.Parent = sound 
pitch3.Octave = 0.5

Cue:Play()
Spawn2:Play()
sound3:Play()
sound:Play()

local Reboundcolor = Instance.new("ColorCorrectionEffect", game.Lighting) 
game.Debris:AddItem(Reboundcolor, 24) 
Reboundcolor.Name = "Warn"
Reboundcolor.TintColor = Color3.fromRGB(65, 138, 255) 
Reboundcolor.Saturation = -0.7 
Reboundcolor.Contrast = 0.2

game.TweenService:Create(Reboundcolor, TweenInfo.new(15), {TintColor = Color3.fromRGB(255, 255, 255), Saturation = 0, Contrast = 0}):Play()

local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
local camara = game.Workspace.CurrentCamera
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf) camara.CFrame = camara.CFrame * shakeCf end)
camShake:Start() 
camShake:ShakeOnce(10, 3, 0.1, 6, 2, 0.5) 

task.wait(4.5)
Cue:Play()

task.wait(0.04) 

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
        local model = workspace:FindFirstChild("Rebound", 5)
        if model then model:Destroy() end
    end
end)

local roomConn = currentRooms.ChildAdded:Connect(function(child)
    if child.Name == "50" then
        shouldCancel = true
        local model = workspace:FindFirstChild("Rebound", 5)
        if model then model:Destroy() end
    end
end)

local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()	

local function spawnRebound()
    if shouldCancel then return end

    local entity = spawner.Create({
        Entity = {
            Name = "Rebound",
            Asset = "rbxassetid://95181878959735",
            HeightOffset = 0
        },
        Lights = {
            Flicker = { Enabled = false, Duration = 6 },
            Shatter = true, Repair = true
        },
        Earthquake = { Enabled = false },
        CameraShake = { Enabled = true, Range = 100, Values = {5, 5, 0.1, 1} },
        Jumpscare = {
            false,
            {
                Image1 = "rbxassetid://10483855823",
                Image2 = "rbxassetid://11360803115",
                Shake = true,
                Sound1 = {18459521002, 1},
                Sound2 = {18459521002, 1},
                Flashing = {true, Color3.fromRGB(255, 0, 0)},
                Tease = {true, Min = 1, Max = 3},
            },
        },
        Movement = { Speed = 135, Delay = 0.2, Reversed = true },
        Rebounding = { Enabled = false, Type = "Ambush", Min = 1, Max = 1, Delay = 1.0 },
        Damage = { Enabled = true, Range = 40, Amount = 0.1 },
        Crucifixion = { Enabled = true, Range = 40, Resist = false, Break = true },
        Death = {
            Type = "Curious",
            Hints = {"You died by Rebound", "If your screen become blue", "then find a hide spot", "Bye Bye"}, 
            Cause = "Rebound"
        }
    })

    entity:SetCallback("OnSpawned", function()
        if shouldCancel then
            local model = workspace:FindFirstChild("Rebound")
            if model then model:Destroy() end
            return
        end

        task.wait(0.1)
        local Url = "https://github.com/Timofey2339/Depth-doors-model/raw/refs/heads/main/ReboundIdleAmbience.mp3.mpeg"
        local AssetName = "Footsteps"

        if not isfile(AssetName..".mp3") then 
            writefile(AssetName..".mp3", game:HttpGet(Url)) 
        end

        local reboundModel = workspace:FindFirstChild("Rebound")
        if reboundModel then
            local Sound = reboundModel:FindFirstChild(AssetName) or Instance.new("Sound")
            Sound.Name = AssetName
            Sound.Parent = reboundModel.RushNew
            Sound.SoundId = getcustomasset(AssetName..".mp3", true)
            Sound.Looped = true
            Sound.Volume = 5
            Sound.TimePosition = 0.8
            Sound:Play()
        end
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
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame += Vector3.new(10000, 10000, 10000)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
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
Background.Parent = JumpscareGui

Face.Name = "ImageLabel"
Face.AnchorPoint = Vector2.new(0.5, 0.5)
Face.BackgroundTransparency = 1
Face.Position = UDim2.new(0.4, 0, 0.55, 0)
Face.ResampleMode = Enum.ResamplerMode.Pixelated
Face.Size = UDim2.new(SizeValue.Value, 0, SizeValue.Value, 0)
Face.ImageTransparency = 0
Face.Image = "rbxassetid://136737940723651"
Face.ZIndex = 51
Face.Parent = Background

local scare = Instance.new("Sound")
scare.Parent = Background
scare.Name = "Jumpscare"
scare.SoundId = "rbxassetid://109582246349306"
scare.PlaybackSpeed = 1
scare.Volume = 2

local imageColor3r = {
	Color3.fromRGB(160, 206, 255),
	Color3.fromRGB(0, 123, 255),
	Color3.fromRGB(0, 208, 255),
	Color3.fromRGB(120, 174, 255),
	Color3.fromRGB(255, 255, 255),
	Color3.fromRGB(37, 84, 255),
	Color3.fromRGB(133, 255, 237),
}

local basePosition = UDim2.new(0.4, 0, 0.55, 0)
local duration = 3
local startTime = os.clock()
local lastSoundChange = 0

scare:Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Rotation = -190}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Size = UDim2.new(0.5, 0, 0.2, 0)}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Position = UDim2.new(0.4, 0, 0.8, 0)}):Play()
Background.BackgroundColor3 = imageColor3r[math.random(1, #imageColor3r)]
wait(0.1)
Background.BackgroundColor3 = imageColor3r[math.random(1, #imageColor3r)]
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Rotation = 34}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Size = UDim2.new(0.4, 0, 0.55, 0)}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
wait(0.1)
Background.BackgroundColor3 = imageColor3r[math.random(1, #imageColor3r)]
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Rotation = -120}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Size = UDim2.new(0.2, 0, 0.6, 0)}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Position = UDim2.new(0.2, 0, 0.9, 0)}):Play()
wait(0.1)
Background.BackgroundColor3 = imageColor3r[math.random(1, #imageColor3r)]
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Rotation = 0}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Size = UDim2.new(0.5, 0, 0.5, 0)}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(0.1), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
wait(0.1)
while os.clock() - startTime < duration do
	task.wait(0.025)
    Background.BackgroundColor3 = imageColor3r[math.random(1, #imageColor3r)]
	Face.Rotation = math.random(-360, 360)
	Face.Position = basePosition + UDim2.new(0, math.random(-350, 350), 0, math.random(-350, 350))
	Face.ImageColor3 = imageColor3r[math.random(1, #imageColor3r)]

	local randomScaleX = math.random(25, 60) / 100
	local randomScaleY = math.random(25, 60) / 100
	Face.Size = UDim2.new(randomScaleX, 0, randomScaleY, 0)

	if os.clock() - lastSoundChange >= 0.12 then
		lastSoundChange = os.clock()
		scare.PlaybackSpeed = math.random(50, 135) / 100
       scare.TimePosition = math.random(6.6, 20) / 100
	    scare:Play()
	end
end
scare.PlaybackSpeed = 0.7
scare.TimePosition = 0.05
scare:Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(1), {Rotation = 20}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(1), {Size = UDim2.new(1.5, 0, 1.5, 0)}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(1), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
game:GetService("TweenService"):Create(Face, TweenInfo.new(1), {ImageColor3 = Color3.fromRGB(255, 0, 0)}):Play()
task.wait(1)
task.spawn(function()
    triggerDeathHint(
        {
            "You died by Rebound",
            "when he spawns your screen become blue",
            "when you see that find a hidding spot"
        },
        "Yellow"
    )
end)
wait(0.1)
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame -= Vector3.new(10000, 10000, 10000)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
game.Players.LocalPlayer.Character.Humanoid.Health -= 115
game:GetService("TweenService"):Create(Face, TweenInfo.new(1), {ImageTransparency = 1}):Play()
game:GetService("TweenService"):Create(Background, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
wait(2)
JumpscareGui:Destroy()
end)

    entity:Run()
end

spawnRebound()

task.spawn(function()
    local changeCount = 0
    local latestRoom = game.ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom")

    while changeCount < 3 do
        latestRoom:GetPropertyChangedSignal("Value"):Wait()
        
        if shouldCancel then break end

        changeCount = changeCount + 1
        sound3:Play()

        local sound1 = Instance.new("Sound")
        sound1.Parent = workspace
        sound1.SoundId = "rbxassetid://5246103002"
        sound1.Volume = 5
        sound1.Looped = false
        
        local pitch1 = Instance.new("PitchShiftSoundEffect")
        pitch1.Parent = sound1
        pitch1.Octave = 0.5
        sound1:Play()

        task.wait(4)

        if shouldCancel then break end

        local sound2 = Instance.new("Sound")
        sound2.Parent = workspace
        sound2.SoundId = "rbxassetid://9114221327"
        sound2.Volume = 5
        sound2.Looped = false

        local pitch2 = Instance.new("PitchShiftSoundEffect")
        pitch2.Parent = sound2
        pitch2.Octave = 1

        sound2:Play()

        task.wait(0.04)

        if not shouldCancel then
            spawnRebound()
        end
    end
end)
