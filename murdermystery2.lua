--[[
    MM2 | FINAL HUB V11 (Fix All)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    EspEnabled = false,
    KillAll = false,
    KillMurderer = false,
    AimbotEnabled = false,
    WallCheck = true,
    SelectedTarget = nil,
    CurrentTrack = "79152516984660" -- Трек по умолчанию
}

local Tracks = {
    --==================================================
-- MM2 MUSIC PLAYER V2
-- ROBLOX STUDIO
--==================================================

local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")

local gui = script.Parent

-- Удаляем предыдущую копию плеера
local old = gui:FindFirstChild("MusicPlayer")
if old then
    old:Destroy()
end

local oldSound = SoundService:FindFirstChild("MusicPlayerSound")
if oldSound then
    oldSound:Destroy()
end

local tracks = {
    {name = "TOMA FUNK", id = "129098116998483"},
    {name = "AURA", id = "95131770144654"},
    {name = "Roblox Phonk", id = "136932193331774"},
    {name = "FUNK FESTA", id = "103409297553965"},
    {name = "67 Kid Phonk", id = "125476440612900"},
    {name = "Drift Night", id = "85735197482652"},
    {name = "Rat Dance", id = "119598380829349"},
    {name = "Shadow Phonk", id = "77701977147898"},
    {name = "Tiki Tiki Funk", id = "128510578554487"},
    {name = "Miguel Phonk", id = "92299938059573"},
    {name = "Phonk Vibe", id = "17422173467"},
    {name = "Metamorphosis", id = "15689451063"},
    {name = "Tung Tung Sahur", id = "128438366056581"},
    {name = "Football Edit", id = "140504265985079"},
    {name = "Brazilian Phonk Fiesta", id = "125498129824026"}
}

local main = Instance.new("Frame")
main.Name = "MusicPlayer"
main.Size = UDim2.fromOffset(330, 470)
main.Position = UDim2.new(0.5, -165, 0.5, -235)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "MUSIC PLAYER"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.GothamBlack
title.TextSize = 20
title.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 48)
status.BackgroundTransparency = 1
status.Text = "Выбери трек"
status.TextColor3 = Color3.fromRGB(220, 220, 220)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = main

local sound = Instance.new("Sound")
sound.Name = "MusicPlayerSound"
sound.Volume = 0.5
sound.Looped = true
sound.Parent = SoundService

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 0, 270)
scroll.Position = UDim2.fromOffset(10, 82)
scroll.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 5
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new()
scroll.Parent = main

Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 7)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local selected = false
local selectedName = ""

for index, track in ipairs(tracks) do
    local button = Instance.new("TextButton")
    button.Name = "Track_" .. index
    button.LayoutOrder = index
    button.Size = UDim2.new(1, -10, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    button.Text = track.name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)

    button.MouseButton1Click:Connect(function()
        selected = true
        selectedName = track.name

        sound:Stop()
        sound.SoundId = "rbxassetid://" .. track.id
        status.Text = "Загрузка: " .. track.name

        local success = pcall(function()
            ContentProvider:PreloadAsync({sound})
        end)

        if not success then
            status.Text = "Ошибка загрузки аудио"
            return
        end

        sound:Play()
        status.Text = "Сейчас играет: " .. track.name
    end)
end

local stop = Instance.new("TextButton")
stop.Size = UDim2.fromOffset(145, 35)
stop.Position = UDim2.fromOffset(10, 365)
stop.BackgroundColor3 = Color3.fromRGB(180, 35, 35)
stop.Text = "STOP MUSIC"
stop.TextColor3 = Color3.new(1, 1, 1)
stop.Font = Enum.Font.GothamBold
stop.TextSize = 13
stop.Parent = main

Instance.new("UICorner", stop).CornerRadius = UDim.new(0, 5)

stop.MouseButton1Click:Connect(function()
    sound:Stop()
    status.Text = "Музыка остановлена"
end)

local play = Instance.new("TextButton")
play.Size = UDim2.fromOffset(145, 35)
play.Position = UDim2.fromOffset(165, 365)
play.BackgroundColor3 = Color3.fromRGB(35, 130, 65)
play.Text = "PLAY MUSIC"
play.TextColor3 = Color3.new(1, 1, 1)
play.Font = Enum.Font.GothamBold
play.TextSize = 13
play.Parent = main

