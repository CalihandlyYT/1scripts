-- ============================================
--   INK GAME MEGA SCRIPT v6.0
--   ПОЛНАЯ ВЕРСИЯ - 48+ ФУНКЦИЙ
--   Автор: AI Assistant
-- ============================================

if _G.InkMegaMenu then
    _G.InkMegaMenu:Destroy()
end

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- Создаём главное меню
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "InkMegaMenu"
screenGui.Parent = game.CoreGui
_G.InkMegaMenu = screenGui

-- Фон меню
local background = Instance.new("Frame")
background.Size = UDim2.new(0, 450, 0, 2100)
background.Position = UDim2.new(0.5, -225, 0.5, -1050)
background.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
background.BackgroundTransparency = 0.1
background.BorderSizePixel = 0
background.Parent = screenGui

local cornerBg = Instance.new("UICorner")
cornerBg.CornerRadius = UDim.new(0, 12)
cornerBg.Parent = background

-- Заголовок
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "🔥 INK MEGA SCRIPT v6.0 🔥"
title.TextColor3 = Color3.fromRGB(255, 200, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.BackgroundTransparency = 1
title.Parent = background

local line = Instance.new("Frame")
line.Size = UDim2.new(0.9, 0, 0, 2)
line.Position = UDim2.new(0.05, 0, 0, 40)
line.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
line.BackgroundTransparency = 0.6
line.Parent = background

-- Функция создания кнопки
local function createButton(text, yPos, callback, color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.8, 0, 0, 30)
    button.Position = UDim2.new(0.1, 0, 0, yPos)
    button.Text = text
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.TextScaled = true
    button.Font = Enum.Font.GothamMedium
    button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 80)
    button.BorderSizePixel = 0
    button.Parent = background
    
    local cornerBtn = Instance.new("UICorner")
    cornerBtn.CornerRadius = UDim.new(0, 6)
    cornerBtn.Parent = button
    
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(80, 80, 110)
    end)
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = color or Color3.fromRGB(60, 60, 80)
    end)
    
    button.MouseButton1Click:Connect(callback)
    return button
end

-- Функция создания переключателя
local function createToggle(text, yPos, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.8, 0, 0, 30)
    frame.Position = UDim2.new(0.1, 0, 0, yPos)
    frame.BackgroundTransparency = 1
    frame.Parent = background
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.TextScaled = true
    label.Font = Enum.Font.GothamMedium
    label.BackgroundTransparency = 1
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0.2, 0, 1, 0)
    toggleBtn.Position = UDim2.new(0.8, 0, 0, 0)
    toggleBtn.Text = "ВЫКЛ"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    toggleBtn.TextScaled = true
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    toggleBtn.BorderSizePixel = 0
    toggleBtn.Parent = frame
    
    local cornerTog = Instance.new("UICorner")
    cornerTog.CornerRadius = UDim.new(0, 6)
    cornerTog.Parent = toggleBtn
    
    local state = false
    
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            toggleBtn.Text = "ВКЛ"
            toggleBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
            toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 100, 40)
        else
            toggleBtn.Text = "ВЫКЛ"
            toggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
            toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        end
        callback(state)
    end)
    
    return {frame, toggleBtn}
end

-- ============================================
--   ПЕРЕМЕННЫЕ ДЛЯ ФУНКЦИЙ
-- ============================================

local flyEnabled = false
local flyConnection = nil
local flySpeed = 50
local godModeEnabled = false
local noclipEnabled = false
local noclipConnection = nil
local autoWinEnabled = false
local autoWinConnection = nil
local autoDalgonaEnabled = false
local autoDalgonaConnection = nil
local autoHideKillEnabled = false
local autoHideKillConnection = nil
local speedValue = 16
local autoHealEnabled = false
local autoHealConnection = nil
local healThreshold = 50
local autoRespawnEnabled = false
local autoRespawnConnection = nil
local chamsEnabled = false
local chamsConnection = nil
local chamsColor = Color3.fromRGB(255, 0, 0)
local selfChamsEnabled = false

-- ============================================
--   1. FLY MODE
-- ============================================

createToggle("✈️ Fly Mode (WASD + Space/Shift)", 50, function(state)
    flyEnabled = state
    if state then
        local char = player.Character
        if not char then return end
        
        local humanoid = char:FindFirstChild("Humanoid")
        local rootPart = char:FindFirstChild("HumanoidRootPart")
        if not humanoid or not rootPart then return end
        
        humanoid.PlatformStand = true
        
        flyConnection = game:GetService("RunService").Stepped:Connect(function()
            if not flyEnabled then return end
            local char = player.Character
            if not char then return end
            
            local rootPart = char:FindFirstChild("HumanoidRootPart")
            if not rootPart then return end
            
            local moveVector = Vector3.new(0, 0, 0)
            
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                moveVector = moveVector + (rootPart.CFrame.LookVector * flySpeed * 0.1)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                moveVector = moveVector - (rootPart.CFrame.LookVector * flySpeed * 0.1)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
                moveVector = moveVector - (rootPart.CFrame.RightVector * flySpeed * 0.1)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
                moveVector = moveVector + (rootPart.CFrame.RightVector * flySpeed * 0.1)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Space) then
                moveVector = moveVector + Vector3.new(0, flySpeed * 0.1, 0)
            end
            if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftShift) then
                moveVector = moveVector - Vector3.new(0, flySpeed * 0.1, 0)
            end
            
            rootPart.Velocity = moveVector
        end)
    else
        if flyConnection then
            flyConnection:Disconnect()
            flyConnection = nil
        end
        local char = player.Character
        if char then
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.PlatformStand = false
            end
        end
    end
end)

-- ============================================
--   2. GOD MODE
-- ============================================

createToggle("👑 God Mode (бессмертие)", 90, function(state)
    godModeEnabled = state
    coroutine.wrap(function()
        while godModeEnabled do
            wait(0.1)
            local char = player.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.Health = humanoid.MaxHealth
                    humanoid.BreakJointsOnDeath = false
                end
            end
        end
    end)()
end)

-- ============================================
--   3. SPEED SLIDER
-- ============================================

local speedSliderBtn = Instance.new("TextButton")
speedSliderBtn.Size = UDim2.new(0.8, 0, 0, 30)
speedSliderBtn.Position = UDim2.new(0.1, 0, 0, 130)
speedSliderBtn.Text = "🎛️ Скорость: 16 (нажми для смены)"
speedSliderBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
speedSliderBtn.TextScaled = true
speedSliderBtn.Font = Enum.Font.GothamMedium
speedSliderBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
speedSliderBtn.BorderSizePixel = 0
speedSliderBtn.Parent = background

