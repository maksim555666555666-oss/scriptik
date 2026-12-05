--[[
    Steal a Brainrot | REAL SERVER SCANNER V17 (Delta + Xeno)
]]

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

local isScanning = false
local foundSecrets = {}

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "ServerScanner_V17"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 350)
main.Position = UDim2.new(0.5, -160, 0.5, -175)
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
title.Text = "  SERVER SCANNER V17"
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

local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(1, -20, 0, 40)
startBtn.Position = UDim2.new(0, 10, 0, 50)
startBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
startBtn.Text = "Начать сканирование серверов"
startBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
startBtn.Font = Enum.Font.GothamBold
startBtn.Parent = main
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 6)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.new(0, 10, 0, 100)
status.BackgroundTransparency = 1
status.Text = "Статус: Ожидание"
status.TextColor3 = Color3.fromRGB(255, 255, 255)
status.Font = Enum.Font.GothamBold
status.Parent = main

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 0, 180)
scroll.Position = UDim2.new(0, 10, 0, 140)
scroll.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ScrollBarThickness = 4
scroll.Parent = main
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

-- ============================================================
--  ЛОГИКА СКАНЕРА
-- ============================================================

local function scanCurrentServer()
    foundSecrets = {}
    scroll:ClearAllChildren()
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hasSecret = false
            local secretName = "Unknown"
            
            -- Сканируем все предметы игрока
            for _, item in ipairs(plr.Character:GetDescendants()) do
                if item.Name:lower():find("secret") or item.Name:lower():find("секрет") then
                    hasSecret = true
                    secretName = item.Name
                    break
                end
            end
            
            local bp = plr:FindFirstChild("Backpack")
            if bp then
                for _, item in ipairs(bp:GetDescendants()) do
                    if item.Name:lower():find("secret") or item.Name:lower():find("секрет") then
                        hasSecret = true
                        secretName = item.Name
                        break
                    end
                end
            end
            
            if hasSecret then
                table.insert(foundSecrets, {player = plr.Name, secret = secretName})
                
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -10, 0, 40)
                btn.Position = UDim2.new(0, 5, 0, 5 + (#scroll:GetChildren() * 45))
                btn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
                btn.Text = "Найден: " .. plr.Name .. " | " .. secretName
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.Font = Enum.Font.GothamBold
                btn.TextSize = 12
                btn.Parent = scroll
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
                
                btn.MouseButton1Click:Connect(function()
                    if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                        LocalPlayer.Character.HumanoidRootPart.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                    end
                end)
            end
        end
    end
end

local function hopServer()
    local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"
    local success, response = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(url))
    end)
    
    if success and response and response.data then
        for _, server in ipairs(response.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                return server.id
            end
        end
    end
    return nil
end

startBtn.MouseButton1Click:Connect(function()
    isScanning = not isScanning
    if isScanning then
        startBtn.Text = "Остановить сканирование"
        startBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        
        task.spawn(function()
            while isScanning do
                status.Text = "Статус: Сканирую текущий сервер..."
                scanCurrentServer()
                
                if #foundSecrets > 0 then
                    status.Text = "Найдено секреток: " .. #foundSecrets
                    isScanning = false
                    startBtn.Text = "Начать сканирование серверов"
                    startBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
                    break
                end
                
                status.Text = "Секреток нет. Ищу новый сервер..."
                local nextServer = hopServer()
                if nextServer then
                    status.Text = "Переход на сервер: " .. nextServer
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, nextServer, LocalPlayer)
                    break
                else
                    status.Text = "Сервера не найдены. Ждем..."
                    task.wait(5)
                end
            end
        end)
    else
        startBtn.Text = "Начать сканирование серверов"
        startBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
        status.Text = "Статус: Остановлено"
    end
end)