Instance.new("UICorner", play).CornerRadius = UDim.new(0, 5)

play.MouseButton1Click:Connect(function()
    if selected then
        sound:Play()
        status.Text = "Сейчас играет: " .. selectedName
    else
        status.Text = "Сначала выбери трек"
    end
end)

local volumeLabel = Instance.new("TextLabel")
volumeLabel.Size = UDim2.fromOffset(65, 25)
volumeLabel.Position = UDim2.fromOffset(10, 415)
volumeLabel.BackgroundTransparency = 1
volumeLabel.Text = "Громкость"
volumeLabel.TextColor3 = Color3.new(1, 1, 1)
volumeLabel.Font = Enum.Font.Gotham
volumeLabel.TextSize = 11
volumeLabel.Parent = main

local volume = Instance.new("TextBox")
volume.Size = UDim2.fromOffset(70, 25)
volume.Position = UDim2.fromOffset(85, 415)
volume.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
volume.Text = "50"
volume.TextColor3 = Color3.new(1, 1, 1)
volume.Font = Enum.Font.GothamBold
volume.TextSize = 12
volume.ClearTextOnFocus = false
volume.Parent = main

Instance.new("UICorner", volume).CornerRadius = UDim.new(0, 5)

volume.FocusLost:Connect(function()
    local value = tonumber(volume.Text)

    if value then
        value = math.clamp(value, 0, 100)
        sound.Volume = value / 100
        volume.Text = tostring(value)
    else
        volume.Text = tostring(math.floor(sound.Volume * 100))
    end
end)
}

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "MM2_Final_V11"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 500)
main.Position = UDim2.new(0.5, -160, 0.5, -250)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
title.Text = "  MM2 FINAL V11"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 25, 0, 25)
minBtn.Position = UDim2.new(1, -60, 0, 7.5)
minBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
minBtn.Font = Enum.Font.GothamBold
minBtn.Parent = main
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 4)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -30, 0, 7.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = main
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 4)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)

local floatBtn = Instance.new("TextButton")
floatBtn.Size = UDim2.new(0, 60, 0, 60)
floatBtn.Position = UDim2.new(0, 20, 0.5, -30)
floatBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
floatBtn.Text = "MM2"
floatBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
floatBtn.Font = Enum.Font.GothamBlack
floatBtn.Visible = false
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

-- Перетаскивание кружка
local dragging, dragInput, dragStart, startPos
floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = floatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
floatBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        floatBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

minBtn.MouseButton1Click:Connect(function() main.Visible = false; floatBtn.Visible = true end)
floatBtn.MouseButton1Click:Connect(function() 
    if not dragging then main.Visible = true; floatBtn.Visible = false end 
end)

-- Кнопки
local function createToggle(text, default, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
    local lbl = Instance.new("TextLabel", frame)
    lbl.Size = UDim2.new(1, -60, 1, 0); lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1; lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220); lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0, 50, 0, 22); btn.Position = UDim2.new(1, -55, 0.5, -11)
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"; btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

createToggle("ESP (Роли)", Config.EspEnabled, 45, function(v) Config.EspEnabled = v end)
createToggle("Aimbot (Резкий)", Config.AimbotEnabled, 85, function(v) Config.AimbotEnabled = v end)
createToggle("WallCheck", Config.WallCheck, 125, function(v) Config.WallCheck = v end)
createToggle("Kill All (Убийца)", Config.KillAll, 165, function(v) Config.KillAll = v end)
createToggle("Kill Murderer (Шериф)", Config.KillMurderer, 205, function(v) Config.KillMurderer = v end)

-- Музыка (Кнопки прямо в меню)
--==================================================
-- MM2 MUSIC PLAYER V2
-- ROBLOX STUDIO
--==================================================

local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")

local gui = script.Parent

-- Удаляем предыдущую копию плеера
local old = gui:FindFirstChild("MusicPlayer")
if old then
    old:Destroy()
end