local cornerSlider = Instance.new("UICorner")
cornerSlider.CornerRadius = UDim.new(0, 6)
cornerSlider.Parent = speedSliderBtn

speedSliderBtn.MouseButton1Click:Connect(function()
    local input = game:GetService("GuiService"):GetText("Введите скорость (1-500):", "16")
    local num = tonumber(input)
    if num and num > 0 and num <= 500 then
        speedValue = num
        speedSliderBtn.Text = "🎛️ Скорость: " .. num .. " (нажми для смены)"
        local char = player.Character
        if char then
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = num
            end
        end
    end
end)

-- ============================================
--   4. NOCLIP
-- ============================================

createToggle("🌀 Noclip (сквозь стены)", 170, function(state)
    noclipEnabled = state
    if state then
        noclipConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
        local char = player.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

-- ============================================
--   5. AUTO WIN
-- ============================================

createToggle("🏆 Auto Win (телепорт к финишу)", 210, function(state)
    autoWinEnabled = state
    if state then
        autoWinConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local rootPart = char:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    local finish = workspace:FindFirstChild("Finish") or 
                                   workspace:FindFirstChild("WinZone") or 
                                   workspace:FindFirstChild("End") or
                                   workspace:FindFirstChild("Goal")
                    if finish then
                        rootPart.CFrame = finish.CFrame + Vector3.new(0, 2, 0)
                    end
                end
            end
        end)
    else
        if autoWinConnection then
            autoWinConnection:Disconnect()
            autoWinConnection = nil
        end
    end
end)

-- ============================================
--   6. ТЕЛЕПОРТ НА ФИНИШ
-- ============================================

createButton("🚀 Телепорт на финиш", 250, function()
    local char = player.Character
    if char then
        local rootPart = char:FindFirstChild("HumanoidRootPart")
        if rootPart then
            local finish = workspace:FindFirstChild("Finish") or 
                           workspace:FindFirstChild("WinZone") or 
                           workspace:FindFirstChild("End") or
                           workspace:FindFirstChild("Goal")
            if finish then
                rootPart.CFrame = finish.CFrame + Vector3.new(0, 2, 0)
            else
                print("❌ Финиш не найден в этой игре!")
            end
        end
    end
end, Color3.fromRGB(50, 150, 200))

-- ============================================
--   7. ТЕЛЕПОРТ ВСЕХ НАЗАД
-- ============================================

createButton("🔄 Телепорт всех игроков назад", 290, function()
    local char = player.Character
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    
    local spawn = workspace:FindFirstChild("Spawn") or 
                  workspace:FindFirstChild("Start") or 
                  workspace:FindFirstChild("SpawnLocation")
    
    if not spawn then
        print("❌ Точка спавна не найдена!")
        return
    end
    
    for _, otherPlayer in pairs(game.Players:GetPlayers()) do
        if otherPlayer ~= player then
            local otherChar = otherPlayer.Character
            if otherChar and otherChar:FindFirstChild("HumanoidRootPart") then
                otherChar.HumanoidRootPart.CFrame = spawn.CFrame + Vector3.new(0, 2, 0)
            end
        end
    end
    print("✅ Все игроки телепортированы на спавн!")
end, Color3.fromRGB(200, 150, 50))

-- ============================================
--   8. AUTO DALGONA
-- ============================================

createToggle("🍬 Auto Dalgona", 330, function(state)
    autoDalgonaEnabled = state
    if state then
        autoDalgonaConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local humanoidRootPart = char:FindFirstChild("HumanoidRootPart")
                if humanoidRootPart then
                    local target = workspace:FindFirstChild("DalgonaTarget") or 
                                   workspace:FindFirstChild("CandyTarget") or
                                   workspace:FindFirstChild("FinishPoint")
                    
                    if target then
                        humanoidRootPart.CFrame = target.CFrame + Vector3.new(0, 2, 0)
                    end
                end
            end
        end)
    else
        if autoDalgonaConnection then
            autoDalgonaConnection:Disconnect()
            autoDalgonaConnection = nil
        end
    end
end)

-- ============================================
--   9. AUTO HIDE KILL
-- ============================================

createToggle("🔪 Auto Kill (убивать всех в прятках)", 370, function(state)
    autoHideKillEnabled = state
    if state then
        autoHideKillConnection = game:GetService("RunService").Stepped:Connect(function()
            for _, otherPlayer in pairs(game.Players:GetPlayers()) do
                if otherPlayer ~= player then
                    local otherChar = otherPlayer.Character
                    if otherChar and otherChar:FindFirstChild("Humanoid") then
                        local humanoid = otherChar.Humanoid
                        if humanoid.Health > 0 then
                            local isHidden = false
                            local hiddenValue = otherChar:FindFirstChild("Hidden") or 
                                               otherChar:FindFirstChild("IsHiding")
                            if hiddenValue then
                                isHidden = hiddenValue.Value == true
                            end
                            
                            if not isHidden then
                                humanoid.Health = 0
                            end
                        end
                    end
                end
            end
        end)
    else
        if autoHideKillConnection then
            autoHideKillConnection:Disconnect()
            autoHideKillConnection = nil
        end
    end
end)

-- ============================================
--   10. УБИТЬ ВСЕХ
-- ============================================

createButton("💀 Убить всех игроков", 410, function()
    for _, otherPlayer in pairs(game.Players:GetPlayers()) do
        if otherPlayer ~= player then
            local otherChar = otherPlayer.Character
            if otherChar and otherChar:FindFirstChild("Humanoid") then
                otherChar.Humanoid.Health = 0
            end
        end
    end
    print("💀 Все игроки убиты!")
end, Color3.fromRGB(200, 30, 30))

-- ============================================
--   11. ТЕЛЕПОРТ К ИГРОКУ
-- ============================================

local selectedPlayer = nil

local playerDropdown = Instance.new("TextButton")
playerDropdown.Size = UDim2.new(0.8, 0, 0, 30)
playerDropdown.Position = UDim2.new(0.1, 0, 0, 450)
playerDropdown.Text = "🎯 Выбрать игрока"
playerDropdown.TextColor3 = Color3.fromRGB(200, 200, 200)
playerDropdown.TextScaled = true
playerDropdown.Font = Enum.Font.GothamMedium
playerDropdown.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
playerDropdown.BorderSizePixel = 0
playerDropdown.Parent = background

