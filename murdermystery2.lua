--[[
    MM2 | TROLL HUB V10 (Fling + Kill + Real IDs)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    EspEnabled = false,
    MusicEnabled = false,
    SelectedTrack = "79152516984660", -- ID по умолчанию
    KillAll = false,
    KillMurderer = false,
    AimbotEnabled = false,
    WallCheck = true,
    SelectedTarget = nil
}

-- Список треков для выбора (можешь заменить ID на свои)
local Tracks = {
    ["Amigatito Miau"] = "79152516984660",
    ["Мотодора"] = "119257435703988",
    ["Ты слишком низкий"] = "85208887320872",
    ["Phonk 1"] = "17422173467",
    ["Phonk 2"] = "89824897586105",
    ["Bass 1"] = "85427648559465"
}

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "MM2_Troll_V10"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 520)
main.Position = UDim2.new(0.5, -160, 0.5, -260)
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
title.Text = "  MM2 TROLL HUB V10"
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
floatBtn.Active = true
floatBtn.Parent = gui
Instance.new("UICorner", floatBtn).CornerRadius = UDim.new(1, 0)

-- Перетаскивание плавающей кнопки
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

-- Создание элементов
local function createToggle(text, default, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(220, 220, 220)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 22)
    btn.Position = UDim2.new(1, -55, 0.5, -11)
    btn.BackgroundColor3 = default and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(45, 45, 50)
    btn.Text = default and "ON" or "OFF"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local state = default
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(255, 50, 50) or Color3.fromRGB(45, 45, 50)
        btn.Text = state and "ON" or "OFF"
        callback(state)
    end)
end

-- Меню
createToggle("ESP (Роли)", Config.EspEnabled, 45, function(v) Config.EspEnabled = v end)
createToggle("Aimbot (Резкий)", Config.AimbotEnabled, 85, function(v) Config.AimbotEnabled = v end)
createToggle("WallCheck", Config.WallCheck, 125, function(v) Config.WallCheck = v end)
createToggle("Kill All (Убийца)", Config.KillAll, 165, function(v) Config.KillAll = v end)
createToggle("Kill Murderer (Шериф)", Config.KillMurderer, 205, function(v) Config.KillMurderer = v end)
createToggle("Music ON/OFF", Config.MusicEnabled, 245, function(v) Config.MusicEnabled = v end)

-- Селектор Музыки
local musicBtn = Instance.new("TextButton")
musicBtn.Size = UDim2.new(1, -20, 0, 35)
musicBtn.Position = UDim2.new(0, 10, 0, 285)
musicBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
musicBtn.Text = "Выбрать трек"
musicBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
musicBtn.Font = Enum.Font.GothamBold
musicBtn.Parent = main
Instance.new("UICorner", musicBtn).CornerRadius = UDim.new(0, 6)

local musicList = Instance.new("Frame")
musicList.Size = UDim2.new(0, 200, 0, 200)
musicList.Position = UDim2.new(0, 0, 1, 5)
musicList.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
musicList.Visible = false
musicList.ZIndex = 10
musicList.Parent = musicBtn
Instance.new("UICorner", musicList).CornerRadius = UDim.new(0, 4)

local scrollMusic = Instance.new("ScrollingFrame")
scrollMusic.Size = UDim2.new(1, 0, 1, 0)
scrollMusic.BackgroundTransparency = 1
scrollMusic.ScrollBarThickness = 4
scrollMusic.Parent = musicList

