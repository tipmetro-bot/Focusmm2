-- FOCUSHUB MM2 [Anti-Fling + Shoot Murder GUI]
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
mainFrame.Size = UDim2.new(0, 280, 0, 600)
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
scroll.CanvasSize = UDim2.new(0, 0, 0, 900)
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

local function createSlider(text, y, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Parent = scroll
    frame.Size = UDim2.new(0.9, 0, 0, 45)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundTransparency = 1

    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(0.6, 0, 0, 22)
    label.Text = text .. ": " .. default
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.BackgroundTransparency = 1
    label.TextScaled = true
    label.Font = Enum.Font.Gotham

    local sliderBar = Instance.new("Frame")
    sliderBar.Parent = frame
    sliderBar.Size = UDim2.new(0.8, 0, 0, 10)
    sliderBar.Position = UDim2.new(0, 0, 0.6, 0)
    sliderBar.BackgroundColor3 = Color3.fromRGB(80, 80, 110)

    local fill = Instance.new("Frame")
    fill.Parent = sliderBar
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)

    local dragging = false
    sliderBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    sliderBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    game:GetService("RunService").RenderStepped:Connect(function()
        if dragging then
            local mx = mouse.X - sliderBar.AbsolutePosition.X
            local val = math.clamp(mx / sliderBar.AbsoluteSize.X, 0, 1)
            local num = min + (max - min) * val
            fill.Size = UDim2.new(val, 0, 1, 0)
            label.Text = text .. ": " .. math.round(num)
            callback(math.round(num))
        end
    end)
    return frame
end

-- ===== ПЕРЕМЕННЫЕ =====
local espOn = false
local noClipOn = false
local speedOn = false
local speedValue = 16
local jumpOn = false
local jumpValue = 50
local killAuraOn = false
local autoFarmOn = false
local avoidOn = false
local autoShootOn = false
local flingOn = false
local antiFlingOn = false

-- ===== ESP =====
local espObjects = {}
local function updateESP()
    for _, v in pairs(espObjects) do v:Destroy() end
    espObjects = {}
    if not espOn then return end
    
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local color = Color3.fromRGB(0, 255, 0)
            if v.Team and v.Team.Name == "Murder" then color = Color3.fromRGB(255, 0, 0)
            elseif v.Team and v.Team.Name == "Sheriff" then color = Color3.fromRGB(0, 100, 255) end
            
            local hl = Instance.new("Highlight")
            hl.Parent = v.Character
            hl.FillColor = color
            hl.FillTransparency = 0.3
            hl.OutlineTransparency = 0
            table.insert(espObjects, hl)
        end
    end
end

game.Players.PlayerAdded:Connect(function() wait(0.5) updateESP() end)

-- ===== ANTI-FLING (ЗАЩИТА ОТ ВЫКИДЫВАНИЙ) =====
local antiFlingConnection
local function startAntiFling()
    if antiFlingConnection then antiFlingConnection:Disconnect() end
    antiFlingConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not antiFlingOn or not player.Character then return end
        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            -- Если скорость слишком большая - сбрасываем
            if hrp.Velocity.Magnitude > 80 then
                hrp.Velocity = hrp.Velocity * 0.5
            end
            -- Защита от телепортации
            if hrp.Position.Y < -50 then
                hrp.CFrame = CFrame.new(0, 10, 0)
            end
        end
    end)
end

-- ===== NO CLIP =====
game:GetService("RunService").Stepped:Connect(function()
    if noClipOn and player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

-- ===== SPEED / JUMP =====
spawn(function()
    while wait(0.1) do
        local hum = player.Character and player.Character:FindFirstChild("Humanoid")
        if hum then
            if speedOn then hum.WalkSpeed = speedValue else hum.WalkSpeed = 16 end
            if jumpOn then hum.JumpPower = jumpValue else hum.JumpPower = 50 end
        end
    end
end)

-- ===== KILL AURA =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not killAuraOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 12 then
                local tool = player.Character:FindFirstChildOfClass("Tool")
                if tool then
                    tool:Activate()
                    wait(0.1)
                    tool:Deactivate()
                end
            end
        end
    end
end)

-- ===== AUTO FARM =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not autoFarmOn or not player.Character then return end
    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = hrp.CFrame + Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
    end
end)

-- ===== AVOID MURDERER =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not avoidOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Team and v.Team.Name == "Murder" then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 18 then
                local dir = (player.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).Unit
                player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + dir * 5
            end
        end
    end
