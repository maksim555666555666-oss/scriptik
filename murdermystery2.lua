--[[
    Steal a Brainrot | SMART CODE SNIPER V6 (Auto Menu + Test)
]]

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local EnteredCodes = {}

-- ============================================================
--  ФУНКЦИИ УПРАВЛЕНИЯ
-- ============================================================

local function clickButton(btn)
    if btn and btn:IsA("TextButton") then
        pcall(function() btn:Fire("MouseButton1Click") end)
        pcall(function()
            local pos = btn.AbsolutePosition + (btn.AbsoluteSize / 2)
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(pos, game:GetService("GuiService"):GetScreenResolution())
        end)
    end
end

-- Поиск и открытие меню кодов
local function openCodesMenu()
    for _, obj in ipairs(game.CoreGui:GetDescendants()) do
        if obj:IsA("TextButton") then
            local txt = string.lower(obj.Text)
            if string.find(txt, "codes") or string.find(txt, "коды") or string.find(txt, "promo") then
                clickButton(obj)
                task.wait(0.5) -- Ждем, пока меню откроется
                return true
            end
        end
    end
    return false
end

-- Ввод кода
local function redeemCode(code)
    print("Попытка ввода кода: " .. code)
    
    -- Если меню не открыто, пробуем открыть
    local textBox = nil
    for _, obj in ipairs(game.CoreGui:GetDescendants()) do
        if obj:IsA("TextBox") then
            textBox = obj
            break
        end
    end
    
    if not textBox then
        if openCodesMenu() then
            for _, obj in ipairs(game.CoreGui:GetDescendants()) do
                if obj:IsA("TextBox") then textBox = obj; break end
            end
        end
    end
    
    if textBox then
        textBox.Text = code
        task.wait(0.2)
        
        local submitBtn = nil
        for _, obj in ipairs(game.CoreGui:GetDescendants()) do
            if obj:IsA("TextButton") then
                local txt = string.lower(obj.Text)
                if string.find(txt, "submit") or string.find(txt, "redeem") or string.find(txt, "enter") then
                    submitBtn = obj
                    break
                end
            end
        end
        
        if submitBtn then
            clickButton(submitBtn)
        else
            keypress(Enum.KeyCode.Return)
            task.wait(0.1)
            keyrelease(Enum.KeyCode.Return)
        end
    else
        warn("Не удалось найти TextBox для ввода кода.")
    end
end

-- ============================================================
--  ОБРАБОТКА СООБЩЕНИЙ
-- ============================================================

local function processMessage(message)
    if not message then return end
    print("Новое сообщение в игре: " .. message)
    
    -- Скрипт ищет любое слово/комбинацию букв и цифр
    local potentialCodes = {}
    for word in string.gmatch(message, "%S+") do
        local cleanWord = string.gsub(word, "[^%w]", "") -- Убираем знаки препинания
        if #cleanWord >= 3 and #cleanWord <= 15 and string.match(cleanWord, "%w") then
            table.insert(potentialCodes, cleanWord)
        end
    end
    
    if #potentialCodes > 0 then
        -- Берем последнее слово (обычно код в конце сообщения)
        local code = potentialCodes[#potentialCodes]
        
        if not EnteredCodes[code] then
            EnteredCodes[code] = true
            redeemCode(code)
        end
    end
end

-- ============================================================
--  МЕНЮ (Управление и Тест)
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "CodeSniper_Menu"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 150)
main.Position = UDim2.new(0.5, -150, 0.5, -75)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 255, 255)
stroke.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
title.Text = "  CODE SNIPER"
title.TextColor3 = Color3.fromRGB(0, 255, 255)
title.Font = Enum.Font.GothamBlack
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main
Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)

-- Кнопка закрытия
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

-- Кнопка ТЕСТА
local testBtn = Instance.new("TextButton")
testBtn.Size = UDim2.new(1, -20, 0, 35)
testBtn.Position = UDim2.new(0, 10, 0, 50)
testBtn.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
testBtn.Text = "ТЕСТ (Открыть и ввести)"
testBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
testBtn.Font = Enum.Font.GothamBold
testBtn.Parent = main
Instance.new("UICorner", testBtn).CornerRadius = UDim.new(0, 6)
testBtn.MouseButton1Click:Connect(function()
    redeemCode("TESTMODE123")
end)

-- Статус
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -20, 0, 30)
statusLbl.Position = UDim2.new(0, 10, 0, 100)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Статус: Ожидание Sammy..."
statusLbl.TextColor3 = Color3.fromRGB(0, 255, 0)
statusLbl.Font = Enum.Font.GothamBold
statusLbl.Parent = main

-- Слушаем чат
local oldChat
oldChat = hookfunction(LocalPlayer.Chatted, function(message)
    processMessage(message)
    return oldChat(message)
end)

-- Слушаем системные уведомления
for _, obj in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
    if obj:IsA("RemoteEvent") then
        local name = string.lower(obj.Name)
        if string.find(name, "notify") or string.find(name, "chat") or string.find(name, "message") then
            obj.OnClientEvent:Connect(function(_, text)
                if typeof(text) == "string" then processMessage(text) end
            end)
        end
    end
end

print("Code Sniper V6 запущен. Ждем коды...")
