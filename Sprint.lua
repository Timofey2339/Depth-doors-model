local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local WHITE = Color3.fromRGB(255, 255, 255)
local BROWN = Color3.fromRGB(56, 46, 39)
local BEIGE = Color3.fromRGB(213, 185, 158)
local TRANSPARENT = 1

local function createGuiElement(className, properties)
	local element = Instance.new(className)
	for property, value in pairs(properties) do
		element[property] = value
	end
	return element
end

local StaminaGui = createGuiElement("ScreenGui", {Name = "StaminaGui", Parent = Parent, Enabled = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling})
local Sprint = createGuiElement("Frame", {Name = "Sprint", Parent = StaminaGui, AnchorPoint = Vector2.new(0, 1), BackgroundColor3 = WHITE, BackgroundTransparency = TRANSPARENT, Position = UDim2.new(0.93, 0, 0.5, 0), Size = UDim2.new(0.056, 0, 0.076, 0), SizeConstraint = Enum.SizeConstraint.RelativeYY, ZIndex = 1005})
local ImageLabel = createGuiElement("ImageLabel", {Parent = Sprint, BackgroundColor3 = BEIGE, Size = UDim2.new(1, 0, 1, 0), SizeConstraint = Enum.SizeConstraint.RelativeYY, Visible = false})
local Bar = createGuiElement("Frame", {Name = "Bar", Parent = Sprint, AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = BROWN, BackgroundTransparency = 0.7, Position = UDim2.new(-3, 0, 6, 0), Size = UDim2.new(5, 0, 0.3, 0), ZIndex = 0})
local Fill = createGuiElement("Frame", {Name = "Fill", Parent = Bar, AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = BEIGE, Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 1, 0), ZIndex = 2})

local RunButton = createGuiElement("TextButton", {
	Parent = StaminaGui,
	Text = "Sprint",
	Size = UDim2.new(0.1, 0, 0.1, 0),
	Position = UDim2.new(0.9, 0, 0.5, 0),
	BackgroundColor3 = BEIGE,
	TextColor3 = BROWN,
	Font = Enum.Font.SourceSans,
	TextScaled = true,
	Visible = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
})
local RunButtonCorner = createGuiElement("UICorner", {CornerRadius = UDim.new(0.25, 0), Parent = RunButton})

local function updateButtonVisibility()
	RunButton.Visible = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end

UserInputService:GetPropertyChangedSignal("TouchEnabled"):Connect(updateButtonVisibility)
UserInputService:GetPropertyChangedSignal("KeyboardEnabled"):Connect(updateButtonVisibility)

local Plr = Players.LocalPlayer
local Char = Plr.Character or Plr.CharacterAdded:Wait()
local Hum = Char:WaitForChild("Humanoid")
local Camera = workspace.CurrentCamera

local stamina, staminaMax = 100, 100
local cooldown = false
local isSprinting = false
local holdingQ = false
local sprintSession = 0

local function isMoving()
	return Hum and Hum.Health > 0 and Hum.MoveDirection.Magnitude > 0.01
end

local ModuleScripts = {
	MainGame = require(Plr.PlayerGui.MainUI.Initiator.Main_Game),
}

local nIdx; nIdx = hookmetamethod(game, "__newindex", newcclosure(function(t, k, v)
	if k == "WalkSpeed" then
		if ModuleScripts.MainGame.chase then
			v = ModuleScripts.MainGame.crouching and 16 or 20
		elseif ModuleScripts.MainGame.crouching then
			v = 8
		else
			v = isSprinting and 20 or 15
		end
	end
	return nIdx(t, k, v)
end))

local zerostamtween = TweenService:Create(ImageLabel, TweenInfo.new(12), {ImageTransparency = 0})
local currentFov = 70
local sprintFovActive = false
local returnFovActive = false

local function smoothStepFov(cam, goal, speed, dt)
	local alpha = 1 - math.exp(-speed * dt)
	currentFov = currentFov + (goal - currentFov) * alpha
	if math.abs(goal - currentFov) < 0.02 then
		currentFov = goal
	end
	cam.FieldOfView = currentFov