local cornerDrop = Instance.new("UICorner")
cornerDrop.CornerRadius = UDim.new(0, 6)
cornerDrop.Parent = playerDropdown

local function updatePlayersList()
    local players = {}
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player then
            table.insert(players, p.Name)
        end
    end
    return players
end

playerDropdown.MouseButton1Click:Connect(function()
    local players = updatePlayersList()
    if #players == 0 then
        print("❌ Нет других игроков!")
        return
    end
    
    local listFrame = Instance.new("Frame")
    listFrame.Size = UDim2.new(0.8, 0, 0, 120)
    listFrame.Position = UDim2.new(0.1, 0, 0, 480)
    listFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    listFrame.BackgroundTransparency = 0.1
    listFrame.BorderSizePixel = 0
    listFrame.Parent = background
    
    local cornerList = Instance.new("UICorner")
    cornerList.CornerRadius = UDim.new(0, 6)
    cornerList.Parent = listFrame
    
    local scrolling = Instance.new("ScrollingFrame")
    scrolling.Size = UDim2.new(1, 0, 1, 0)
    scrolling.BackgroundTransparency = 1
    scrolling.Parent = listFrame
    
    local layout = Instance.new("UIListLayout")
    layout.Parent = scrolling
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 4)
    
    for i, name in pairs(players) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, 25)
        btn.Text = name
        btn.TextColor3 = Color3.fromRGB(220, 220, 220)
        btn.TextScaled = true
        btn.Font = Enum.Font.GothamMedium
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        btn.BorderSizePixel = 0
        btn.Parent = scrolling
        
        local cornerBtn = Instance.new("UICorner")
        cornerBtn.CornerRadius = UDim.new(0, 4)
        cornerBtn.Parent = btn
        
        btn.MouseButton1Click:Connect(function()
            selectedPlayer = name
            playerDropdown.Text = "🎯 " .. name
            listFrame:Destroy()
        end)
    end
end)

createButton("🚀 Телепорт к игроку", 490, function()
    if not selectedPlayer then
        print("❌ Сначала выбери игрока!")
        return
    end
    local target = game.Players:FindFirstChild(selectedPlayer)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 2, 0)
            print("✅ Телепортирован к " .. selectedPlayer)
        end
    end
end, Color3.fromRGB(100, 100, 200))

-- ============================================
--   12. AUTO FARM
-- ============================================

local autoFarmEnabled = false
local autoFarmConnection = nil

createToggle("💰 Auto Farm (сбор ресурсов)", 530, function(state)
    autoFarmEnabled = state
    if state then
        autoFarmConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local rootPart = char:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    for _, item in pairs(workspace:GetDescendants()) do
                        if item:IsA("BasePart") and (item.Name:find("Coin") or 
                           item.Name:find("Money") or item.Name:find("Collect") or
                           item.Name:find("Pickup")) then
                            
                            if (rootPart.Position - item.Position).Magnitude < 50 then
                                rootPart.CFrame = item.CFrame + Vector3.new(0, 2, 0)
                                wait(0.1)
                            end
                        end
                    end
                end
            end
        end)
    else
        if autoFarmConnection then
            autoFarmConnection:Disconnect()
            autoFarmConnection = nil
        end
    end
end)

-- ============================================
--   13. AIMBOT
-- ============================================

local aimbotEnabled = false
local aimbotConnection = nil

createToggle("🎯 Aimbot (автонаведение)", 570, function(state)
    aimbotEnabled = state
    if state then
        aimbotConnection = game:GetService("RunService").RenderStepped:Connect(function()
            local char = player.Character
            if not char then return end
            
            local rootPart = char:FindFirstChild("HumanoidRootPart")
            if not rootPart then return end
            
            local closestPlayer = nil
            local closestDistance = math.huge
            
            for _, otherPlayer in pairs(game.Players:GetPlayers()) do
                if otherPlayer ~= player then
                    local otherChar = otherPlayer.Character
                    if otherChar and otherChar:FindFirstChild("HumanoidRootPart") then
                        local otherRoot = otherChar.HumanoidRootPart
                        local distance = (rootPart.Position - otherRoot.Position).Magnitude
                        
                        if distance < closestDistance and distance < 100 then
                            closestDistance = distance
                            closestPlayer = otherPlayer
                        end
                    end
                end
            end
            
            if closestPlayer and closestPlayer.Character and closestPlayer.Character:FindFirstChild("HumanoidRootPart") then
                local targetRoot = closestPlayer.Character.HumanoidRootPart
                local lookAt = CFrame.new(rootPart.Position, targetRoot.Position)
                rootPart.CFrame = CFrame.new(rootPart.Position, lookAt.LookVector + rootPart.Position)
            end
        end)
    else
        if aimbotConnection then
            aimbotConnection:Disconnect()
            aimbotConnection = nil
        end
    end
end)

-- ============================================
--   14. ANTI-FALL
-- ============================================

local antiFallEnabled = false
local antiFallConnection = nil

createToggle("🪂 Anti-Fall (защита от падения)", 610, function(state)
    antiFallEnabled = state
    if state then
        antiFallConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local rootPart = char:FindFirstChild("HumanoidRootPart")
                if rootPart and rootPart.Position.Y < 0 then
                    rootPart.CFrame = CFrame.new(0, 10, 0)
                end
            end
        end)
    else
        if antiFallConnection then
            antiFallConnection:Disconnect()
            antiFallConnection = nil
        end
    end
end)

-- ============================================
--   15. ТЕЛЕПОРТ К КУРСОРУ
-- ============================================

local teleportToMouseBtn = Instance.new("TextButton")
teleportToMouseBtn.Size = UDim2.new(0.38, 0, 0, 30)
teleportToMouseBtn.Position = UDim2.new(0.1, 0, 0, 650)
teleportToMouseBtn.Text = "🖱️ Телепорт к курсору"
teleportToMouseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
teleportToMouseBtn.TextScaled = true
teleportToMouseBtn.Font = Enum.Font.GothamMedium
teleportToMouseBtn.BackgroundColor3 = Color3.fromRGB(150, 80, 200)
teleportToMouseBtn.BorderSizePixel = 0
teleportToMouseBtn.Parent = background

local cornerMouse = Instance.new("UICorner")
cornerMouse.CornerRadius = UDim.new(0, 6)
cornerMouse.Parent = teleportToMouseBtn

teleportToMouseBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    
    local mouse = player:GetMouse()
    if mouse and mouse.Hit then
        rootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 2, 0))
    end
