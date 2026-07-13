-- FOCUSHUB MM2 [Anti-Fling + Shoot Murder + Fling]
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

-- ===== УВЕДОМЛЕНИЯ =====
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🔥 FOCUSHUB MM2",
    Text = "Подписывайся: t.me/focusHUBSCRPITS",
    Duration = 4
})

wait(0.8)

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "🐞 НАШЁЛ БАГ?",
    Text = "Пиши боту: @focusHUBSCRPITS_bot",
    Duration = 4
})

-- ===== СОЗДАЁМ GUI =====
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.CoreGui

local mainFrame = Instance.new("Frame")
mainFrame.Parent = screenGui
mainFrame.Size = UDim2.new(0, 280, 0, 500)
mainFrame.Position = UDim2.new(0, 10, 0, 10)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
mainFrame.BackgroundTransparency = 0.1
mainFrame.Active = true
mainFrame.Draggable = true

local title = Instance.new("TextLabel")
title.Parent = mainFrame
title.Size = UDim2.new(1, 0, 0, 35)
title.Text = "🔥 FOCUSHUB MM2"
title.TextColor3 = Color3.fromRGB(255, 50, 50)
title.BackgroundTransparency = 1
title.TextScaled = true
title.Font = Enum.Font.GothamBold

-- ===== КНОПКИ ТЕЛЕГРАМ =====
local tgBtn = Instance.new("TextButton")
tgBtn.Parent = mainFrame
tgBtn.Size = UDim2.new(0.4, 0, 0, 22)
tgBtn.Position = UDim2.new(0.05, 0, 0, 35)
tgBtn.Text = "📢 TG"
tgBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
tgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
tgBtn.TextScaled = true
tgBtn.Font = Enum.Font.GothamBold
tgBtn.MouseButton1Click:Connect(function()
    setclipboard("t.me/focusHUBSCRPITS")
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "📢 ССЫЛКА СКОПИРОВАНА",
        Text = "t.me/focusHUBSCRPITS",
        Duration = 3
    })
end)

local botBtn = Instance.new("TextButton")
botBtn.Parent = mainFrame
botBtn.Size = UDim2.new(0.4, 0, 0, 22)
botBtn.Position = UDim2.new(0.55, 0, 0, 35)
botBtn.Text = "🤖 БОТ"
botBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
botBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
botBtn.TextScaled = true
botBtn.Font = Enum.Font.GothamBold
botBtn.MouseButton1Click:Connect(function()
    setclipboard("@focusHUBSCRPITS_bot")
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "🐞 БОТ СКОПИРОВАН",
        Text = "@focusHUBSCRPITS_bot",
        Duration = 3
    })
end)

local scroll = Instance.new("ScrollingFrame")
scroll.Parent = mainFrame
scroll.Size = UDim2.new(1, 0, 1, -65)
scroll.Position = UDim2.new(0, 0, 0, 62)
scroll.BackgroundTransparency = 1
scroll.CanvasSize = UDim2.new(0, 0, 0, 300)
scroll.ScrollBarThickness = 6

local function createToggle(text, y, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = scroll
    btn.Size = UDim2.new(0.9, 0, 0, 30)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.Text = "🔘 " .. text
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 75)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.Gotham
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = state and "✅ " .. text or "🔘 " .. text
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(50, 50, 75)
        callback(state)
    end)
    return btn
end

-- ===== ПЕРЕМЕННЫЕ =====
local antiFlingOn = false
local flingOn = false

-- ===== ANTI-FLING (ЗАЩИТА ОТ ВЫКИДЫВАНИЙ) =====
local antiFlingConnection
local function startAntiFling()
    if antiFlingConnection then antiFlingConnection:Disconnect() end
    antiFlingConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not antiFlingOn or not player.Character then return end
        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            if hrp.Velocity.Magnitude > 80 then
                hrp.Velocity = hrp.Velocity * 0.5
            end
            if hrp.Position.Y < -50 then
                hrp.CFrame = CFrame.new(0, 10, 0)
            end
        end
    end)
end

-- ===== FLING ПО НИКНЕЙМУ (ЧЕРЕЗ ОТДЕЛЬНОЕ GUI) =====
local flingFrame = Instance.new("Frame")
flingFrame.Parent = screenGui
flingFrame.Size = UDim2.new(0, 200, 0, 50)
flingFrame.Position = UDim2.new(0.5, -100, 0.75, 0)
flingFrame.BackgroundColor3 = Color3.fromRGB(200, 150, 50)
flingFrame.BackgroundTransparency = 0.2
flingFrame.Active = true
flingFrame.Draggable = true

local flingTitle = Instance.new("TextLabel")
flingTitle.Parent = flingFrame
flingTitle.Size = UDim2.new(1, 0, 0, 20)
flingTitle.Text = "💥 FLING PLAYER"
flingTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
flingTitle.BackgroundTransparency = 1
flingTitle.TextScaled = true
flingTitle.Font = Enum.Font.GothamBold

