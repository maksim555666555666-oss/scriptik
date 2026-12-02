--[[
    MM2 | TROLL HUB V9 (Fling + Drag + Kill)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    EspEnabled = false,
    CurrentMusic = 0,
    KillAll = false,
    KillMurderer = false,
    AimbotEnabled = false,
    WallCheck = true,
    TargetPlayer = nil
}

local Playlists = {
    [1] = {"1837879082", "1840793421", "1840793422", "1840793423", "1840793424"},
    [2] = {"1840793425", "1840793426", "1840793427", "1840793428", "1840793429"},
    [3] = {"1840793430", "1840793431", "1840793432", "1840793433", "1840793434"}
}

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "MM2_Troll_V9"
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
title.Text = "  MM2 TROLL HUB V9"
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

-- Плавающая кнопка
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

-- Сворачивание
local isMinimized = false
minBtn.MouseButton1Click:Connect(function()
    isMinimized = true
    main.Visible = false
    floatBtn.Visible = true
end)

floatBtn.MouseButton1Click:Connect(function()
    if not dragging then
        isMinimized = false
        main.Visible = true
        floatBtn.Visible = false
    end
end)

-- Создание кнопок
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

createToggle("ESP (Роли)", Config.EspEnabled, 45, function(v) Config.EspEnabled = v end)
createToggle("Aimbot (Резкий)", Config.AimbotEnabled, 85, function(v) Config.AimbotEnabled = v end)
createToggle("Music 1 (Meme)", Config.CurrentMusic == 1, 125, function(v) Config.CurrentMusic = v and 1 or 0 end)
createToggle("Music 2 (Phonk)", Config.CurrentMusic == 2, 165, function(v) Config.CurrentMusic = v and 2 or 0 end)
createToggle("Kill All (Murderer)", Config.KillAll, 205, function(v) Config.KillAll = v end)
createToggle("Kill Murderer (Sheriff)", Config.KillMurderer, 245, function(v) Config.KillMurderer = v end)

-- Селектор игрока для троллинга
local selectedPlayer = nil
local playerList = {}

local function createSelector(yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.Position = UDim2.new(0, 10, 0, yPos)
    frame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    frame.Parent = main
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 1, -10)
    btn.Position = UDim2.new(0, 5, 0, 5)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = "Выбрать игрока..."
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

    local list = Instance.new("Frame")
    list.Size = UDim2.new(0, 150, 0, 200)
    list.Position = UDim2.new(0, 0, 1, 5)
    list.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    list.Visible = false
    list.ZIndex = 10
    list.Parent = frame
    Instance.new("UICorner", list).CornerRadius = UDim.new(0, 4)
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 4
    scroll.Parent = list

    btn.MouseButton1Click:Connect(function()
        list.Visible = not list.Visible
        scroll:ClearAllChildren()
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                local opt = Instance.new("TextButton")
                opt.Size = UDim2.new(1, -10, 0, 25)
                opt.Position = UDim2.new(0, 5, 0, 5 + (#scroll:GetChildren() * 25))
                opt.BackgroundTransparency = 1
                opt.Text = plr.Name
                opt.TextColor3 = Color3.fromRGB(255, 255, 255)
                opt.Parent = scroll
                opt.MouseButton1Click:Connect(function()
                    selectedPlayer = plr
                    btn.Text = plr.Name
                    list.Visible = false
                end)
            end
        end
    end)
end

createSelector(285)

-- Кнопка Fling
local flingBtn = Instance.new("TextButton")
flingBtn.Size = UDim2.new(1, -20, 0, 35)
flingBtn.Position = UDim2.new(0, 10, 0, 325)
flingBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
flingBtn.Text = "FLING TARGET (Улетит за карту)"
flingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flingBtn.Font = Enum.Font.GothamBold
flingBtn.Parent = main
Instance.new("UICorner", flingBtn).CornerRadius = UDim.new(0, 6)

flingBtn.MouseButton1Click:Connect(function()
    if selectedPlayer and selectedPlayer.Character then
        local targetHrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        if targetHrp and LocalPlayer.Character then
            -- Телепорт к челу
            LocalPlayer.Character.HumanoidRootPart.CFrame = targetHrp.CFrame
            task.wait(0.1)
            -- Флинг (запуск физики)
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
--  МУЗЫКА
-- ============================================================
local currentSound = nil
local currentIndex = 1

task.spawn(function()
    while task.wait(1) do
        if Config.CurrentMusic ~= 0 then
            if not currentSound or not currentSound.IsPlaying then
                if currentSound then currentSound:Destroy() end
                local playlist = Playlists[Config.CurrentMusic]
                if playlist and #playlist > 0 then
                    local trackId = playlist[currentIndex]
                    currentSound = Instance.new("Sound")
                    currentSound.SoundId = "rbxassetid://" .. trackId
                    currentSound.Volume = 1
                    currentSound.Parent = workspace
                    currentSound:Play()
                    currentIndex = currentIndex + 1
                    if currentIndex > #playlist then currentIndex = 1 end
                end
            end
        else
            if currentSound then currentSound:Destroy(); currentSound = nil end
            currentIndex = 1
        end
    end
end)

-- ============================================================
--  ЛОГИКА (ESP БЕЗ ЛАГОВ)
-- ============================================================
local espFolder = Instance.new("Folder")
espFolder.Name = "MM2_ESP"
espFolder.Parent = game.CoreGui

local function getRole(player)
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        if backpack:FindFirstChild("Knife") or backpack:FindFirstChild("Revolver") or backpack:FindFirstChild("Gun") then
            return "Murderer"
        end
    end
    return "Innocent"
end

local function updateESP(player)
    if player == LocalPlayer then return end
    
    local char = player.Character
    if not char or not char:FindFirstChild("Head") then
        if espFolder:FindFirstChild(player.Name) then espFolder[player.Name]:Destroy() end
        return
    end

    local billboard = espFolder:FindFirstChild(player.Name)
    if not billboard then
        billboard = Instance.new("BillboardGui")
        billboard.Name = player.Name
        billboard.Adornee = char.Head
        billboard.Size = UDim2.new(0, 100, 0, 50)
        billboard.AlwaysOnTop = true
        billboard.Parent = espFolder
        
        local txt = Instance.new("TextLabel")
        txt.Name = "RoleText"
        txt.Size = UDim2.new(1, 0, 1, 0)
        txt.BackgroundTransparency = 1
        txt.TextStrokeTransparency = 0
        txt.Font = Enum.Font.GothamBold
        txt.TextSize = 14
        txt.Parent = billboard
    end

    local txt = billboard:FindFirstChild("RoleText")
    if txt then
        local role = getRole(player)
        if role == "Murderer" then
            txt.Text = "MURDERER"
            txt.TextColor3 = Color3.fromRGB(255, 0, 0)
        else
            local backpack = player:FindFirstChild("Backpack")
            if backpack and (backpack:FindFirstChild("Revolver") or backpack:FindFirstChild("Gun")) then
                txt.Text = "SHERIFF"
                txt.TextColor3 = Color3.fromRGB(0, 0, 255)
            else
                txt.Text = "INNOCENT"
                txt.TextColor3 = Color3.fromRGB(0, 255, 0)
            end
        end
    end
end

task.spawn(function()
    while task.wait(1) do
        if Config.EspEnabled then
            for _, player in ipairs(Players:GetPlayers()) do
                updateESP(player)
            end
        else
            espFolder:ClearAllChildren()
        end
    end
end)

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
    if Config.AimbotEnabled and LocalPlayer.Character then
        local myRole = getRole(LocalPlayer)
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                local targetRole = getRole(player)
                local targetHead = player.Character:FindFirstChild("Head")
                if targetHead then
                    if (myRole == "Innocent" and targetRole == "Murderer") or (myRole == "Murderer" and getRole(player) ~= "Murderer") then
                        if not Config.WallCheck or (Config.WallCheck and isVisible(targetHead)) then
                            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetHead.Position)
                        end
                    end
                end
            end
        end
    end

    -- Убийца (Убить всех)
    if Config.KillAll and LocalPlayer.Character then
        local myRole = getRole(LocalPlayer)
        if myRole == "Murderer" then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    player.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                    task.wait(0.1)
                    local tool = LocalPlayer.Character:FindFirstChild("Knife")
                    if tool then tool:Activate() end
                end
            end
        end
    end

    -- Шериф (Убить Убийцу)
    if Config.KillMurderer and LocalPlayer.Character then
        local myRole = getRole(LocalPlayer)
        if myRole == "Innocent" then
            local backpack = LocalPlayer:FindFirstChild("Backpack")
            if backpack and (backpack:FindFirstChild("Revolver") or backpack:FindFirstChild("Gun")) then
                for _, player in ipairs(Players:GetPlayers()) do
                    if player ~= LocalPlayer and player.Character then
                        local targetRole = getRole(player)
                        if targetRole == "Murderer" then
                            if not Config.WallCheck or (Config.WallCheck and isVisible(player.Character.Head)) then
                                Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, player.Character.Head.Position)
                                local tool = LocalPlayer.Character:FindFirstChild("Revolver") or LocalPlayer.Character:FindFirstChild("Gun")
                                if tool then tool:Activate() end
                            end
                        end
                    end
                end
            end
        end
    end
end)
