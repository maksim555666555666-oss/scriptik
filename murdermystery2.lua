--[[
    MM2 | XENO SAFE V17 (Code Screamer)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    EspEnabled = false,
    AimbotEnabled = false,
    WallCheck = true,
    FlyEnabled = false,
    FlySpeed = 50,
    NoclipEnabled = false,
    KillAll = false,
    KillMurderer = false
}

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "MM2_Xeno_V17"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 440)
main.Position = UDim2.new(0.5, -160, 0.5, -220)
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
title.Text = "  MM2 XENO V17"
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

-- Перетаскивание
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
createToggle("Aimbot", Config.AimbotEnabled, 85, function(v) Config.AimbotEnabled = v end)
createToggle("WallCheck", Config.WallCheck, 125, function(v) Config.WallCheck = v end)
createToggle("Fly", Config.FlyEnabled, 165, function(v) Config.FlyEnabled = v end)
createToggle("Noclip", Config.NoclipEnabled, 205, function(v) Config.NoclipEnabled = v end)
createToggle("Kill All", Config.KillAll, 245, function(v) Config.KillAll = v end)
createToggle("Kill Murderer", Config.KillMurderer, 285, function(v) Config.KillMurderer = v end)

-- Кнопка СКРИМЕРА
local screamBtn = Instance.new("TextButton", main)
screamBtn.Size = UDim2.new(1, -20, 0, 35)
screamBtn.Position = UDim2.new(0, 10, 0, 325)
screamBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
screamBtn.Text = "НАЖМИ МЕНЯ"
screamBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
screamBtn.Font = Enum.Font.GothamBlack
Instance.new("UICorner", screamBtn).CornerRadius = UDim.new(0, 6)

-- Окно подтверждения
local confirmGui = Instance.new("ScreenGui")
confirmGui.Name = "ConfirmScream"
confirmGui.ResetOnSpawn = false
confirmGui.Parent = game.CoreGui

local confirmFrame = Instance.new("Frame")
confirmFrame.Size = UDim2.new(0, 300, 0, 150)
confirmFrame.Position = UDim2.new(0.5, -150, 0.5, -75)
confirmFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
confirmFrame.Visible = false
confirmFrame.Parent = confirmGui
Instance.new("UICorner", confirmFrame).CornerRadius = UDim.new(0, 10)

local confirmText = Instance.new("TextLabel", confirmFrame)
confirmText.Size = UDim2.new(1, -20, 0, 60)
confirmText.Position = UDim2.new(0, 10, 0, 10)
confirmText.BackgroundTransparency = 1
confirmText.Text = "Вы точно уверены, что хотите нажать?"
confirmText.TextColor3 = Color3.fromRGB(255, 255, 255)
confirmText.Font = Enum.Font.GothamBold
confirmText.TextSize = 16
confirmText.TextWrapped = true

local yesBtn = Instance.new("TextButton", confirmFrame)
yesBtn.Size = UDim2.new(0, 100, 0, 40)
yesBtn.Position = UDim2.new(0, 40, 0, 90)
yesBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
yesBtn.Text = "Да"
yesBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
yesBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", yesBtn).CornerRadius = UDim.new(0, 6)

local noBtn = Instance.new("TextButton", confirmFrame)
noBtn.Size = UDim2.new(0, 100, 0, 40)
noBtn.Position = UDim2.new(1, -140, 0, 90)
noBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
noBtn.Text = "Нет"
noBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
noBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", noBtn).CornerRadius = UDim.new(0, 6)

screamBtn.MouseButton1Click:Connect(function() confirmFrame.Visible = true end)
noBtn.MouseButton1Click:Connect(function() confirmFrame.Visible = false end)

