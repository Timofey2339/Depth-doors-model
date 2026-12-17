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
        local model = workspace:FindFirstChild("Breeze", 5)
        if model then model:Destroy() end
    end
end)

local roomConn = currentRooms.ChildAdded:Connect(function(child)
    if child.Name == "50" then
        shouldCancel = true
        local model = workspace:FindFirstChild("Breeze", 5)
        if model then model:Destroy() end
    end
end)
	
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()	
local entity = spawner.Create({
        Entity = {
            Name = "Breeze",
            Asset = "rbxassetid://83824315896465",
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
        Movement = { Speed = 300, Delay = 3.4, Reversed = false },
        Rebounding = { Enabled = true, Type = "Ambush", Min = 2, Max = 2, Delay = 2.0 },
        Damage = { Enabled = true, Range = 40, Amount = 0.01 },
        Crucifixion = { Enabled = true, Range = 40, Resist = false, Break = false },
        Death = {
            Type = "Curious",
            Hints = {"Its looks like you've having trouble with Breeze", "And this time it's the same like Ambush", "When you see him come through hide","Be careful"}, 
            Cause = "Breeze"
        }
    })

entity:SetCallback("OnSpawned", function()
    if shouldCancel then
        local model = workspace:FindFirstChild("Breeze")
        if model then model:Destroy() end
        return
    end

    task.wait(0.1)

    local spawnUrl = "https://github.com/Timofey2339/Depth-doors-model/raw/refs/heads/main/BreezeSpawn.mp3"
    local spawnFileName = "BreezeSpawn.mp3"

    if not isfile(spawnFileName) then 
        writefile(spawnFileName, game:HttpGet(spawnUrl)) 
    end

    local entityModel = workspace:FindFirstChild("Breeze")
    if entityModel then
        local sound1 = Instance.new("Sound")
        sound1.Name = "BreezeSpawnSound"
        sound1.Parent = entityModel
        sound1.SoundId = getcustomasset(spawnFileName)
        sound1.Looped = false
        sound1.Volume = 3
        sound1.TimePosition = 0
        sound1:Play()
    end

    local playUrl = "https://github.com/Timofey2339/Depth-doors-model/raw/refs/heads/main/BreezePlaySound.mp3"
    local playFileName = "BreezePlaySound.mp3"

    if not isfile(playFileName) then 
        writefile(playFileName, game:HttpGet(playUrl)) 
    end

    if entityModel then
        local rushPart = entityModel:FindFirstChild("RushNew") or entityModel
        local sound2 = Instance.new("Sound")
        sound2.Name = "BreezePlaySound"
        sound2.Parent = rushPart
        sound2.SoundId = getcustomasset(playFileName)
        sound2.Looped = true
        sound2.Volume = 5
        sound2.TimePosition = 0
        sound2:Play()
    end
end)

entity:SetCallback("OnDamagePlayer", function(newHealth)
		game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(10000, 10000, 10000)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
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
game.Workspace:FindFirstChild("Breeze").RushNew.BreezePlaySound.Volume = 0
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame -= Vector3.new(0, 1000, 0)
local Gui = Instance.new("ScreenGui")
Gui.Parent = game.Players.LocalPlayer.PlayerGui
Gui.IgnoreGuiInset = true
local Sound1 = Instance.new("Sound")
Sound1.Parent = Gui
Sound1.SoundId = "rbxassetid://128865910652923"
Sound1.Volume = 2
local Sound2 = Instance.new("Sound")
Sound2.Parent = Gui
Sound2.SoundId = "rbxassetid://14145843513"
Sound2.Volume = 0
local Sound3 = Instance.new("Sound")
Sound3.Parent = Gui
Sound3.SoundId = "rbxassetid://110862501473869"
Sound3.Volume = 5
local Frame = Instance.new("Frame")
Frame.Parent = Gui
Frame.Size = UDim2.new(1,0,1,0)
Frame.AnchorPoint = Vector2.new(0.5,0.5)
Frame.Position = UDim2.new(0.5,0,0.5,0)
Frame.BackgroundColor3 = Color3.new(0,0,0)
Frame.BackgroundTransparency = 0
local Face = Instance.new("ImageLabel")
Face.Image = "rbxassetid://11217943484"
Face.Parent = Frame
Face.Size = UDim2.new(0.35,0,0.5,0)
Face.BackgroundTransparency = 1
Face.Position = UDim2.new(0.35,0,0.25,0)
local StaticStart = Instance.new("ImageLabel")
StaticStart.Image = "rbxassetid://7851707548"
StaticStart.Parent = Frame
StaticStart.Size = UDim2.new(1,0,1,0)
StaticStart.BackgroundTransparency = 1
StaticStart.ImageTransparency = 0.9
StaticStart.Position = UDim2.new(0,0,0,0)
local StaticEffect = Instance.new("ImageLabel")
StaticEffect.Image = "rbxassetid://95109537895085"
StaticEffect.Parent = Frame
StaticEffect.Size = UDim2.new(0.01,0,0.2,0)
StaticEffect.BackgroundTransparency = 1
StaticEffect.ImageTransparency = 1
StaticEffect.Position = UDim2.new(0.5,0,0.4,0)
local Static = Instance.new("ImageLabel")
Static.Image = "rbxassetid://184251462"
Static.Parent = Frame
Static.Size = UDim2.new(5,0,0.01,0)
Static.BackgroundTransparency = 1
Static.ImageTransparency = 1
Static.Position = UDim2.new(0,0,0.5,0)
Sound1:Play()
Sound2:Play()
wait(0.1)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
wait(2.9)
Sound3:Play()
game:GetService("TweenService"):Create(Sound1,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{Volume= 0}):Play()
game:GetService("TweenService"):Create(Sound2,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{Volume= 3.5}):Play()
StaticEffect.ImageTransparency = 0
StaticStart.ImageTransparency = 1
Face.Visible = false
game:GetService("TweenService"):Create(StaticEffect,TweenInfo.new(1,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{Size= UDim2.new(14,0,14,0)}):Play()
game:GetService("TweenService"):Create(StaticEffect,TweenInfo.new(1,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-6.5,0,-6.5,0)}):Play()
wait(0.6)
game:GetService("TweenService"):Create(StaticEffect,TweenInfo.new(0.6,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{ImageTransparency = 1}):Play()
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.6,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{ImageTransparency = 0}):Play()
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.6,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{Size= UDim2.new(5,0,1,0)}):Play()
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0.5,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-0.05,0,0.4,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0.3,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-0.2,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame += Vector3.new(0, 1000, 0)
task.spawn(function()
    triggerDeathHint(
        {
            "Its looks like you've having trouble with Breeze",
            "And this time it's the same like Ambush",
            "When you see him come through hide"
        },
        "Yellow"
    )
end)
game.Players.LocalPlayer.Character.Humanoid.Health -= 110
game.ReplicatedStorage.GameStats["Player_" .. game.Players.LocalPlayer.Name]["Total"].DeathCause.Value = "Breeze"
game.Workspace:FindFirstChild("Breeze").RushNew.BreezePlaySound.Volume = 5
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{ImageTransparency = 1}):Play()
game:GetService("TweenService"):Create(StaticEffect,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{ImageTransparency = 1}):Play()
game:GetService("TweenService"):Create(Frame,TweenInfo.new(0.5,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{BackgroundTransparency = 1}):Play()
game:GetService("TweenService"):Create(Sound2,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut,0,false),{Volume= 0}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(0,0,0,0)}):Play()
wait(0.1)
game:GetService("TweenService"):Create(Static,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,0,false),{Position= UDim2.new(-1,0,0,0)}):Play()
Gui:Destroy()
wait(0.5)
end)

entity:SetCallback("OnDespawned", function()
end)

entity:Run()