local oldSound = SoundService:FindFirstChild("MusicPlayerSound")
if oldSound then
    oldSound:Destroy()
end

local tracks = {
    {name = "TOMA FUNK", id = "129098116998483"},
    {name = "AURA", id = "95131770144654"},
    {name = "Roblox Phonk", id = "136932193331774"},
    {name = "FUNK FESTA", id = "103409297553965"},
    {name = "67 Kid Phonk", id = "125476440612900"},
    {name = "Drift Night", id = "85735197482652"},
    {name = "Rat Dance", id = "119598380829349"},
    {name = "Shadow Phonk", id = "77701977147898"},
    {name = "Tiki Tiki Funk", id = "128510578554487"},
    {name = "Miguel Phonk", id = "92299938059573"},
    {name = "Phonk Vibe", id = "17422173467"},
    {name = "Metamorphosis", id = "15689451063"},
    {name = "Tung Tung Sahur", id = "128438366056581"},
    {name = "Football Edit", id = "140504265985079"},
    {name = "Brazilian Phonk Fiesta", id = "125498129824026"}
}

local main = Instance.new("Frame")
main.Name = "MusicPlayer"
main.Size = UDim2.fromOffset(330, 470)
main.Position = UDim2.new(0.5, -165, 0.5, -235)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "MUSIC PLAYER"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.GothamBlack
title.TextSize = 20
title.Parent = main

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 48)
status.BackgroundTransparency = 1
status.Text = "Выбери трек"
status.TextColor3 = Color3.fromRGB(220, 220, 220)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.Parent = main

local sound = Instance.new("Sound")
sound.Name = "MusicPlayerSound"
sound.Volume = 0.5
sound.Looped = true
sound.Parent = SoundService

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 0, 270)
scroll.Position = UDim2.fromOffset(10, 82)
scroll.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 5
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new()
scroll.Parent = main

Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 7)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = scroll

local selected = false
local selectedName = ""

for index, track in ipairs(tracks) do
    local button = Instance.new("TextButton")
    button.Name = "Track_" .. index
    button.LayoutOrder = index
    button.Size = UDim2.new(1, -10, 0, 32)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
    button.Text = track.name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)

    button.MouseButton1Click:Connect(function()
        selected = true
        selectedName = track.name

        sound:Stop()
        sound.SoundId = "rbxassetid://" .. track.id
        status.Text = "Загрузка: " .. track.name

        local success = pcall(function()
            ContentProvider:PreloadAsync({sound})
        end)

        if not success then
            status.Text = "Ошибка загрузки аудио"
            return
        end

        sound:Play()
        status.Text = "Сейчас играет: " .. track.name
    end)
end

local stop = Instance.new("TextButton")
stop.Size = UDim2.fromOffset(145, 35)
stop.Position = UDim2.fromOffset(10, 365)
stop.BackgroundColor3 = Color3.fromRGB(180, 35, 35)
stop.Text = "STOP MUSIC"
stop.TextColor3 = Color3.new(1, 1, 1)
stop.Font = Enum.Font.GothamBold
stop.TextSize = 13
stop.Parent = main

Instance.new("UICorner", stop).CornerRadius = UDim.new(0, 5)

stop.MouseButton1Click:Connect(function()
    sound:Stop()
    status.Text = "Музыка остановлена"
end)

local play = Instance.new("TextButton")
play.Size = UDim2.fromOffset(145, 35)
play.Position = UDim2.fromOffset(165, 365)
play.BackgroundColor3 = Color3.fromRGB(35, 130, 65)
play.Text = "PLAY MUSIC"
play.TextColor3 = Color3.new(1, 1, 1)
play.Font = Enum.Font.GothamBold
play.TextSize = 13
play.Parent = main

Instance.new("UICorner", play).CornerRadius = UDim.new(0, 5)

play.MouseButton1Click:Connect(function()
    if selected then
        sound:Play()
        status.Text = "Сейчас играет: " .. selectedName
    else
        status.Text = "Сначала выбери трек"
    end
end)