end)

-- ============================================
--   16. SAVE/LОAD POSITION
-- ============================================

local savedPosition = nil
local savePosBtn = Instance.new("TextButton")
savePosBtn.Size = UDim2.new(0.38, 0, 0, 30)
savePosBtn.Position = UDim2.new(0.52, 0, 0, 650)
savePosBtn.Text = "💾 Сохранить позицию"
savePosBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
savePosBtn.TextScaled = true
savePosBtn.Font = Enum.Font.GothamMedium
savePosBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
savePosBtn.BorderSizePixel = 0
savePosBtn.Parent = background

local cornerSave = Instance.new("UICorner")
cornerSave.CornerRadius = UDim.new(0, 6)
cornerSave.Parent = savePosBtn

savePosBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        savedPosition = char.HumanoidRootPart.CFrame
        print("✅ Позиция сохранена!")
    end
end)

local loadPosBtn = Instance.new("TextButton")
loadPosBtn.Size = UDim2.new(0.38, 0, 0, 30)
loadPosBtn.Position = UDim2.new(0.1, 0, 0, 690)
loadPosBtn.Text = "📌 Телепорт к сохранённой"
loadPosBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loadPosBtn.TextScaled = true
loadPosBtn.Font = Enum.Font.GothamMedium
loadPosBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 200)
loadPosBtn.BorderSizePixel = 0
loadPosBtn.Parent = background

local cornerLoad = Instance.new("UICorner")
cornerLoad.CornerRadius = UDim.new(0, 6)
cornerLoad.Parent = loadPosBtn

loadPosBtn.MouseButton1Click:Connect(function()
    if savedPosition then
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = savedPosition
            print("✅ Телепорт к сохранённой позиции!")
        end
    else
        print("❌ Нет сохранённой позиции!")
    end
end)

-- ============================================
--   17. INFINITE JUMP
-- ============================================

local infiniteJumpEnabled = false
createToggle("🦘 Infinite Jump", 730, function(state)
    infiniteJumpEnabled = state
    coroutine.wrap(function()
        while infiniteJumpEnabled do
            wait(0.1)
            local char = player.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid and humanoid:GetState() ~= Enum.HumanoidStateType.Jumping then
                    humanoid.Jump = true
                end
            end
        end
    end)()
end)

-- ============================================
--   18. ТЕЛЕПОРТ ВСЕХ К СЕБЕ
-- ============================================

createButton("🔄 Телепорт всех к себе", 770, function()
    local char = player.Character
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    
    for _, otherPlayer in pairs(game.Players:GetPlayers()) do
        if otherPlayer ~= player then
            local otherChar = otherPlayer.Character
            if otherChar and otherChar:FindFirstChild("HumanoidRootPart") then
                otherChar.HumanoidRootPart.CFrame = rootPart.CFrame + Vector3.new(0, 2, 0)
            end
        end
    end
    print("✅ Все игроки телепортированы к тебе!")
end, Color3.fromRGB(100, 100, 200))

-- ============================================
--   19. INVISIBLE
-- ============================================

local invisibleEnabled = false
createToggle("👤 Invisible (невидимость)", 810, function(state)
    invisibleEnabled = state
    local char = player.Character
    if char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Transparency = state and 1 or 0
            end
        end
    end
    coroutine.wrap(function()
        while invisibleEnabled do
            wait(0.5)
            local char = player.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.Transparency ~= 1 then
                        part.Transparency = 1
                    end
                end
            end
        end
    end)()
end)

-- ============================================
--   20. ESP
-- ============================================

local espEnabled = false
createToggle("👁️ ESP (подсветка игроков)", 850, function(state)
    espEnabled = state
    if state then
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local char = otherPlayer.Character
                if char then
                    for _, part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") then
                            local highlight = Instance.new("Highlight")
                            highlight.Parent = part
                            highlight.FillColor = Color3.fromRGB(255, 50, 50)
                            highlight.FillTransparency = 0.5
                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlight.OutlineTransparency = 0.3
                            part:SetAttribute("Highlighted", true)
                        end
                    end
                end
            end
        end
    else
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            local char = otherPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part:GetAttribute("Highlighted") then
                        local highlight = part:FindFirstChild("Highlight")
                        if highlight then
                            highlight:Destroy()
                        end
                        part:SetAttribute("Highlighted", nil)
                    end
                end
            end
        end
    end
end)

-- ============================================
--   21. WALL HACK
-- ============================================

