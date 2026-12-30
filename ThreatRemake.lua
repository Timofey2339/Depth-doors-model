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
        local model = workspace:FindFirstChild("Threat", 5)
        if model then model:Destroy() end
    end
end)

local roomConn = currentRooms.ChildAdded:Connect(function(child)
    if child.Name == "50" then
        shouldCancel = true
        local model = workspace:FindFirstChild("Threat", 5)
        if model then model:Destroy() end
    end
end)
	
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()	

local function setCharacterInvisible(invisible)
    local char = game.Players.LocalPlayer.Character
    if not char then return end

    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") or part:IsA("Decal") then
            if invisible then
                if not part:GetAttribute("SavedTransparency") then
                    part:SetAttribute("SavedTransparency", part.Transparency)
                end
                part.Transparency = 1
            else
                local saved = part:GetAttribute("SavedTransparency")
                if saved then
                    part.Transparency = saved
                else
                    part.Transparency = 0
                end
            end
        end
    end
end

local entity = spawner.Create({
        Entity = {
            Name = "Threat",
            Asset = "rbxassetid://110309329554634",
            HeightOffset = 0
        },
        Lights = {
            Flicker = { Enabled = false, Duration = 6},
            Shatter = false, Repair = false
        },
        Earthquake = { Enabled = true },
        CameraShake = { Enabled = false, Range = 100, Values = {0.1, 0.1, 0.1, 0.1} },
        Movement = { Speed = 150, Delay = 3.5, Reversed = false },
        Rebounding = { Enabled = true, Type = "Ambush", Min = 4, Max = 4, Delay = 1.0 },
        Damage = { Enabled = true, Range = 40, Amount = 1 },
        Crucifixion = { Enabled = true, Range = 40, Resist = false, Break = true },
        Death = {
            Type = "Curious",
            Hints = {"You died by Threat", "Threat like Ambush but faster", "he can rebound 3 times","be careful next time"}, 
            Cause = "Threat"
        }
    })