local volumeLabel = Instance.new("TextLabel")
volumeLabel.Size = UDim2.fromOffset(65, 25)
volumeLabel.Position = UDim2.fromOffset(10, 415)
volumeLabel.BackgroundTransparency = 1
volumeLabel.Text = "Громкость"
volumeLabel.TextColor3 = Color3.new(1, 1, 1)
volumeLabel.Font = Enum.Font.Gotham
volumeLabel.TextSize = 11
volumeLabel.Parent = main

local volume = Instance.new("TextBox")
volume.Size = UDim2.fromOffset(70, 25)
volume.Position = UDim2.fromOffset(85, 415)
volume.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
volume.Text = "50"
volume.TextColor3 = Color3.new(1, 1, 1)
volume.Font = Enum.Font.GothamBold
volume.TextSize = 12
volume.ClearTextOnFocus = false
volume.Parent = main

Instance.new("UICorner", volume).CornerRadius = UDim.new(0, 5)

volume.FocusLost:Connect(function()
    local value = tonumber(volume.Text)

    if value then
        value = math.clamp(value, 0, 100)
        sound.Volume = value / 100
        volume.Text = tostring(value)
    else
        volume.Text = tostring(math.floor(sound.Volume * 100))
    end
end)

-- Троллинг
local trollLabel = Instance.new("TextLabel", main)
trollLabel.Size = UDim2.new(1, -20, 0, 20); trollLabel.Position = UDim2.new(0, 10, 0, yOffset + 5)
trollLabel.BackgroundTransparency = 1; trollLabel.Text = "Троллинг (Fling):"
trollLabel.TextColor3 = Color3.fromRGB(255, 255, 255); trollLabel.Font = Enum.Font.GothamBold
trollLabel.TextXAlignment = Enum.TextXAlignment.Left

local targetBtn = Instance.new("TextButton", main)
targetBtn.Size = UDim2.new(1, -20, 0, 30); targetBtn.Position = UDim2.new(0, 10, 0, yOffset + 30)
targetBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50); targetBtn.Text = "Выбрать игрока"
targetBtn.TextColor3 = Color3.fromRGB(255, 255, 255); targetBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", targetBtn).CornerRadius = UDim.new(0, 6)

local playerList = Instance.new("ScrollingFrame", main)
playerList.Size = UDim2.new(1, -20, 0, 100); playerList.Position = UDim2.new(0, 10, 0, yOffset + 65)
playerList.BackgroundColor3 = Color3.fromRGB(20, 20, 25); playerList.Visible = false
Instance.new("UICorner", playerList).CornerRadius = UDim.new(0, 6)