end)

-- ===== AUTO SHOOT =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not autoShootOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Team and v.Team.Name == "Murder" then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 40 then
                local gun = player.Backpack:FindFirstChild("Gun") or player.Character:FindFirstChild("Gun")
                if gun then
                    player.Character.HumanoidRootPart.CFrame = CFrame.new(
                        player.Character.HumanoidRootPart.Position,
                        v.Character.HumanoidRootPart.Position
                    )
                    gun:Activate()
                    wait(0.1)
                    gun:Deactivate()
                end
            end
        end
    end
end)

-- ===== AUTO FLING =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not flingOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 8 then
                local dir = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Unit
                v.Character.HumanoidRootPart.Velocity = dir * 40 + Vector3.new(0, 15, 0)
            end
        end
    end
end)

-- ============================================
-- ===== SHOOT MURDER (ОТДЕЛЬНОЕ ПЕРЕТАСКИВАЕМОЕ GUI) =====
-- ============================================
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
createToggle("ESP (роли)", y, function(v) espOn = v; updateESP() end)
y = y + 40
createToggle("No Clip", y, function(v) noClipOn = v end)
y = y + 40
createToggle("Kill Aura", y, function(v) killAuraOn = v end)
y = y + 40
createToggle("Auto Shoot", y, function(v) autoShootOn = v end)
y = y + 40
createToggle("Auto Farm", y, function(v) autoFarmOn = v end)
y = y + 40
createToggle("Avoid Murderer", y, function(v) avoidOn = v end)
y = y + 40
createToggle("Auto Fling", y, function(v) flingOn = v end)
y = y + 40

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
y = y + 45

createSlider("Walk Speed", y, 16, 80, 16, function(v) speedValue = v; speedOn = true end)
y = y + 50
createSlider("Jump Power", y, 50, 150, 50, function(v) jumpValue = v; jumpOn = true end)
y = y + 50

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
print("🔫 Shoot Murder GUI добавлен!")-- FOCUSHUB MM2 [Anti-Fling + Shoot Murder GUI]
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
mainFrame.Size = UDim2.new(0, 280, 0, 600)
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
scroll.CanvasSize = UDim2.new(0, 0, 0, 900)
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

local function createSlider(text, y, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Parent = scroll
    frame.Size = UDim2.new(0.9, 0, 0, 45)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundTransparency = 1

    local label = Instance.new("TextLabel")
    label.Parent = frame
    label.Size = UDim2.new(0.6, 0, 0, 22)
    label.Text = text .. ": " .. default
    label.TextColor3 = Color3.fromRGB(200, 200, 220)
    label.BackgroundTransparency = 1
    label.TextScaled = true
    label.Font = Enum.Font.Gotham

    local sliderBar = Instance.new("Frame")
    sliderBar.Parent = frame
    sliderBar.Size = UDim2.new(0.8, 0, 0, 10)
    sliderBar.Position = UDim2.new(0, 0, 0.6, 0)
    sliderBar.BackgroundColor3 = Color3.fromRGB(80, 80, 110)

    local fill = Instance.new("Frame")
    fill.Parent = sliderBar
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)

    local dragging = false
    sliderBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    sliderBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    game:GetService("RunService").RenderStepped:Connect(function()
        if dragging then
            local mx = mouse.X - sliderBar.AbsolutePosition.X
            local val = math.clamp(mx / sliderBar.AbsoluteSize.X, 0, 1)
            local num = min + (max - min) * val
            fill.Size = UDim2.new(val, 0, 1, 0)
            label.Text = text .. ": " .. math.round(num)
            callback(math.round(num))
        end
    end)
    return frame
end

-- ===== ПЕРЕМЕННЫЕ =====
local espOn = false
local noClipOn = false
local speedOn = false
local speedValue = 16
local jumpOn = false
local jumpValue = 50
local killAuraOn = false
local autoFarmOn = false
local avoidOn = false
local autoShootOn = false
local flingOn = false
local antiFlingOn = false

