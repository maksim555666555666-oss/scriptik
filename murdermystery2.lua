--[[
    MM2 | GOD HUB V7 (Playlists + Aimbot + ESP)
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Config = {
    EspEnabled = false,
    CurrentMusic = 0,
    KillAll = false,
    AutoKillMurderer = false,
    AimbotEnabled = false,
    WallCheck = true
}

-- ПЛЕЙЛИСТЫ (ID взяты из открытых источников, могут перестать работать)
local Playlists = {
    -- Плейлист 1 (TikTok/Phonk)
    [1] = {
        "79152516984660", -- Mahboob (TikTok Remix) [citation:4]
        "119257435703988", -- Ooga Ooga (Brazilian Phonk) [citation:10]
        "85208887320872", -- TIKTOK FAMILY [citation:15]
        "85735197482652", -- DRIFT NIGHT PHONK [citation:6]
        "103409297553965"  -- FUNK FESTA [citation:6]
    },
    -- Плейлист 2 (Phonk)
    [2] = {
        "17422173467",   -- AB4T [citation:5]
        "89824897586105", -- Above Phonk [citation:5]
        "15689451063",   -- Metamorphosis [citation:5]
        "16190760005",   -- Cowbell God [citation:5]
        "14145627474"    -- Back & Front [citation:5]
    },
    -- Плейлист 3 (Bass)
    [3] = {
        "85427648559465", -- DJ Phut Hon Indo Full Bass [citation:11]
        "1836764457",    -- Bass Motion [citation:11]
        "1844190549",    -- Chase Bass (b) 60 [citation:11]
        "9038130749",    -- New West Bass Pulses [citation:11]
        "1846946119"     -- Bass Monster [citation:11]
    }
}

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "MM2_GodHub_V7"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 420)
main.Position = UDim2.new(0.5, -150, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(255, 0, 0)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
title.Text = "  MM2 GOD HUB V7"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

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
createToggle("WallCheck", Config.WallCheck, 125, function(v) Config.WallCheck = v end)
createToggle("Music 1 (Phonk)", Config.CurrentMusic == 1, 165, function(v) Config.CurrentMusic = v and 1 or 0 end)
createToggle("Music 2 (Phonk 2)", Config.CurrentMusic == 2, 205, function(v) Config.CurrentMusic = v and 2 or 0 end)
createToggle("Music 3 (Bass)", Config.CurrentMusic == 3, 245, function(v) Config.CurrentMusic = v and 3 or 0 end)
createToggle("Kill All (Убийца)", Config.KillAll, 285, function(v) Config.KillAll = v end)
createToggle("Auto Kill Murderer", Config.AutoKillMurderer, 325, function(v) Config.AutoKillMurderer = v end)

-- ============================================================
--  МУЗЫКА (Плейлисты)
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
--  ЛОГИКА (ESP, AIM, KILL)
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

local function createESP(player)
    local char = player.Character
    if not char or not char:FindFirstChild("Head") or espFolder:FindFirstChild(player.Name) then return end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = player.Name .. "_ESP"
    billboard.Adornee = char.Head
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.AlwaysOnTop = true
    billboard.Parent = espFolder
    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, 0, 1, 0)
    txt.BackgroundTransparency = 1
    txt.TextStrokeTransparency = 0
    txt.Font = Enum.Font.GothamBold
    txt.TextSize = 14
    txt.Parent = billboard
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

local function clearESP()
    espFolder:ClearAllChildren()
end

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
    if Config.EspEnabled then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then createESP(player) end
        end
    else
        clearESP()
    end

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

    if Config.AutoKillMurderer and LocalPlayer.Character then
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
