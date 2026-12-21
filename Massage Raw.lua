local screengui = Instance.new("ScreenGui")
screengui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
screengui.IgnoreGuiInset = true
local Frame = Instance.new("Frame")
Frame.Parent = screengui
Frame.AnchorPoint = Vector2.new(0.5,0.5)
Frame.Position = UDim2.new(0.5,0,0.5,0)
Frame.Size = UDim2.new(1,0,1,0)
Frame.BackgroundTransparency = 1
local textlabel = Instance.new("TextLabel")
textlabel.Parent = Frame
textlabel.Text = "Credits:"
textlabel.TextScaled = true
textlabel.Size = UDim2.new(0, 184, 0, 30)
textlabel.Position = UDim2.new(0.191, 0, 0.278, 0)
textlabel.AnchorPoint = Vector2.new(0.5,0.5)
textlabel.BackgroundTransparency = 1
textlabel.TextTransparency = 1
textlabel.TextColor3 = Color3.fromRGB(255, 214, 156)
local Line = Instance.new("TextLabel")
Line.Parent = Frame
Line.Text = "LineIdk"
Line.TextScaled = true
Line.Size = UDim2.new(0, 0, 0.005, 0)
Line.Position = UDim2.new(0.191, 0, 0.307, 0)
Line.AnchorPoint = Vector2.new(0.5,0.5)
Line.BackgroundTransparency = 1
Line.TextTransparency = 1
Line.BackgroundColor3 = Color3.fromRGB(255, 214, 156)
local LineCorncer = Instance.new("UICorner")
LineCorncer.Parent = Line
LineCorncer.CornerRadius = UDim.new(0,50)
local ModeNameText = Instance.new("TextLabel")
ModeNameText.Parent = Frame
ModeNameText.Text = "Doors: Particulate Mode"
ModeNameText.TextScaled = true
ModeNameText.Size = UDim2.new(0, 252, 0, 30)
ModeNameText.Position = UDim2.new(0.19, 0, 0.231, 0)
ModeNameText.AnchorPoint = Vector2.new(0.5,0.5)
ModeNameText.BackgroundTransparency = 1
ModeNameText.TextTransparency = 1
ModeNameText.TextColor3 = Color3.fromRGB(255, 214, 156)
local ModeNameTextColor = Instance.new("UIGradient")
ModeNameTextColor.Parent = ModeNameText
ModeNameTextColor.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
	ColorSequenceKeypoint.new(0.397, Color3.fromRGB(129, 0, 2)),
	ColorSequenceKeypoint.new(0.755, Color3.fromRGB(255, 214, 156)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 214, 156))
}
ModeNameTextColor.Rotation = 55
local OwnerNick1 = Instance.new("TextLabel")
OwnerNick1.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
OwnerNick1.Parent = Frame
OwnerNick1.Text = "Timofey2339: Scripter, Modeller, Entity Mechanic"
OwnerNick1.TextScaled = true
OwnerNick1.Size = UDim2.new(0, 362, 0, 24)
OwnerNick1.Position = UDim2.new(0.218, 0, 0.343, 0)
OwnerNick1.AnchorPoint = Vector2.new(0.5,0.5)
OwnerNick1.BackgroundTransparency = 1
OwnerNick1.TextTransparency = 1
OwnerNick1.TextColor3 = Color3.fromRGB(255, 255, 255)
local OwnerNick1Color = Instance.new("UIGradient")
OwnerNick1Color.Parent = OwnerNick1
OwnerNick1Color.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
	ColorSequenceKeypoint.new(0.288, Color3.fromRGB(255, 255, 0)),
	ColorSequenceKeypoint.new(0.295, Color3.fromRGB(255, 214, 156)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 214, 156))
}
local OwnerNick2 = Instance.new("TextLabel")
OwnerNick2.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Italic)
OwnerNick2.Parent = Frame
OwnerNick2.Text = "Jabiss#1517: For Dread Idea"
OwnerNick2.TextScaled = true
OwnerNick2.Size = UDim2.new(0, 362, 0, 24)
OwnerNick2.Position = UDim2.new(0.196, 0, 0.401, 0)
OwnerNick2.AnchorPoint = Vector2.new(0.5,0.5)
OwnerNick2.BackgroundTransparency = 1
OwnerNick2.TextTransparency = 1
OwnerNick2.TextColor3 = Color3.fromRGB(255, 255, 255)
local OwnerNick2Color = Instance.new("UIGradient")
OwnerNick2Color.Parent = OwnerNick2
OwnerNick2Color.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)),
	ColorSequenceKeypoint.new(0.472, Color3.fromRGB(85, 0, 127)),
	ColorSequenceKeypoint.new(0.484, Color3.fromRGB(255, 214, 156)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 214, 156))
}
local intromusic = Instance.new("Sound")
intromusic.Name = "HCRIntro"
intromusic.Parent = Frame
intromusic.SoundId = "rbxassetid://96086742019176"
wait(0.1)
        local Url = "https://github.com/Timofey2339/Depth-doors-model/raw/refs/heads/main/HCR%20Intro.mp3"
        local AssetName = "HCRIntro"

        if not isfile(AssetName..".mp3") then 
            writefile(AssetName..".mp3", game:HttpGet(Url)) 
        end

        local Music = intromusic
        if intromusic then
            local Sound = Frame:FindFirstChild(AssetName) or Instance.new("Sound")
            Sound.Name = AssetName
            Sound.Parent = Frame
            Sound.SoundId = getcustomasset(AssetName..".mp3", true)
            Sound.Looped = false
            Sound.Volume = 1
            Sound.TimePosition = 0
            Sound:Play()
        end
wait(0.1)
if intromusic.IsLoaded == false then
	intromusic.Loaded:Wait()
end
if intromusic.IsLoaded == true then
	intromusic:Play()
	wait(7.55)
	game:GetService("TweenService"):Create(Line, TweenInfo.new(0.9), {BackgroundTransparency = 0}):Play()
	game:GetService("TweenService"):Create(Line, TweenInfo.new(1.5), {Size = UDim2.new(0, 190, 0.005, 0)}):Play()
	game:GetService("TweenService"):Create(textlabel, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
	game:GetService("TweenService"):Create(ModeNameText, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
	game:GetService("TweenService"):Create(textlabel, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
	game:GetService("TweenService"):Create(OwnerNick1, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
	game:GetService("TweenService"):Create(OwnerNick2, TweenInfo.new(1.5), {TextTransparency = 0}):Play()
	wait(15)
	game:GetService("TweenService"):Create(Line, TweenInfo.new(15), {BackgroundTransparency = 1}):Play()
	game:GetService("TweenService"):Create(Line, TweenInfo.new(15), {Size = UDim2.new(0, 190, 0.005, 0)}):Play()
	game:GetService("TweenService"):Create(textlabel, TweenInfo.new(15), {TextTransparency = 1}):Play()
	game:GetService("TweenService"):Create(ModeNameText, TweenInfo.new(15), {TextTransparency = 1}):Play()
	game:GetService("TweenService"):Create(textlabel, TweenInfo.new(15), {TextTransparency = 1}):Play()
	game:GetService("TweenService"):Create(OwnerNick1, TweenInfo.new(15), {TextTransparency = 1}):Play()
	game:GetService("TweenService"):Create(OwnerNick2, TweenInfo.new(15), {TextTransparency = 1}):Play()
end