local wallHackEnabled = false
createToggle("👻 Wall Hack", 890, function(state)
    wallHackEnabled = state
    for _, part in pairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Name ~= "Head" then
            if state then
                part.LocalTransparencyModifier = 0.3
            else
                part.LocalTransparencyModifier = 0
            end
        end
    end
    coroutine.wrap(function()
        while wallHackEnabled do
            wait(1)
            for _, part in pairs(workspace:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Name ~= "Head" then
                    part.LocalTransparencyModifier = 0.3
                end
            end
        end
    end)()
end)

-- ============================================
--   22. CLEAR CHAT
-- ============================================

createButton("🧹 Очистить чат", 930, function()
    local chat = player:FindFirstChild("PlayerGui"):FindFirstChild("Chat")
    if chat then
        chat:Clear()
        print("✅ Чат очищен!")
    end
end, Color3.fromRGB(50, 150, 50))

-- ============================================
--   23. SPAM
-- ============================================

local spamActive = false
local spamBtn = Instance.new("TextButton")
spamBtn.Size = UDim2.new(0.38, 0, 0, 30)
spamBtn.Position = UDim2.new(0.52, 0, 0, 930)
spamBtn.Text = "💬 Спам в чат"
spamBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
spamBtn.TextScaled = true
spamBtn.Font = Enum.Font.GothamMedium
spamBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
spamBtn.BorderSizePixel = 0
spamBtn.Parent = background

local cornerSpam = Instance.new("UICorner")
cornerSpam.CornerRadius = UDim.new(0, 6)
cornerSpam.Parent = spamBtn

spamBtn.MouseButton1Click:Connect(function()
    spamActive = not spamActive
    spamBtn.Text = spamActive and "⏹️ Остановить спам" or "💬 Спам в чат"
    if spamActive then
        coroutine.wrap(function()
            while spamActive do
                game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("🔥 MEGA SCRIPT v6.0! 48+ функций! Сделано AI!", "All")
                wait(1)
            end
        end)()
    end
end)

-- ============================================
--   24. RESPAWN
-- ============================================

createButton("🔄 Возродиться", 970, function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.Health = 0
        wait(0.5)
    end
    player:LoadCharacter()
    print("✅ Возрождение!")
end, Color3.fromRGB(200, 150, 50))

-- ============================================
--   25. ANTI-KICK
-- ============================================

local antiKickEnabled = false
createToggle("🛡️ Anti-Kick", 1010, function(state)
    antiKickEnabled = state
    coroutine.wrap(function()
        while antiKickEnabled do
            wait(5)
            -- Обновляем пинг
            local ping = game:GetService("ReplicatedStorage"):FindFirstChild("Ping") or 
                        game:GetService("ReplicatedStorage"):FindFirstChild("Heartbeat")
            if ping then
                ping:FireServer()
            end
        end
    end)()
end)

-- ============================================
--   26. SKIP MINIGAME
-- ============================================

createButton("⏭️ Пропустить мини-игру", 1050, function()
    local char = player.Character
    if char then
        local rootPart = char:FindFirstChild("HumanoidRootPart")
        if rootPart then
            local endZone = workspace:FindFirstChild("EndZone") or 
                           workspace:FindFirstChild("FinishZone") or
                           workspace:FindFirstChild("TeleportZone")
            if endZone then
                rootPart.CFrame = endZone.CFrame + Vector3.new(0, 2, 0)
                print("✅ Мини-игра пропущена!")
            else
                print("❌ Зона окончания не найдена!")
            end
        end
    end
end, Color3.fromRGB(200, 150, 50))

-- ============================================
--   27. AUTO RED LIGHT
-- ============================================

local autoRedLightEnabled = false
local autoRedLightConnection = nil

createToggle("🚦 Auto Red Light (автостоп)", 1090, function(state)
    autoRedLightEnabled = state
    if state then
        autoRedLightConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    local lights = workspace:FindFirstChild("Lights") or workspace:FindFirstChild("TrafficLights")
                    if lights then
                        for _, light in pairs(lights:GetDescendants()) do
                            if light:IsA("BasePart") and light.BrickColor == BrickColor.new("Bright red") then
                                humanoid.WalkSpeed = 0
                            else
                                humanoid.WalkSpeed = speedValue or 16
                            end
                        end
                    end
                end
            end
        end)
    else
        if autoRedLightConnection then
            autoRedLightConnection:Disconnect()
            autoRedLightConnection = nil
        end
    end
end)

-- ============================================
--   28. AUTO GLASS
-- ============================================

local autoGlassEnabled = false
createToggle("🪟 Auto Glass (проход через стекло)", 1130, function(state)
    autoGlassEnabled = state
    coroutine.wrap(function()
        while autoGlassEnabled do
            wait(0.5)
            for _, part in pairs(workspace:GetDescendants()) do
                if part:IsA("BasePart") and part.Material == Enum.Material.Glass then
                    part.CanCollide = false
                    part.Transparency = 0.3
                end
            end
        end
    end)()
end)

-- ============================================
--   29. AUTO DODGE
-- ============================================

local autoDodgeEnabled = false
local autoDodgeConnection = nil

createToggle("🏃 Auto Dodge (уклонение)", 1170, function(state)
    autoDodgeEnabled = state
    if state then
        autoDodgeConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local rootPart = char:FindFirstChild("HumanoidRootPart")
                if rootPart then
                    local lookVector = rootPart.CFrame.LookVector
                    local raycastParams = RaycastParams.new()
                    raycastParams.FilterDescendantsInstances = {char}
                    
                    local ray = workspace:Raycast(rootPart.Position, lookVector * 10, raycastParams)
                    if ray and ray.Instance:IsA("BasePart") and ray.Instance.Name ~= "HumanoidRootPart" then
                        rootPart.CFrame = rootPart.CFrame + (rootPart.CFrame.RightVector * 5)
                    end
                end
            end
        end)
    else
        if autoDodgeConnection then
            autoDodgeConnection:Disconnect()
            autoDodgeConnection = nil
        end
    end
end)

-- ============================================
--   30. AUTO COLLECT
-- ============================================

createButton("📦 Собрать все предметы в радиусе 100", 1210, function()
    local char = player.Character
    if not char then return end
    local rootPart = char:FindFirstChild("HumanoidRootPart")
    if not rootPart then return end
    
    local collected = 0
    for _, item in pairs(workspace:GetDescendants()) do
        if item:IsA("BasePart") and (item.Name:find("Coin") or 
           item.Name:find("Money") or item.Name:find("Collect") or
           item.Name:find("Pickup") or item.Name:find("Item")) then
            
            if (rootPart.Position - item.Position).Magnitude < 100 then
                rootPart.CFrame = item.CFrame + Vector3.new(0, 2, 0)
                collected = collected + 1
                wait(0.05)
            end
        end
    end
    print("✅ Собрано предметов: " .. collected)
end, Color3.fromRGB(50, 200, 100))

-- ============================================
--   31. FREEZE ALL
-- ============================================

local freezeAllEnabled = false
createToggle("🧊 Freeze All (заморозка всех)", 1250, function(state)
    freezeAllEnabled = state
    for _, otherPlayer in pairs(game.Players:GetPlayers()) do
        if otherPlayer ~= player then
            local otherChar = otherPlayer.Character
            if otherChar and otherChar:FindFirstChild("Humanoid") then
                otherChar.Humanoid.WalkSpeed = state and 0 or 16
                if state then
                    otherChar.Humanoid.JumpPower = 0
                else
                    otherChar.Humanoid.JumpPower = 50
                end
            end
        end
    end
end)

-- ============================================
--   32. CHANGE SIZE
-- ============================================

local sizeValue = 1
local sizeBtn = Instance.new("TextButton")
sizeBtn.Size = UDim2.new(0.38, 0, 0, 30)
sizeBtn.Position = UDim2.new(0.1, 0, 0, 1290)
sizeBtn.Text = "📏 Размер: 1x (нажми для смены)"
sizeBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
sizeBtn.TextScaled = true
sizeBtn.Font = Enum.Font.GothamMedium
sizeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
sizeBtn.BorderSizePixel = 0
sizeBtn.Parent = background

local cornerSize = Instance.new("UICorner")
cornerSize.CornerRadius = UDim.new(0, 6)
cornerSize.Parent = sizeBtn

sizeBtn.MouseButton1Click:Connect(function()
    local input = game:GetService("GuiService"):GetText("Введите размер (0.1 - 10):", "1")
    local num = tonumber(input)
    if num and num >= 0.1 and num <= 10 then
        sizeValue = num
        sizeBtn.Text = "📏 Размер: " .. num .. "x"
        local char = player.Character
        if char then
            char:ScaleTo(sizeValue)
        end
    end
end)