targetBtn.MouseButton1Click:Connect(function()
    playerList.Visible = not playerList.Visible
    playerList:ClearAllChildren()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local opt = Instance.new("TextButton", playerList)
            opt.Size = UDim2.new(1, -10, 0, 25); opt.Position = UDim2.new(0, 5, 0, 5 + (#playerList:GetChildren() * 25))
            opt.BackgroundTransparency = 1; opt.Text = plr.Name
            opt.TextColor3 = Color3.fromRGB(255, 255, 255); opt.Font = Enum.Font.GothamBold
            opt.MouseButton1Click:Connect(function()
                Config.SelectedTarget = plr
                targetBtn.Text = "Цель: " .. plr.Name
                playerList.Visible = false
            end)
        end
    end
end)

local flingBtn = Instance.new("TextButton", main)
flingBtn.Size = UDim2.new(1, -20, 0, 35); flingBtn.Position = UDim2.new(0, 10, 0, yOffset + 170)
flingBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0); flingBtn.Text = "FLING (Улетит)"
flingBtn.TextColor3 = Color3.fromRGB(255, 255, 255); flingBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", flingBtn).CornerRadius = UDim.new(0, 6)

flingBtn.MouseButton1Click:Connect(function()
    if Config.SelectedTarget and Config.SelectedTarget.Character then
        local targetHrp = Config.SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        if targetHrp and LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = targetHrp.CFrame
            task.wait(0.1)
            local bodyVelocity = Instance.new("BodyVelocity", targetHrp)
            bodyVelocity.Velocity = Vector3.new(math.random(-9999, 9999), 9999, math.random(-9999, 9999))
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            task.wait(0.5)
            bodyVelocity:Destroy()
        end
    end
end)

-- ============================================================
--  ЛОГИКА
-- ============================================================
local currentSound = nil
task.spawn(function()
    while task.wait(1) do
        if Config.CurrentTrack then
            if not currentSound or not currentSound.IsPlaying then
                if currentSound then currentSound:Destroy() end
                currentSound = Instance.new("Sound", workspace)
                currentSound.SoundId = "rbxassetid://" .. Config.CurrentTrack
                currentSound.Volume = 1; currentSound:Play()
            end
        end
    end
end)

local espFolder = Instance.new("Folder", game.CoreGui)
espFolder.Name = "MM2_ESP"

local function getRole(plr)
    local bp = plr:FindFirstChild("Backpack")
    if bp and (bp:FindFirstChild("Knife") or bp:FindFirstChild("Revolver") or bp:FindFirstChild("Gun")) then return "Murderer" end
    return "Innocent"
end

task.spawn(function()
    while task.wait(1) do
        if Config.EspEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                    if not espFolder:FindFirstChild(plr.Name) then
                        local bb = Instance.new("BillboardGui", espFolder)
                        bb.Name = plr.Name; bb.Adornee = plr.Character.Head
                        bb.Size = UDim2.new(0, 100, 0, 50); bb.AlwaysOnTop = true
                        local txt = Instance.new("TextLabel", bb)
                        txt.Name = "Txt"; txt.Size = UDim2.new(1,0,1,0); txt.BackgroundTransparency = 1
                        txt.TextStrokeTransparency = 0; txt.Font = Enum.Font.GothamBold; txt.TextSize = 14
                    end
                    local bb = espFolder:FindFirstChild(plr.Name)
                    if bb and bb:FindFirstChild("Txt") then
                        local role = getRole(plr)
                        if role == "Murderer" then bb.Txt.Text = "MURDERER"; bb.Txt.TextColor3 = Color3.fromRGB(255,0,0)
                        else
                            local bp = plr:FindFirstChild("Backpack")
                            if bp and (bp:FindFirstChild("Revolver") or bp:FindFirstChild("Gun")) then bb.Txt.Text = "SHERIFF"; bb.Txt.TextColor3 = Color3.fromRGB(0,0,255)
                            else bb.Txt.Text = "INNOCENT"; bb.Txt.TextColor3 = Color3.fromRGB(0,255,0) end
                        end
                    end
                end
            end
        else espFolder:ClearAllChildren() end
    end
end)

local function isVisible(part)
    local ray = RaycastParams.new()
    ray.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    ray.FilterType = Enum.RaycastFilterType.Exclude
    local res = workspace:Raycast(Camera.CFrame.Position, (part.Position - Camera.CFrame.Position), ray)
    return res == nil
end

RunService.RenderStepped:Connect(function()
    if not LocalPlayer.Character then return end
    if Config.AimbotEnabled then
        local myRole = getRole(LocalPlayer)
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                if (myRole == "Innocent" and getRole(plr) == "Murderer") or (myRole == "Murderer" and getRole(plr) ~= "Murderer") then
                    if not Config.WallCheck or (Config.WallCheck and isVisible(plr.Character.Head)) then
                        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, plr.Character.Head.Position)
                    end
                end
            end
        end
    end
    if Config.KillAll and getRole(LocalPlayer) == "Murderer" then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                plr.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,2)
                task.wait(0.1)
                local knife = LocalPlayer.Character:FindFirstChild("Knife")
                if knife then knife:Activate() end
            end
        end
    end
    if Config.KillMurderer and getRole(LocalPlayer) == "Innocent" then
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if bp and (bp:FindFirstChild("Revolver") or bp:FindFirstChild("Gun")) then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and getRole(plr) == "Murderer" then
                    if not Config.WallCheck or (Config.WallCheck and isVisible(plr.Character.Head)) then
                        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, plr.Character.Head.Position)
                        local gun = LocalPlayer.Character:FindFirstChild("Revolver") or LocalPlayer.Character:FindFirstChild("Gun")
                        if gun then gun:Activate() end
                    end
                end
            end
        end
    end
end)