end

local function regenStamina(sessionId)
	task.spawn(function()
		while not isSprinting and not cooldown and sprintSession == sessionId and stamina < staminaMax do
			stamina = math.min(stamina + 1, staminaMax)
			Fill.Size = UDim2.new(1 * stamina / staminaMax, 1, 1, 0)
			task.wait(0.14)
		end
	end)
end

local function stopSprint()
	if not isSprinting then return end
	sprintSession += 1
	local sessionId = sprintSession
	isSprinting = false
	zerostamtween:Pause()
	Hum:SetAttribute("SpeedBoost", 0)
	Hum.WalkSpeed = 15
	TweenService:Create(ImageLabel, TweenInfo.new(1), {ImageTransparency = 1}):Play()
	regenStamina(sessionId)
end

local function startSprint()
	if cooldown or isSprinting or not isMoving() then return end

	sprintSession += 1
	local sessionId = sprintSession
	isSprinting = true
	Hum:SetAttribute("SpeedBoost", 4)
	zerostamtween:Play()

	task.spawn(function()
		while isSprinting and sprintSession == sessionId and isMoving() and stamina > 0 do
			Hum.WalkSpeed = 20
			stamina = math.max(stamina - 1, 0)
			Fill.Size = UDim2.new(1 * stamina / staminaMax, 1, 1, 0)
			task.wait(0.1)
		end

		if sprintSession ~= sessionId then return end

		zerostamtween:Pause()
		isSprinting = false
		Hum:SetAttribute("SpeedBoost", 0)
		Hum.WalkSpeed = 15
		TweenService:Create(ImageLabel, TweenInfo.new(1), {ImageTransparency = 1}):Play()

		if stamina == 0 then
			ModuleScripts.MainGame.caption("You're Exhausted", true)
			local noStaminaSound = Instance.new("Sound", workspace)
			noStaminaSound.SoundId = "rbxassetid://199696655"
			noStaminaSound.Volume = 0.8
            noStaminaSound.TimePosition = 38
			noStaminaSound.PlayOnRemove = true
			noStaminaSound:Destroy()
			cooldown = true
			TweenService:Create(ImageLabel, TweenInfo.new(0.3), {ImageTransparency = 0}):Play()
			wait(0.3)
			TweenService:Create(ImageLabel, TweenInfo.new(10), {ImageTransparency = 1}):Play()
			for i = 1, staminaMax, 1 do
				if sprintSession ~= sessionId then return end
				stamina = i
				Fill.Size = UDim2.new(1 * stamina / staminaMax, 1, 1, 0)
				task.wait(0.14)
			end
			cooldown = false
		else
			cooldown = false
			regenStamina(sessionId)
		end
	end)
end

local function toggleSprint()
	if cooldown then return end

	if isSprinting then
		stopSprint()
	elseif isMoving() then
		startSprint()
	end
end

RunService:BindToRenderStep("SprintSmoothFov", Enum.RenderPriority.Camera.Value + 1, function(dt)
	if holdingQ and not isSprinting and not cooldown and isMoving() then
		startSprint()
	end

	local cam = workspace.CurrentCamera
	if not cam then return end

	if isSprinting then
		sprintFovActive = true
		returnFovActive = false
		smoothStepFov(cam, 85, 12, dt)
	else
		if sprintFovActive then
			sprintFovActive = false
			returnFovActive = true
		end
		if returnFovActive then
			smoothStepFov(cam, 70, 8, dt)
			if math.abs(70 - currentFov) < 0.02 then
				returnFovActive = false
			end
		end
	end
end)

RunButton.MouseButton1Click:Connect(toggleSprint)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.Q then
		holdingQ = true
		startSprint()
	end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
	if input.KeyCode == Enum.KeyCode.Q then
		holdingQ = false
		stopSprint()
	end
end)

Hum:SetAttribute("SpeedBoost", 0)
Hum.WalkSpeed = 15
if Camera then
	Camera.FieldOfView = 70
end