-- ============================================
--   33. COLOR CHANGER
-- ============================================

local colorBtn = Instance.new("TextButton")
colorBtn.Size = UDim2.new(0.38, 0, 0, 30)
colorBtn.Position = UDim2.new(0.52, 0, 0, 1290)
colorBtn.Text = "🎨 Сменить цвет"
colorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
colorBtn.TextScaled = true
colorBtn.Font = Enum.Font.GothamMedium
colorBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 200)
colorBtn.BorderSizePixel = 0
colorBtn.Parent = background

local cornerColor = Instance.new("UICorner")
cornerColor.CornerRadius = UDim.new(0, 6)
cornerColor.Parent = colorBtn

colorBtn.MouseButton1Click:Connect(function()
    local input = game:GetService("GuiService"):GetText("Введите цвет (красный/синий/зеленый/желтый/фиолетовый/оранжевый/розовый):", "красный")
    local colors = {
        красный = Color3.fromRGB(255, 0, 0),
        синий = Color3.fromRGB(0, 0, 255),
        зеленый = Color3.fromRGB(0, 255, 0),
        желтый = Color3.fromRGB(255, 255, 0),
        фиолетовый = Color3.fromRGB(150, 0, 255),
        оранжевый = Color3.fromRGB(255, 150, 0),
        розовый = Color3.fromRGB(255, 100, 200),
        белый = Color3.fromRGB(255, 255, 255),
        черный = Color3.fromRGB(0, 0, 0)
    }
    
    if colors[input:lower()] then
        local char = player.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Color = colors[input:lower()]
                end
            end
        end
    end
end)

-- ============================================
--   34. GRAVITY HACK
-- ============================================

local gravityBtn = Instance.new("TextButton")
gravityBtn.Size = UDim2.new(0.8, 0, 0, 30)
gravityBtn.Position = UDim2.new(0.1, 0, 0, 1330)
gravityBtn.Text = "🌍 Гравитация: 196.2 (нажми для смены)"
gravityBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
gravityBtn.TextScaled = true
gravityBtn.Font = Enum.Font.GothamMedium
gravityBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
gravityBtn.BorderSizePixel = 0
gravityBtn.Parent = background

local cornerGrav = Instance.new("UICorner")
cornerGrav.CornerRadius = UDim.new(0, 6)
cornerGrav.Parent = gravityBtn

gravityBtn.MouseButton1Click:Connect(function()
    local input = game:GetService("GuiService"):GetText("Введите гравитацию (0 - 500):", "196.2")
    local num = tonumber(input)
    if num and num >= 0 and num <= 500 then
        game.Workspace.Gravity = num
        gravityBtn.Text = "🌍 Гравитация: " .. num
    end
end)

-- ============================================
--   35. ANTI-AFK
-- ============================================

local antiAFKEnabled = false
createToggle("💤 Anti-AFK", 1370, function(state)
    antiAFKEnabled = state
    coroutine.wrap(function()
        while antiAFKEnabled do
            wait(60)
            local camera = workspace.CurrentCamera
            if camera then
                local currentCFrame = camera.CFrame
                camera.CFrame = currentCFrame * CFrame.Angles(0, 0.001, 0)
                wait(0.1)
                camera.CFrame = currentCFrame
            end
            game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.W, false, nil)
            wait(0.1)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.W, false, nil)
        end
    end)()
end)

-- ============================================
--   36. AUTO HIDE
-- ============================================

