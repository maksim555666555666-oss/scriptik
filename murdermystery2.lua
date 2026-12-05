--[[
    Steal a Brainrot | SECRET HOPPER + CODES V11 (Delta + Xeno)
]]

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

local EnteredCodes = {}
local CodesEnabled = false

-- ============================================================
--  МЕНЮ
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "Brainrot_Hopper_V11"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 400)
main.Position = UDim2.new(0.5, -160, 0.5, -200)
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
title.Text = "  BRAINROT HOPPER V11"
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

-- Список серверов
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -20, 0, 200)
scroll.Position = UDim2.new(0, 10, 0, 50)
scroll.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ScrollBarThickness = 4
scroll.Parent = main
Instance.new("UICorner", scroll).CornerRadius = UDim.new(0, 6)

-- Кнопка поиска серверов
local findBtn = Instance.new("TextButton")
findBtn.Size = UDim2.new(1, -20, 0, 35)
findBtn.Position = UDim2.new(0, 10, 0, 260)
findBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
findBtn.Text = "Найти Секретки"
findBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
findBtn.Font = Enum.Font.GothamBold
findBtn.Parent = main
Instance.new("UICorner", findBtn).CornerRadius = UDim.new(0, 6)

-- Кнопка авто-кодов
local codeBtn = Instance.new("TextButton")
codeBtn.Size = UDim2.new(1, -20, 0, 35)
codeBtn.Position = UDim2.new(0, 10, 0, 305)
codeBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
codeBtn.Text = "Авто-Коды: ВЫКЛ"
codeBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
codeBtn.Font = Enum.Font.GothamBold
codeBtn.Parent = main
Instance.new("UICorner", codeBtn).CornerRadius = UDim.new(0, 6)

codeBtn.MouseButton1Click:Connect(function()
    CodesEnabled = not CodesEnabled
    codeBtn.Text = CodesEnabled and "Авто-Коды: ВКЛ" or "Авто-Коды: ВЫКЛ"
    codeBtn.BackgroundColor3 = CodesEnabled and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(0, 255, 255)
end)

-- ============================================================
--  ПОИСК СЕРВЕРОВ (HOPPER)
-- ============================================================
findBtn.MouseButton1Click:Connect(function()
    scroll:ClearAllChildren()
    
    -- Запрос к API Roblox для поиска серверов
    local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"
    local success, response = pcall(function()
        return HttpService:JSONDecode(game:HttpGet(url))
    end)
    
    if success and response and response.data then
        local found = 0
        for _, server in ipairs(response.data) do
            if server.playing < server.maxPlayers then
                -- Создаем кнопку для сервера
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1, -10, 0, 30)
                btn.Position = UDim2.new(0, 5, 0, 5 + (found * 35))
                btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
                btn.Text = "Сервер " .. server.id .. " (" .. server.playing .. "/" .. server.maxPlayers .. ")"
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                btn.Font = Enum.Font.GothamBold
                btn.Parent = scroll
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
                
                btn.MouseButton1Click:Connect(function()
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, LocalPlayer)
                end)
                
                found = found + 1
                if found >= 20 then break end -- Показываем 20 серверов
            end
        end
    else
        local errorLbl = Instance.new("TextLabel")
        errorLbl.Size = UDim2.new(1, -10, 0, 30)
        errorLbl.Position = UDim2.new(0, 5, 0, 5)
        errorLbl.BackgroundTransparency = 1
        errorLbl.Text = "Ошибка API. Попробуй еще раз."
        errorLbl.TextColor3 = Color3.fromRGB(255, 0, 0)
        errorLbl.Font = Enum.Font.GothamBold
        errorLbl.Parent = scroll
    end
end)

-- ============================================================
--  АВТО-КОДЫ (XENO + DELTA)
-- ============================================================
local function redeemCode(code)
    if not CodesEnabled then return end
    print("[Auto-Codes] Ввод: " .. code)
    
    local textBox = nil
    for _, obj in ipairs(game:GetService("CoreGui"):GetDescendants()) do
        if obj:IsA("TextBox") then textBox = obj; break end
    end
    
    if textBox then
        textBox.Text = code
        task.wait(0.2)
        keypress(Enum.KeyCode.Return)
        task.wait(0.1)
        keyrelease(Enum.KeyCode.Return)
    end
end

local function processMessage(message)
    if not CodesEnabled or not message then return end
    
    local lowerMsg = string.lower(message)
    if string.find(lowerMsg, "sammy") or string.find(lowerMsg, "code") or string.find(lowerMsg, "код") then
        for word in string.gmatch(message, "%S+") do
            local cleanWord = string.gsub(word, "[^%w]", "")
            if #cleanWord >= 3 and #cleanWord <= 15 and not EnteredCodes[cleanWord] then
                EnteredCodes[cleanWord] = true
                redeemCode(cleanWord)
            end
        end
    end
end

LocalPlayer.Chatted:Connect(processMessage)

for _, obj in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
    if obj:IsA("RemoteEvent") then
        local name = string.lower(obj.Name)
        if string.find(name, "notify") or string.find(name, "chat") then
            obj.OnClientEvent:Connect(function(_, text)
                if typeof(text) == "string" then processMessage(text) end
            end)
        end
    end
end
