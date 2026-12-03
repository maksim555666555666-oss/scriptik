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
    ["1. Amigatito Miau"] = "79152516984660",
    ["2. Мотодора"] = "119257435703988",
    ["3. Ты слишком низкий"] = "85208887320872",
    ["4. Phonk Vibe"] = "17422173467"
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
-- ============================================================
-- ============================================================
-- MUSIC PLAYER
-- ============================================================

local musicLabel = Instance.new("TextLabel", main)
musicLabel.Size = UDim2.new(1, -20, 0, 25)
musicLabel.Position = UDim2.new(0, 10, 0, 245)
musicLabel.BackgroundTransparency = 1
musicLabel.Text = "MUSIC PLAYER"
musicLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
musicLabel.Font = Enum.Font.GothamBlack
musicLabel.TextXAlignment = Enum.TextXAlignment.Left

local MusicTracks = {
    ["1. Amigatito Miau Miau"] = "79152516984660",
    ["2. Мотодора"] = "119257435703988",
    ["3. Phonk Vibe"] = "17422173467",
    ["4. Metamorphosis"] = "15689451063",
    ["5. Ты слишком низкий"] = "85208887320872",
    ["6. TOMA FUNK"] = "129098116998483",
    ["7. AURA"] = "95131770144654",
    ["8. Roblox Phonk"] = "136932193331774",
    ["9. FUNK FESTA"] = "103409297553965",
    ["10. 67 Kid Phonk"] = "125476440612900",
    ["11. Drift Night"] = "85735197482652",
    ["12. Rat Dance"] = "119598380829349",
    ["13. Shadow Phonk"] = "77701977147898",
    ["14. Tiki Tiki Funk"] = "128510578554487",
    ["15. Miguel Phonk"] = "92299938059573"
}

local currentSound = Instance.new("Sound")
currentSound.Name = "MM2_Music"
currentSound.Volume = 1
currentSound.Looped = true
currentSound.Parent = workspace

local selectedTrack = nil

local musicStatus = Instance.new("TextLabel", main)
musicStatus.Size = UDim2.new(1, -20, 0, 22)
musicStatus.Position = UDim2.new(0, 10, 0, 270)
musicStatus.BackgroundTransparency = 1
musicStatus.Text = "Трек не выбран"
musicStatus.TextColor3 = Color3.fromRGB(200, 200, 200)
musicStatus.Font = Enum.Font.Gotham
musicStatus.TextSize = 12

local musicScroll = Instance.new("ScrollingFrame", main)
musicScroll.Size = UDim2.new(1, -20, 0, 105)
musicScroll.Position = UDim2.new(0, 10, 0, 295)
musicScroll.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
musicScroll.BorderSizePixel = 0
musicScroll.ScrollBarThickness = 4
musicScroll.CanvasSize = UDim2.new(0, 0, 0, 0)

local musicLayout = Instance.new("UIListLayout", musicScroll)
musicLayout.Padding = UDim.new(0, 4)

for name, id in pairs(MusicTracks) do
    local btn = Instance.new("TextButton", musicScroll)
    btn.Size = UDim2.new(1, -8, 0, 28)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12

    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    btn.MouseButton1Click:Connect(function()
        selectedTrack = id
        currentSound:Stop()
        currentSound.SoundId = "rbxassetid://" .. id
        currentSound:Play()
        musicStatus.Text = "Сейчас играет: " .. name
    end)
end

musicLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    musicScroll.CanvasSize = UDim2.new(
        0, 0, 0, musicLayout.AbsoluteContentSize.Y + 5
    )
end)

local stopMusic = Instance.new("TextButton", main)
stopMusic.Size = UDim2.new(0, 145, 0, 30)
stopMusic.Position = UDim2.new(0, 10, 0, 405)
stopMusic.BackgroundColor3 = Color3.fromRGB(180, 35, 35)
stopMusic.Text = "STOP MUSIC"
stopMusic.TextColor3 = Color3.new(1, 1, 1)
stopMusic.Font = Enum.Font.GothamBold
Instance.new("UICorner", stopMusic).CornerRadius = UDim.new(0, 5)

stopMusic.MouseButton1Click:Connect(function()
    currentSound:Stop()
    musicStatus.Text = "Музыка остановлена"
end)

local resumeMusic = Instance.new("TextButton", main)
resumeMusic.Size = UDim2.new(0, 145, 0, 30)
resumeMusic.Position = UDim2.new(0, 165, 0, 405)
resumeMusic.BackgroundColor3 = Color3.fromRGB(35, 130, 65)
resumeMusic.Text = "PLAY MUSIC"
resumeMusic.TextColor3 = Color3.new(1, 1, 1)
resumeMusic.Font = Enum.Font.GothamBold
Instance.new("UICorner", resumeMusic).CornerRadius = UDim.new(0, 5)

resumeMusic.MouseButton1Click:Connect(function()
    if selectedTrack then
        currentSound:Play()
        musicStatus.Text = "Музыка играет"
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