local flingInput = Instance.new("TextBox")
flingInput.Parent = flingFrame
flingInput.Size = UDim2.new(0.7, 0, 0, 25)
flingInput.Position = UDim2.new(0.02, 0, 0.5, 0)
flingInput.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
flingInput.TextColor3 = Color3.fromRGB(255, 255, 255)
flingInput.Text = "никнейм"
flingInput.TextScaled = true
flingInput.Font = Enum.Font.Gotham
flingInput.ClearTextOnFocus = true

local flingBtn = Instance.new("TextButton")
flingBtn.Parent = flingFrame
flingBtn.Size = UDim2.new(0.25, 0, 0, 25)
flingBtn.Position = UDim2.new(0.73, 0, 0.5, 0)
flingBtn.Text = "💥"
flingBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
flingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flingBtn.TextScaled = true
flingBtn.Font = Enum.Font.GothamBold

flingBtn.MouseButton1Click:Connect(function()
    local targetName = flingInput.Text
    if targetName == "" or targetName == "никнейм" then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "❌ ОШИБКА",
            Text = "Введи никнейм!",
            Duration = 2
        })
        return
    end
    
    local target = nil
    for _, v in pairs(game.Players:GetPlayers()) do
        if string.lower(v.Name) == string.lower(targetName) then
            target = v
            break
        end
    end
    
    if not target then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "❌ ОШИБКА",
            Text = "Игрок не найден!",
            Duration = 2
        })
        return
    end
    
    if not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "❌ ОШИБКА",
            Text = "Игрок не в игре!",
            Duration = 2
        })
        return
    end
    
    local hrp = target.Character.HumanoidRootPart
    local humanoid = target.Character:FindFirstChild("Humanoid")
    
    if humanoid then
        humanoid.PlatformStand = true
    end
    
    hrp.Velocity = Vector3.new(
        math.random(-120, 120),
        math.random(80, 180),
        math.random(-120, 120)
    )
    
    task.wait(1.5)
    if humanoid then
        humanoid.PlatformStand = false
        hrp.Velocity = Vector3.new(0, 0, 0)
    end
    
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "💥 ФЛИНГ",
        Text = "Выкинул " .. target.Name,
        Duration = 2
    })
end)

-- ===== SHOOT MURDER (ОТДЕЛЬНОЕ ПЕРЕТАСКИВАЕМОЕ GUI) =====
local shootFrame = Instance.new("Frame")
shootFrame.Parent = screenGui
shootFrame.Size = UDim2.new(0, 140, 0, 55)
shootFrame.Position = UDim2.new(0.5, -70, 0.85, 0)
shootFrame.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
shootFrame.BackgroundTransparency = 0.15
shootFrame.Active = true
shootFrame.Draggable = true

local shootBtn = Instance.new("TextButton")
shootBtn.Parent = shootFrame
shootBtn.Size = UDim2.new(1, 0, 1, 0)
shootBtn.Text = "🔫 SHOOT\nMURDER"
shootBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
shootBtn.BackgroundTransparency = 0.5
shootBtn.TextScaled = true
shootBtn.Font = Enum.Font.GothamBold

shootBtn.MouseButton1Click:Connect(function()
    local closestMurder = nil
    local closestDist = math.huge
    
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local isMurder = v.Team and v.Team.Name == "Murder"
            if isMurder then
                local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    closestMurder = v
                end
            end
        end
    end
    
    if closestMurder and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(
            player.Character.HumanoidRootPart.Position,
            closestMurder.Character.HumanoidRootPart.Position
        )
        local gun = player.Backpack:FindFirstChild("Gun") or player.Character:FindFirstChild("Gun")
        if gun and gun:IsA("Tool") then
            gun:Activate()
            wait(0.1)
            gun:Deactivate()
        end
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🔫 ВЫСТРЕЛ!",
            Text = "Убит: " .. closestMurder.Name,
            Duration = 2
        })
    else
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "❌ ОШИБКА",
            Text = "Murder не найден!",
            Duration = 2
        })
    end
end)

-- ===== СОЗДАЁМ КНОПКИ =====
local y = 10

-- ===== ANTI-FLING =====
createToggle("🛡️ Anti-Fling", y, function(v) 
    antiFlingOn = v
    if v then
        startAntiFling()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "🛡️ ANTI-FLING",
            Text = "Защита от выкидываний АКТИВНА!",
            Duration = 2
        })
    else
        if antiFlingConnection then
            antiFlingConnection:Disconnect()
            antiFlingConnection = nil
        end
    end
end)

-- ===== КНОПКА ЗАКРЫТЬ =====
local closeBtn = Instance.new("TextButton")
closeBtn.Parent = mainFrame
closeBtn.Size = UDim2.new(0.1, 0, 0, 25)
closeBtn.Position = UDim2.new(0.9, 0, 0, 0)
closeBtn.Text = "✕"
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

print("✅ FOCUSHUB MM2 ЗАПУЩЕН!")
print("🛡️ Anti-Fling добавлен!")
print("🔫 Shoot Murder GUI добавлен!")
print("💥 Fling по нику добавлен!")