yesBtn.MouseButton1Click:Connect(function()
    confirmFrame.Visible = false
    
    -- СКРИМЕР (Нарисованный кодом)
    local screamGui = Instance.new("ScreenGui")
    screamGui.Name = "SCREAMER"
    screamGui.ResetOnSpawn = false
    screamGui.IgnoreGuiInset = true
    screamGui.Parent = game.CoreGui
    
    local bg = Instance.new("Frame", screamGui)
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    
    -- Лицо (Рисуем глаза и рот)
    local leftEye = Instance.new("Frame", screamGui)
    leftEye.Size = UDim2.new(0, 100, 0, 100)
    leftEye.Position = UDim2.new(0.5, -150, 0.5, -50)
    leftEye.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    Instance.new("UICorner", leftEye).CornerRadius = UDim.new(1, 0)
    
    local rightEye = Instance.new("Frame", screamGui)
    rightEye.Size = UDim2.new(0, 100, 0, 100)
    rightEye.Position = UDim2.new(0.5, 50, 0.5, -50)
    rightEye.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    Instance.new("UICorner", rightEye).CornerRadius = UDim.new(1, 0)
    
    local mouth = Instance.new("Frame", screamGui)
    mouth.Size = UDim2.new(0, 150, 0, 100)
    mouth.Position = UDim2.new(0.5, -75, 0.5, 80)
    mouth.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    Instance.new("UICorner", mouth).CornerRadius = UDim.new(1, 0)
    
    -- Звук (Громкий стандартный звук)
    local scrSound = Instance.new("Sound", screamGui)
    scrSound.SoundId = "rbxassetid://138099014"
    scrSound.Volume = 10
    scrSound:Play()
    
    -- Длительность 10 сек
    task.wait(10)
    screamGui:Destroy()
end)

-- ============================================================
--  ЛОГИКА
-- ============================================================
local espFolder = Instance.new("Folder", game.CoreGui)
espFolder.Name = "MM2_ESP"

local function getRole(plr)
    local bp = plr:FindFirstChild("Backpack")
    if bp then
        if bp:FindFirstChild("Knife") then return "MURDERER" end
        if bp:FindFirstChild("Revolver") or bp:FindFirstChild("Gun") then return "SHERIFF" end
    end
    local char = plr.Character
    if char then
        if char:FindFirstChild("Knife") then return "MURDERER" end
        if char:FindFirstChild("Revolver") or char:FindFirstChild("Gun") then return "SHERIFF" end
    end
    return "INNOCENT"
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
                        if role == "MURDERER" then bb.Txt.Text = "MURDERER"; bb.Txt.TextColor3 = Color3.fromRGB(255,0,0)
                        elseif role == "SHERIFF" then bb.Txt.Text = "SHERIFF/HERO"; bb.Txt.TextColor3 = Color3.fromRGB(0,0,255)
                        else bb.Txt.Text = "INNOCENT"; bb.Txt.TextColor3 = Color3.fromRGB(0,255,0) end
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
    local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    
    if Config.FlyEnabled and hrp and hum then
        local moveDir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.new(0, 1, 0) end
        if moveDir.Magnitude > 0 then hrp.Velocity = moveDir.Unit * Config.FlySpeed else hrp.Velocity = Vector3.new(0, 0, 0) end
    end

    if Config.NoclipEnabled then
        for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
        end
    end

    if Config.AimbotEnabled then
        local myRole = getRole(LocalPlayer)
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
                local targetRole = getRole(plr)
                local targetHead = plr.Character.Head
                if (myRole == "INNOCENT" and targetRole == "MURDERER") or (myRole == "MURDERER" and targetRole ~= "MURDERER") then
                    if not Config.WallCheck or (Config.WallCheck and isVisible(targetHead)) then
                        Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetHead.Position)
                    end
                end
            end
        end
    end

    if Config.KillAll and getRole(LocalPlayer) == "MURDERER" then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                plr.Character.HumanoidRootPart.CFrame = hrp.CFrame * CFrame.new(0,0,2)
                task.wait(0.1)
                local knife = LocalPlayer.Character:FindFirstChild("Knife")
                if knife then knife:Activate() end
            end
        end
    end

    if Config.KillMurderer and getRole(LocalPlayer) == "INNOCENT" then
        local bp = LocalPlayer:FindFirstChild("Backpack")
        if bp and (bp:FindFirstChild("Revolver") or bp:FindFirstChild("Gun")) then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and getRole(plr) == "MURDERER" then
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