for name, id in pairs(Tracks) do
    local opt = Instance.new("TextButton")
    opt.Size = UDim2.new(1, -10, 0, 25)
    opt.Position = UDim2.new(0, 5, 0, 5 + (#scrollMusic:GetChildren() * 25))
    opt.BackgroundTransparency = 1
    opt.Text = name
    opt.TextColor3 = Color3.fromRGB(255, 255, 255)
    opt.Parent = scrollMusic
    opt.MouseButton1Click:Connect(function()
        Config.SelectedTrack = id
        musicBtn.Text = "Трек: " .. name
        musicList.Visible = false
    end)
end

musicBtn.MouseButton1Click:Connect(function() musicList.Visible = not musicList.Visible end)

-- Селектор Игроков
local playerBtn = Instance.new("TextButton")
playerBtn.Size = UDim2.new(1, -20, 0, 35)
playerBtn.Position = UDim2.new(0, 10, 0, 325)
playerBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
playerBtn.Text = "Выбрать игрока"
playerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
playerBtn.Font = Enum.Font.GothamBold
playerBtn.Parent = main
Instance.new("UICorner", playerBtn).CornerRadius = UDim.new(0, 6)

local playerList = Instance.new("Frame")
playerList.Size = UDim2.new(0, 200, 0, 200)
playerList.Position = UDim2.new(0, 0, 1, 5)
playerList.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
playerList.Visible = false
playerList.ZIndex = 10
playerList.Parent = playerBtn
Instance.new("UICorner", playerList).CornerRadius = UDim.new(0, 4)

local scrollPlayers = Instance.new("ScrollingFrame")
scrollPlayers.Size = UDim2.new(1, 0, 1, 0)
scrollPlayers.BackgroundTransparency = 1
scrollPlayers.ScrollBarThickness = 4
scrollPlayers.Parent = playerList

playerBtn.MouseButton1Click:Connect(function()
    playerList.Visible = not playerList.Visible
    scrollPlayers:ClearAllChildren()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local opt = Instance.new("TextButton")
            opt.Size = UDim2.new(1, -10, 0, 25)
            opt.Position = UDim2.new(0, 5, 0, 5 + (#scrollPlayers:GetChildren() * 25))
            opt.BackgroundTransparency = 1
            opt.Text = plr.Name
            opt.TextColor3 = Color3.fromRGB(255, 255, 255)
            opt.Parent = scrollPlayers
            opt.MouseButton1Click:Connect(function()
                Config.SelectedTarget = plr
                playerBtn.Text = "Цель: " .. plr.Name
                playerList.Visible = false
            end)
        end
    end
end)

-- Кнопка Fling
local flingBtn = Instance.new("TextButton")
flingBtn.Size = UDim2.new(1, -20, 0, 35)
flingBtn.Position = UDim2.new(0, 10, 0, 365)
flingBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
flingBtn.Text = "FLING TARGET (Улетит)"
flingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flingBtn.Font = Enum.Font.GothamBold
flingBtn.Parent = main
Instance.new("UICorner", flingBtn).CornerRadius = UDim.new(0, 6)

flingBtn.MouseButton1Click:Connect(function()
    if Config.SelectedTarget and Config.SelectedTarget.Character then
        local targetHrp = Config.SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        if targetHrp and LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = targetHrp.CFrame
            task.wait(0.1)
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = Vector3.new(math.random(-9999, 9999), 9999, math.random(-9999, 9999))
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVelocity.Parent = targetHrp
            task.wait(0.5)
            bodyVelocity:Destroy()
        end
    end
end)

-- ============================================================
--  ЛОГИКА
-- ============================================================

-- Музыка
local currentSound = nil
task.spawn(function()
    while task.wait(1) do
        if Config.MusicEnabled then
            if not currentSound or not currentSound.IsPlaying then
                if currentSound then currentSound:Destroy() end
                currentSound = Instance.new("Sound")
                currentSound.SoundId = "rbxassetid://" .. Config.SelectedTrack
                currentSound.Volume = 1
                currentSound.Parent = workspace
                currentSound:Play()
            end
        else
            if currentSound then currentSound:Destroy(); currentSound = nil end
        end
    end
end)

-- ESP
local espFolder = Instance.new("Folder")
espFolder.Name = "MM2_ESP"
espFolder.Parent = game.CoreGui

local function getRole(player)
    local backpack = player:FindFirstChild("Backpack")
    if backpack and (backpack:FindFirstChild("Knife") or backpack:FindFirstChild("Revolver") or backpack:FindFirstChild("Gun")) then
        return "Murderer"
    end
    return "Innocent"
end

task.spawn(function()
    while task.wait(1) do
        if Config.EspEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                    if not espFolder:FindFirstChild(plr.Name) then
                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = plr.Name
                        billboard.Adornee = plr.Character.Head
                        billboard.Size = UDim2.new(0, 100, 0, 50)
                        billboard.AlwaysOnTop = true
                        billboard.Parent = espFolder
                        local txt = Instance.new("TextLabel")
                        txt.Name = "Txt"
                        txt.Size = UDim2.new(1, 0, 1, 0)
                        txt.BackgroundTransparency = 1
                        txt.TextStrokeTransparency = 0
                        txt.Font = Enum.Font.GothamBold
                        txt.TextSize = 14
                        txt.Parent = billboard
                    end
                    local billboard = espFolder:FindFirstChild(plr.Name)
                    if billboard and billboard:FindFirstChild("Txt") then
                        local role = getRole(plr)
                        if role == "Murderer" then
                            billboard.Txt.Text = "MURDERER"
                            billboard.Txt.TextColor3 = Color3.fromRGB(255, 0, 0)
                        else
                            local backpack = plr:FindFirstChild("Backpack")
                            if backpack and (backpack:FindFirstChild("Revolver") or backpack:FindFirstChild("Gun")) then
                                billboard.Txt.Text = "SHERIFF"
                                billboard.Txt.TextColor3 = Color3.fromRGB(0, 0, 255)
                            else
                                billboard.Txt.Text = "INNOCENT"
                                billboard.Txt.TextColor3 = Color3.fromRGB(0, 255, 0)
                            end
                        end
                    end
                end
            end
        else
            espFolder:ClearAllChildren()
        end
    end
end)

-- Аим и Убийства
local function isVisible(targetPart)
    local rayOrigin = Camera.CFrame.Position
    local rayDirection = (targetPart.Position - rayOrigin)
    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local rayResult = workspace:Raycast(rayOrigin, rayDirection, rayParams)
    if rayResult then return false end
    return true
end

RunService.RenderStepped:Connect(function()
    if not LocalPlayer.Character then return end
    
    -- Aimbot
    if Config.AimbotEnabled then
        local myRole = getRole(LocalPlayer)
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local targetRole = getRole(plr)
                local targetHead = plr.Character:FindFirstChild("Head")
                if targetHead and ((myRole == "Innocent" and targetRole == "Murderer") or (myRole == "Murderer" and targetRole ~= "Murderer")) then
                    if not Config.WallCheck or (Config.WallCheck and isVisible(targetHead)) then
                        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetHead.Position)
                    end
                end
            end
        end
    end

    -- Kill All
    if Config.KillAll and getRole(LocalPlayer) == "Murderer" then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                plr.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                task.wait(0.1)
                local tool = LocalPlayer.Character:FindFirstChild("Knife")
                if tool then tool:Activate() end
            end
        end
    end

    -- Kill Murderer (Sheriff)
    if Config.KillMurderer and getRole(LocalPlayer) == "Innocent" then
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        if backpack and (backpack:FindFirstChild("Revolver") or backpack:FindFirstChild("Gun")) then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    if getRole(plr) == "Murderer" then
                        if not Config.WallCheck or (Config.WallCheck and isVisible(plr.Character.Head)) then
                            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, plr.Character.Head.Position)
                            local tool = LocalPlayer.Character:FindFirstChild("Revolver") or LocalPlayer.Character:FindFirstChild("Gun")
                            if tool then tool:Activate() end
                        end
                    end
                end
            end
        end
    end
end)