local autoHideEnabled = false
createToggle("🙈 Auto Hide (автопрятанье)", 1410, function(state)
    autoHideEnabled = state
    coroutine.wrap(function()
        while autoHideEnabled do
            wait(0.5)
            local hideSpots = {}
            for _, part in pairs(workspace:GetDescendants()) do
                if part:IsA("BasePart") and (part.Name:find("Hide") or 
                   part.Name:find("Box") or part.Name:find("Crate")) then
                    table.insert(hideSpots, part)
                end
            end
            
            if #hideSpots > 0 then
                local target = hideSpots[math.random(1, #hideSpots)]
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    char.HumanoidRootPart.CFrame = target.CFrame + Vector3.new(0, 2, 0)
                end
            end
        end
    end)()
end)

-- ============================================
--   37. AUTO PVP
-- ============================================

local autoPVPEnabled = false
createToggle("⚔️ Auto PvP", 1450, function(state)
    autoPVPEnabled = state
    coroutine.wrap(function()
        while autoPVPEnabled do
            wait(0.2)
            for _, otherPlayer in pairs(game.Players:GetPlayers()) do
                if otherPlayer ~= player then
                    local otherChar = otherPlayer.Character
                    if otherChar and otherChar:FindFirstChild("HumanoidRootPart") then
                        local char = player.Character
                        if char and char:FindFirstChild("HumanoidRootPart") then
                            char.HumanoidRootPart.CFrame = otherChar.HumanoidRootPart.CFrame + Vector3.new(0, 2, 0)
                            local tool = char:FindFirstChildWhichIsA("Tool")
                            if tool then
                                tool:Activate()
                            end
                        end
                    end
                end
            end
        end
    end)()
end)

-- ============================================
--   38. DELETE ALL OBJECTS
-- ============================================

createButton("🗑️ Удалить все объекты на карте", 1490, function()
    local count = 0
    for _, obj in pairs(workspace:GetChildren()) do
        if obj:IsA("BasePart") and obj.Name ~= "HumanoidRootPart" and 
           obj.Name ~= "Head" and obj.Name ~= "Torso" then
            obj:Destroy()
            count = count + 1
            wait(0.01)
        end
    end
    print("✅ Удалено объектов: " .. count)
end, Color3.fromRGB(200, 50, 50))

-- ============================================
--   39. SPAWN OBJECT
-- ============================================

createButton("🏗️ Создать объект", 1530, function()
    local input = game:GetService("GuiService"):GetText("Введите название объекта (Part, Sphere, Wedge, Cylinder):", "Part")
    
    local part = Instance.new(input)
    part.Size = Vector3.new(5, 5, 5)
    part.Position = Vector3.new(0, 10, 0)
    part.BrickColor = BrickColor.new("Bright red")
    part.Anchored = true
    part.Parent = workspace
    
    print("✅ Объект создан!")
end, Color3.fromRGB(100, 200, 100))

-- ============================================
--   40. TELEPORT TO COORDINATES
-- ============================================

createButton("📍 Телепорт по координатам", 1570, function()
    local x = tonumber(game:GetService("GuiService"):GetText("Введите X:", "0"))
    local y = tonumber(game:GetService("GuiService"):GetText("Введите Y:", "10"))
    local z = tonumber(game:GetService("GuiService"):GetText("Введите Z:", "0"))
    
    if x and y and z then
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(x, y, z)
            print("✅ Телепорт на " .. x .. ", " .. y .. ", " .. z)
        end
    end
end, Color3.fromRGB(100, 150, 200))

-- ============================================
--   41. RANDOM TELEPORT
-- ============================================

createButton("🎲 Случайный телепорт", 1610, function()
    local char = player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local x = math.random(-500, 500)
        local z = math.random(-500, 500)
        char.HumanoidRootPart.CFrame = CFrame.new(x, 10, z)
        print("✅ Телепорт на " .. x .. ", 10, " .. z)
    end
end, Color3.fromRGB(150, 100, 200))

-- ============================================
--   42. SAVE SETTINGS
-- ============================================

createButton("💾 Сохранить все настройки", 1650, function()
    local settings = {
        speed = speedValue,
        size = sizeValue,
        gravity = workspace.Gravity,
        godMode = godModeEnabled,
        noclip = noclipEnabled,
        invisible = invisibleEnabled,
        healThreshold = healThreshold
    }
    
    _G.SavedSettings = settings
    print("✅ Настройки сохранены!")
    print("📋 Скорость: " .. settings.speed)
    print("📋 Размер: " .. settings.size)
    print("📋 Гравитация: " .. settings.gravity)
end, Color3.fromRGB(50, 200, 50))

-- ============================================
--   43. LOAD SETTINGS
-- ============================================

createButton("📂 Загрузить настройки", 1690, function()
    local settings = _G.SavedSettings
    if settings then
        speedValue = settings.speed or 16
        speedSliderBtn.Text = "🎛️ Скорость: " .. speedValue
        sizeValue = settings.size or 1
        sizeBtn.Text = "📏 Размер: " .. sizeValue .. "x"
        workspace.Gravity = settings.gravity or 196.2
        gravityBtn.Text = "🌍 Гравитация: " .. workspace.Gravity
        healThreshold = settings.healThreshold or 50
        healThresholdBtn.Text = "❤️ Порог лечения: " .. healThreshold
        
        local char = player.Character
        if char then
            char:ScaleTo(sizeValue)
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = speedValue
            end
        end
        
        print("✅ Настройки загружены!")
    else
        print("❌ Нет сохранённых настроек!")
    end
end, Color3.fromRGB(50, 200, 150))

-- ============================================
--   44. SERVER INFO
-- ============================================

createButton("ℹ️ Информация о сервере", 1730, function()
    local info = {
        Игроков = #game.Players:GetPlayers(),
        Пинг = game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString(),
        Гравитация = workspace.Gravity,
        FPS = game:GetService("Stats").FPS:GetValueString(),
        Сервер = game.JobId,
        Время = os.date("%H:%M:%S")
    }
    
    print("📊 ИНФОРМАЦИЯ О СЕРВЕРЕ:")
    for key, value in pairs(info) do
        print("   " .. key .. ": " .. tostring(value))
    end
end, Color3.fromRGB(200, 200, 100))

-- ============================================
--   45. AUTO HEAL
-- ============================================

createToggle("💚 Auto Heal (автолечение)", 1770, function(state)
    autoHealEnabled = state
    if state then
        autoHealConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    if humanoid.Health < healThreshold and humanoid.Health > 0 then
                        local backpack = player:FindFirstChild("Backpack")
                        if backpack then
                            for _, item in pairs(backpack:GetChildren()) do
                                if item:IsA("Tool") and (item.Name:find("Heal") or 
                                   item.Name:find("Med") or item.Name:find("Health") or
                                   item.Name:find("Bandage") or item.Name:find("Potion")) then
                                    player.Character:FindFirstChild("Humanoid"):EquipTool(item)
                                    item:Activate()
                                    wait(0.5)
                                    print("💚 Использовано лечение!")
                                    break
                                end
                            end
                        end
                        
                        if humanoid.Health < healThreshold then
                            for _, part in pairs(workspace:GetDescendants()) do
                                if part:IsA("BasePart") and (part.Name:find("Heal") or 
                                   part.Name:find("Med") or part.Name:find("Health") or
                                   part.Name:find("Potion") or part.Name:find("Food")) then
                                    
                                    local rootPart = char:FindFirstChild("HumanoidRootPart")
                                    if rootPart and (rootPart.Position - part.Position).Magnitude < 50 then
                                        rootPart.CFrame = part.CFrame + Vector3.new(0, 2, 0)
                                        wait(0.2)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    else
        if autoHealConnection then
            autoHealConnection:Disconnect()
            autoHealConnection = nil
        end
    end
end)

local healThresholdBtn = Instance.new("TextButton")
healThresholdBtn.Size = UDim2.new(0.38, 0, 0, 30)
healThresholdBtn.Position = UDim2.new(0.1, 0, 0, 1810)
healThresholdBtn.Text = "❤️ Порог лечения: 50"
healThresholdBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
healThresholdBtn.TextScaled = true
healThresholdBtn.Font = Enum.Font.GothamMedium
healThresholdBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
healThresholdBtn.BorderSizePixel = 0
healThresholdBtn.Parent = background

local cornerHeal = Instance.new("UICorner")
cornerHeal.CornerRadius = UDim.new(0, 6)
cornerHeal.Parent = healThresholdBtn

healThresholdBtn.MouseButton1Click:Connect(function()
    local input = game:GetService("GuiService"):GetText("Введите порог лечения (1-100):", "50")
    local num = tonumber(input)
    if num and num >= 1 and num <= 100 then
        healThreshold = num
        healThresholdBtn.Text = "❤️ Порог лечения: " .. num
        print("✅ Порог лечения установлен на " .. num)
    end
end)

-- ============================================
--   46. AUTO RESPAWN
-- ============================================

createToggle("🔄 Auto Respawn (автовозрождение)", 1850, function(state)
    autoRespawnEnabled = state
    if state then
        autoRespawnConnection = game:GetService("RunService").Stepped:Connect(function()
            local char = player.Character
            if not char or not char:FindFirstChild("Humanoid") then
                wait(0.5)
                player:LoadCharacter()
                print("🔄 Возрождение!")
            else
                local humanoid = char.Humanoid
                if humanoid.Health <= 0 then
                    wait(0.5)
                    player:LoadCharacter()
                    print("🔄 Возрождение после смерти!")
                end
            end
        end)
    else
        if autoRespawnConnection then
            autoRespawnConnection:Disconnect()
            autoRespawnConnection = nil
        end
    end
end)

createButton("🔄 Возродиться (ручное)", 1890, function()
    local char = player.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.Health = 0
        wait(0.5)
    end
    player:LoadCharacter()
    print("✅ Возрождение выполнено!")
end, Color3.fromRGB(200, 150, 50))

-- ============================================
--   47. CHAMS
-- ============================================

createToggle("🎯 Chams (подсветка через стены)", 1930, function(state)
    chamsEnabled = state
    if state then
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local char = otherPlayer.Character
                if char then
                    for _, part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") then
                            local highlight = Instance.new("Highlight")
                            highlight.Parent = part
                            highlight.FillColor = chamsColor
                            highlight.FillTransparency = 0.3
                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlight.OutlineTransparency = 0.2
                            part:SetAttribute("ChamsEnabled", true)
                        end
                    end
                end
            end
        end
        
        chamsConnection = game.Players.PlayerAdded:Connect(function(newPlayer)
            if newPlayer ~= player then
                newPlayer.CharacterAdded:Connect(function(char)
                    wait(0.5)
                    if chamsEnabled then
                        for _, part in pairs(char:GetDescendants()) do
                            if part:IsA("BasePart") then
                                local highlight = Instance.new("Highlight")
                                highlight.Parent = part
                                highlight.FillColor = chamsColor
                                highlight.FillTransparency = 0.3
                                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                                highlight.OutlineTransparency = 0.2
                                part:SetAttribute("ChamsEnabled", true)
                            end
                        end
                    end
                end)
            end
        end)
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local char = otherPlayer.Character
                if char then
                    char.DescendantAdded:Connect(function(part)
                        if chamsEnabled and part:IsA("BasePart") then
                            local highlight = Instance.new("Highlight")
                            highlight.Parent = part
                            highlight.FillColor = chamsColor
                            highlight.FillTransparency = 0.3
                            highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                            highlight.OutlineTransparency = 0.2
                            part:SetAttribute("ChamsEnabled", true)
                        end
                    end)
                end
            end
        end
    else
        if chamsConnection then
            chamsConnection:Disconnect()
            chamsConnection = nil
        end
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            local char = otherPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part:GetAttribute("ChamsEnabled") then
                        local highlight = part:FindFirstChild("Highlight")
                        if highlight then
                            highlight:Destroy()
                        end
                        part:SetAttribute("ChamsEnabled", nil)
                    end
                end
            end
        end
    end
end)

local chamsColorBtn = Instance.new("TextButton")
chamsColorBtn.Size = UDim2.new(0.38, 0, 0, 30)
chamsColorBtn.Position = UDim2.new(0.52, 0, 0, 1930)
chamsColorBtn.Text = "🎨 Цвет Chams"
chamsColorBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
chamsColorBtn.TextScaled = true
chamsColorBtn.Font = Enum.Font.GothamMedium
chamsColorBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 200)
chamsColorBtn.BorderSizePixel = 0
chamsColorBtn.Parent = background

local cornerChamsColor = Instance.new("UICorner")
cornerChamsColor.CornerRadius = UDim.new(0, 6)
cornerChamsColor.Parent = chamsColorBtn

chamsColorBtn.MouseButton1Click:Connect(function()
    local input = game:GetService("GuiService"):GetText("Выберите цвет Chams:\nкрасный/синий/зеленый/желтый/фиолетовый/оранжевый/розовый/белый", "красный")
    
    local colors = {
        красный = Color3.fromRGB(255, 0, 0),
        синий = Color3.fromRGB(0, 0, 255),
        зеленый = Color3.fromRGB(0, 255, 0),
        желтый = Color3.fromRGB(255, 255, 0),
        фиолетовый = Color3.fromRGB(150, 0, 255),
        оранжевый = Color3.fromRGB(255, 150, 0),
        розовый = Color3.fromRGB(255, 100, 200),
        белый = Color3.fromRGB(255, 255, 255)
    }
    
    if colors[input:lower()] then
        chamsColor = colors[input:lower()]
        print("✅ Цвет Chams изменён на " .. input)
        
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local char = otherPlayer.Character
                if char then
                    for _, part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") and part:GetAttribute("ChamsEnabled") then
                            local highlight = part:FindFirstChild("Highlight")
                            if highlight then
                                highlight.FillColor = chamsColor
                            end
                        end
                    end
                end
            end
        end
    else
        print("❌ Неверный цвет!")
    end
end)

-- ============================================
--   48. SELF CHAMS
-- ============================================

createToggle("👤 Chams для себя", 1970, function(state)
    selfChamsEnabled = state
    local char = player.Character
    if char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                if state then
                    local highlight = Instance.new("Highlight")
                    highlight.Parent = part
                    highlight.FillColor = Color3.fromRGB(0, 255, 0)
                    highlight.FillTransparency = 0.2
                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    highlight.OutlineTransparency = 0.1
                    part:SetAttribute("SelfChams", true)
                else
                    local highlight = part:FindFirstChild("Highlight")
                    if highlight then
                        highlight:Destroy()
                    end
                    part:SetAttribute("SelfChams", nil)
                end
            end
        end
    end
end)

-- ============================================
--   КНОПКА ЗАКРЫТИЯ
-- ============================================

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0.08, 0, 0.05, 0)
closeBtn.Position = UDim2.new(0.92, -5, 0, 5)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
closeBtn.BorderSizePixel = 0
closeBtn.Parent = background

local cornerClose = Instance.new("UICorner")
cornerClose.CornerRadius = UDim.new(0, 6)
cornerClose.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
    _G.InkMegaMenu = nil
    print("🔴 Меню закрыто")
end)

-- ============================================
--   ОБРАБОТКА ПЕРЕРОЖДЕНИЯ
-- ============================================

player.CharacterAdded:Connect(function(newChar)
    character = newChar
    wait(0.5)
    if speedValue > 16 then
        local humanoid = newChar:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = speedValue
        end
    end
    if godModeEnabled then
        local humanoid = newChar:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.Health = humanoid.MaxHealth
        end
    end
end)

print("✅ MEGA SCRIPT v6.0 ЗАГРУЖЕН!")
print("📋 Всего функций: 48")
print("🎮 Приятной игры!")