entity:SetCallback("OnSpawned", function()
	game.Workspace:FindFirstChild("Threat").RushNew.PlaySound:Stop()
	game.Workspace:FindFirstChild("Threat").RushNew.Footsteps:Stop()
	local spawns = Instance.new("Sound")
	spawns.Parent = game.Workspace
	spawns.SoundId = "rbxassetid://112146548623599"
	spawns:Play()
	local color = Instance.new("ColorCorrectionEffect")
	color.Saturation = -0.1
	color.Contrast = 0.1
	color.Brightness = 0
	color.TintColor = Color3.fromRGB(255, 108, 208)
	color.Parent = game:GetService("Lighting")
	wait(3)
	game:GetService("TweenService"):Create(color, TweenInfo.new(6, Enum.EasingStyle.Quad), {TintColor = Color3.fromRGB(255, 255, 255)}):Play()
	game:GetService("TweenService"):Create(color, TweenInfo.new(6, Enum.EasingStyle.Quad), {Saturation = 0}):Play()
	game:GetService("TweenService"):Create(color, TweenInfo.new(6, Enum.EasingStyle.Quad), {Brightness = 0}):Play()
	game:GetService("TweenService"):Create(color, TweenInfo.new(6, Enum.EasingStyle.Quad), {Contrast = 0}):Play()
	spawns:Destroy()
	game.Workspace:FindFirstChild("Threat").RushNew.PlaySound:Play()
	game.Workspace:FindFirstChild("Threat").RushNew.Footsteps:Play()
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
game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
local camera = game.Workspace.CurrentCamera

game:GetService("TweenService"):Create(game.Workspace:FindFirstChild("Threat").RushNew, TweenInfo.new(9999999), {CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame}):Play()

local TweenService = game:GetService("TweenService")
local monsterPart = workspace:FindFirstChild("Threat") and workspace.Threat:FindFirstChild("RushNew")


if monsterPart then

    local targetCFrame = CFrame.lookAt(camera.CFrame.Position, monsterPart.Position)
    local tween = TweenService:Create(camera, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {CFrame = targetCFrame})
    tween:Play()
    
    tween.Completed:Wait()
end
local camera = workspace.CurrentCamera
local fixedCamPos = camera.CFrame.Position
local startTime = tick()

local cameraConnection
cameraConnection = game:GetService("RunService").RenderStepped:Connect(function()
    if tick() - startTime < 7.2 then
        if monsterPart and monsterPart.Parent then
            camera.CameraType = Enum.CameraType.Scriptable
            camera.CFrame = CFrame.lookAt(fixedCamPos, monsterPart.Position)
        end
    else
    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
        cameraConnection:Disconnect()
        game.Players.LocalPlayer.Character.Humanoid.Health = 0
        game.Workspace:FindFirstChild("Threat").Despawn:Stop()
		game.ReplicatedStorage.GameStats["Player_" .. game.Players.LocalPlayer.Name]["Total"].DeathCause.Value = "Threat Remake"
        wait(0.1)
        game.Workspace:FindFirstChild("Threat"):Destroy()
        game.SoundService.AmbientReverb = Enum.ReverbType.NoReveb
    end
end)
game.SoundService.AmbientReverb = Enum.ReverbType.Arena
game:GetService("TweenService"):Create(game.Workspace:FindFirstChild("Threat").RushNew.Attachment.ParticleEmitter, TweenInfo.new(0.5), {TimeScale = 0}):Play()
game:GetService("TweenService"):Create(game.Workspace:FindFirstChild("Threat").RushNew.Attachment.ParticleEmitter2, TweenInfo.new(0.5), {TimeScale = 0}):Play()
game:GetService("TweenService"):Create(game.Workspace:FindFirstChild("Threat").RushNew.Attachment.Rays, TweenInfo.new(0.5), {TimeScale = 0}):Play()
game.Workspace:FindFirstChild("Threat").RushNew.PlaySound.Volume = 4
game.Workspace:FindFirstChild("Threat").RushNew.Footsteps.Volume = 0
wait(0.2)
game.Workspace:FindFirstChild("Threat").RushNew.PlaySound.Volume = 0
wait(0.7)
setCharacterInvisible(true)
local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera
local random = Random.new()

local X, Y, Z = 0.03, 0.03, 0.03
local startTime = tick()
local fixedCamPos = camera.CFrame.Position

camera.CameraType = Enum.CameraType.Scriptable

local shakeConnection
shakeConnection = RunService.RenderStepped:Connect(function()
    if monsterPart and monsterPart.Parent and (tick() - startTime < 3.2) then
        camera.CameraType = Enum.CameraType.Scriptable
        local baseLook = CFrame.lookAt(fixedCamPos, monsterPart.Position)
        local shakeOffset = CFrame.new(random:NextNumber(-X, X), random:NextNumber(-Y, Y), random:NextNumber(-Z, Z)) 
                          * CFrame.Angles(random:NextNumber(-X, X), random:NextNumber(-Y, Y), random:NextNumber(-Z, Z))
        
        camera.CFrame = baseLook * shakeOffset
    else
        shakeConnection:Disconnect()
    end
    wait(0.1)
    local lockStartTime = tick()
local lockConnection
lockConnection = RunService.RenderStepped:Connect(function()
    if monsterPart and monsterPart.Parent and (tick() - lockStartTime < 3.25) then
        camera.CameraType = Enum.CameraType.Scriptable
        camera.CFrame = CFrame.lookAt(fixedCamPos, monsterPart.Position)
    else
        lockConnection:Disconnect()
        game.Players.LocalPlayer.Character.Humanoid.Health = 0
    end
end)
end)
camera.CameraType = Enum.CameraType.Custom
wait(0.01)
end)

    entity:SetCallback("OnDespawned", function()
local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
local camara = game.Workspace.CurrentCamera
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf) camara.CFrame = camara.CFrame * shakeCf end)
camShake:Start() 
camShake:ShakeOnce(10, 3, 0.1, 6, 2, 0.5) 
	end)
    entity:Run()
