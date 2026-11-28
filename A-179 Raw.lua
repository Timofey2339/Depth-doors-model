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
        local model = workspace:FindFirstChild("A-179", 5)
        if model then model:Destroy() end
    end
end)

local roomConn = currentRooms.ChildAdded:Connect(function(child)
    if child.Name == "50" then
        shouldCancel = true
        local model = workspace:FindFirstChild("A-179", 5)
        if model then model:Destroy() end
    end
end)
	
local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
local camara = game.Workspace.CurrentCamera
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf) camara.CFrame = camara.CFrame * shakeCf end)
camShake:Start() 
camShake:ShakeOnce(10, 4, 5, 8, 30, 30) 
task.wait(13)
local Warneffect = Instance.new("ColorCorrectionEffect",game.Lighting)
    Warneffect.Name = "Warn" 
    Warneffect.TintColor = Color3.fromRGB(0, 0, 0) Warneffect.Saturation = -1 Warneffect.Contrast = 1
game.TweenService:Create(Warneffect,TweenInfo.new(2),{TintColor = Color3.fromRGB(255, 255, 255),Saturation = 0, Contrast = 0}):Play()
   local SpawnSound = Instance.new("Sound")
  local Effect1 = Instance.new("FlangeSoundEffect")
  local Effect2 = Instance.new("PitchShiftSoundEffect")
    SpawnSound.PlaybackSpeed = 2
    SpawnSound.SoundId = "rbxassetid://2306939610"
    SpawnSound.Volume = 10
    SpawnSound.Parent = workspace
    Effect1.Depth = 1
    Effect1.Mix = 1
    Effect1.Priority = 0
    Effect1.Rate = 20
    Effect1.Parent = SpawnSound
    Effect2.Priority = 0
    Effect2.Octave = 0.5
    Effect2.Parent = SpawnSound
    SpawnSound:Play()

local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()	
local entity = spawner.Create({
        Entity = {
            Name = "A-179",
            Asset = "rbxassetid://91658521013777",
            HeightOffset = 0
        },
        Lights = {
            Flicker = { Enabled = false, Duration = 12},
            Shatter = true, Repair = true
        },
        Earthquake = { Enabled = false },
        CameraShake = { Enabled = true, Range = 100, Values = {0.1, 0.1, 0.1, 0.1} },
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
        Movement = { Speed = 50, Delay = 4, Reversed = true },
        Rebounding = { Enabled = false, Type = "Ambush", Min = 1, Max = 1, Delay = 1.0 },
        Damage = { Enabled = true, Range = 40, Amount = 50 },
        Crucifixion = { Enabled = true, Range = 40, Resist = false, Break = true },
        Death = {
            Type = "Curious",
            Hints = {"You died by A-179", "If camera starts to shake long time its means he comes", "when this happens hide","be careful"}, 
            Cause = "A-179"
        }
    })

    entity:SetCallback("OnSpawned", function()
    if typeof(SetAtmosphere) == "function" then
        SetAtmosphere(Color3.fromRGB(100, 150, 255), 0.5)
    end

    local model = game.Workspace:WaitForChild("A-179", 5)
    
    if model then
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end

        task.spawn(function()
            local rushMoving = model:FindFirstChild("RushMoving")
            local attachment = rushMoving and rushMoving:FindFirstChild("Attachment")
            local face = attachment and attachment:FindFirstChild("face")

            if face then
                local textures = {
                    "http://www.roblox.com/asset/?id=12931164055",
                    "http://www.roblox.com/asset/?id=12796977040",
                    "http://www.roblox.com/asset/?id=13255303816",
                    "http://www.roblox.com/asset/?id=13191657505",
                    "http://www.roblox.com/asset/?id=13016920217"
                }
                while model and model.Parent == game.Workspace do
                    for _, textureId in ipairs(textures) do
                        if not model or model.Parent ~= game.Workspace then break end
                        face.Texture = textureId
                        task.wait(0.1)
                    end
                end
            end
        end)
    end
end)

entity:SetCallback("OnDamagePlayer", function(newHealth)
    local plr = game.Players.LocalPlayer
    local char = plr.Character
    local humRoot = char and char:FindFirstChild("HumanoidRootPart")
    
    if humRoot then
        humRoot.Anchored = false
    end

    local DamageBlur = Instance.new("BlurEffect")
    DamageBlur.Parent = game.Lighting
    DamageBlur.Enabled = true
    DamageBlur.Size = 56
    
    task.wait(0.01)
    game:GetService("TweenService"):Create(DamageBlur, TweenInfo.new(20), {Size = 0}):Play()
    
    local camara = game.Workspace.CurrentCamera
    local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf) 
        camara.CFrame = camara.CFrame * shakeCf 
    end)
    camShake:Start() 
    camShake:ShakeOnce(5, 5, 5, 5, 5, 5)

    if newHealth == 0 then
        local JumpscareGui = Instance.new("ScreenGui")
        local Background = Instance.new("Frame")
        local Face = Instance.new("ImageLabel")
        local SizeValue = Instance.new("NumberValue")

        SizeValue.Name = "SizeValue"
        SizeValue.Value = 0.3

        JumpscareGui.Name = "Jumpscare"
        JumpscareGui.IgnoreGuiInset = true
        JumpscareGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        JumpscareGui.Parent = plr:WaitForChild("PlayerGui")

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
        Face.Size = UDim2.new(0.25, 0, 0.3, 0)
        Face.Image = "http://www.roblox.com/asset/?id=12931164055"

        local scare = Instance.new("Sound")
        scare.Parent = Background
        scare.Name = "Jumpscare"
        scare.SoundId = "rbxassetid://130586258888902"
        scare.PlaybackSpeed = 3
        scare.Volume = 7

        local shift = Instance.new("PitchShiftSoundEffect")
        shift.Octave = 0.5
        shift.Parent = scare

        local distort = Instance.new("DistortionSoundEffect")
        distort.Parent = scare
        distort.Level = 0.98

        Background.Parent = JumpscareGui
        Face.Parent = Background
        SizeValue.Parent = Background

        SizeValue.Value = -0.05
        scare:Play()
        
        local u2 = Random.new()
        local function v3()
            local v4 = math.random(1, 3)
            if v4 == 1 then
                Background.BackgroundColor3 = Color3.new(0, 0, 0)
                Face.ImageColor3 = Color3.new(1, 1, 1)
            end
            if v4 == 2 then
                Background.BackgroundColor3 = Color3.new(1, 1, 1)
                Face.ImageColor3 = Color3.new(0, 0, 0)
            end
            if v4 == 3 then
                Background.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
                Face.ImageColor3 = Color3.new(0, 0, 0)
            end
            Face.Position = UDim2.new(u2:NextNumber(0.35, 0.65), 0, u2:NextNumber(0.35, 0.65), 0)
            Face.Size = Face.Size + UDim2.new(SizeValue.Value, 0, SizeValue.Value / 2, 0)
            Face.Rotation = math.random(-50, 50)
        end
        
        for v5 = 1, 30 do
            v3()
            SizeValue.Value = SizeValue.Value + 0.01
            task.wait(0.01)
        end
        Background.Visible = false
    else
        task.delay(1, function()
            if humRoot then
                humRoot.Anchored = false
            end
        end)
    end
end)
    entity:SetCallback("OnDespawned", function() ClearAtmosphere() end)
    entity:Run()
