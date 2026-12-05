--[[
    Steal a Brainrot | GUARANTEED CODE SNIPER V8
]]

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local EnteredCodes = {}

-- Функция клика (работает на Xenо)
local function clickButton(btn)
    if btn then
        pcall(function() btn:Fire("MouseButton1Click") end)
        pcall(function()
            local pos = btn.AbsolutePosition + (btn.AbsoluteSize / 2)
            VirtualUser:CaptureController()
            VirtualUser:ClickButton1(pos, game:GetService("GuiService"):GetScreenResolution())
        end)
    end
end

-- Функция ввода кода
local function redeemCode(code)
    print("Попытка ввода кода: " .. code)
    
    -- Ищем TextBox (поле ввода)
    local textBox = nil
    for _, obj in ipairs(game.CoreGui:GetDescendants()) do
        if obj:IsA("TextBox") then
            textBox = obj
            break
        end
    end
    
    if textBox then
        -- Вводим текст
        textBox.Text = code
        task.wait(0.2)
        
        -- Ищем кнопку Submit/Redeem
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
            -- Если кнопки нет, эмулируем Enter
            keypress(Enum.KeyCode.Return)
            task.wait(0.1)
            keyrelease(Enum.KeyCode.Return)
        end
    else
        print("TextBox не найден. Открой вкладку Codes!")
    end
end

-- Обработка чата
local function processMessage(message)
    if not message then return end
    
    -- Ищем слова-коды (длина 3-15 символов)
    for word in string.gmatch(message, "%S+") do
        local cleanWord = string.gsub(word, "[^%w]", "")
        if #cleanWord >= 3 and #cleanWord <= 15 then
            if not EnteredCodes[cleanWord] then
                EnteredCodes[cleanWord] = true
                redeemCode(cleanWord)
            end
        end
    end
end

-- Слушаем чат (безопасно для Xenо)
LocalPlayer.Chatted:Connect(function(message)
    processMessage(message)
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

print("Code Sniper V8 активен. Открой вкладку Codes и жди код.")