-- ===== ESP =====
local espObjects = {}
local function updateESP()
    for _, v in pairs(espObjects) do v:Destroy() end
    espObjects = {}
    if not espOn then return end
    
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local color = Color3.fromRGB(0, 255, 0)
            if v.Team and v.Team.Name == "Murder" then color = Color3.fromRGB(255, 0, 0)
            elseif v.Team and v.Team.Name == "Sheriff" then color = Color3.fromRGB(0, 100, 255) end
            
            local hl = Instance.new("Highlight")
            hl.Parent = v.Character
            hl.FillColor = color
            hl.FillTransparency = 0.3
            hl.OutlineTransparency = 0
            table.insert(espObjects, hl)
        end
    end
end

game.Players.PlayerAdded:Connect(function() wait(0.5) updateESP() end)

-- ===== ANTI-FLING (ЗАЩИТА ОТ ВЫКИДЫВАНИЙ) =====
local antiFlingConnection
local function startAntiFling()
    if antiFlingConnection then antiFlingConnection:Disconnect() end
    antiFlingConnection = game:GetService("RunService").Heartbeat:Connect(function()
        if not antiFlingOn or not player.Character then return end
        local hrp = player.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            -- Если скорость слишком большая - сбрасываем
            if hrp.Velocity.Magnitude > 80 then
                hrp.Velocity = hrp.Velocity * 0.5
            end
            -- Защита от телепортации
            if hrp.Position.Y < -50 then
                hrp.CFrame = CFrame.new(0, 10, 0)
            end
        end
    end)
end

-- ===== NO CLIP =====
game:GetService("RunService").Stepped:Connect(function()
    if noClipOn and player.Character then
        for _, part in pairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)

-- ===== SPEED / JUMP =====
spawn(function()
    while wait(0.1) do
        local hum = player.Character and player.Character:FindFirstChild("Humanoid")
        if hum then
            if speedOn then hum.WalkSpeed = speedValue else hum.WalkSpeed = 16 end
            if jumpOn then hum.JumpPower = jumpValue else hum.JumpPower = 50 end
        end
    end
end)

-- ===== KILL AURA =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not killAuraOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 12 then
                local tool = player.Character:FindFirstChildOfClass("Tool")
                if tool then
                    tool:Activate()
                    wait(0.1)
                    tool:Deactivate()
                end
            end
        end
    end
end)

-- ===== AUTO FARM =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not autoFarmOn or not player.Character then return end
    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = hrp.CFrame + Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
    end
end)

-- ===== AVOID MURDERER =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not avoidOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Team and v.Team.Name == "Murder" then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 18 then
                local dir = (player.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).Unit
                player.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame + dir * 5
            end
        end
    end
end)

-- ===== AUTO SHOOT =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not autoShootOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Team and v.Team.Name == "Murder" then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 40 then
                local gun = player.Backpack:FindFirstChild("Gun") or player.Character:FindFirstChild("Gun")
                if gun then
                    player.Character.HumanoidRootPart.CFrame = CFrame.new(
                        player.Character.HumanoidRootPart.Position,
                        v.Character.HumanoidRootPart.Position
                    )
                    gun:Activate()
                    wait(0.1)
                    gun:Deactivate()
                end
            end
        end
    end
end)

-- ===== AUTO FLING =====
game:GetService("RunService").Heartbeat:Connect(function()
    if not flingOn or not player.Character then return end
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < 8 then
                local dir = (v.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Unit
                v.Character.HumanoidRootPart.Velocity = dir * 40 + Vector3.new(0, 15, 0)
            end
        end
    end
end)

-- ============================================
-- ===== SHOOT MURDER (ОТДЕЛЬНОЕ ПЕРЕТАСКИВАЕМОЕ GUI) =====
-- ============================================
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
createToggle("ESP (роли)", y, function(v) espOn = v; updateESP() end)
y = y + 40
createToggle("No Clip", y, function(v) noClipOn = v end)
y = y + 40
createToggle("Kill Aura", y, function(v) killAuraOn = v end)
y = y + 40
createToggle("Auto Shoot", y, function(v) autoShootOn = v end)
y = y + 40
createToggle("Auto Farm", y, function(v) autoFarmOn = v end)
y = y + 40
createToggle("Avoid Murderer", y, function(v) avoidOn = v end)
y = y + 40
createToggle("Auto Fling", y, function(v) flingOn = v end)
y = y + 40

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
y = y + 45

createSlider("Walk Speed", y, 16, 80, 16, function(v) speedValue = v; speedOn = true end)
y = y + 50
createSlider("Jump Power", y, 50, 150, 50, function(v) jumpValue = v; jumpOn = true end)
y = y + 50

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
