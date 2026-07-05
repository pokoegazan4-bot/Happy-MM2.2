--[[
    🔪 MURDER MYSTERY 2 - ULTIMATE HACK v4.5
    GOD MODE | SPEED | JUMP | FLING | ESP | ROLE HIGHLIGHT | INSTANT PISTOL
--]]

-- Сервисы
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")

-- Локал плеер
local player = Players.LocalPlayer
repeat task.wait() until player.Character
local character = player.Character
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

-- ==================== НАСТРОЙКИ ====================
local FLING_POWER = 200
local GOD_MODE = true
local SPEED = 30
local JUMP_POWER = 100
local ESP_ENABLED = false
local ROLE_ESP_ENABLED = false

-- ==================== ESP ХРАНИЛИЩЕ ====================
local espObjects = {}
local roleESPObjects = {}
local roleCache = {}

-- ==================== UI ====================
local playerGui = player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2UltimateHack"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

-- Главная кнопка (стильная)
local MainButton = Instance.new("TextButton")
MainButton.Size = UDim2.new(0, 60, 0, 60)
MainButton.Position = UDim2.new(0.85, 0, 0.08, 0)
MainButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainButton.Text = "🔪"
MainButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MainButton.Font = Enum.Font.GothamBold
MainButton.TextSize = 24
MainButton.ZIndex = 10
MainButton.Draggable = true
MainButton.Parent = ScreenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 15)
mainCorner.Parent = MainButton

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(255, 60, 60)
mainStroke.Thickness = 2
mainStroke.Parent = MainButton

-- Панель с функциями (стильная)
local Panel = Instance.new("Frame")
Panel.Size = UDim2.new(0, 300, 0, 480)
Panel.Position = UDim2.new(-1, -310, 0, 0)
Panel.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Panel.BackgroundTransparency = 0.05
Panel.BorderSizePixel = 0
Panel.Visible = false
Panel.ZIndex = 10
Panel.ClipsDescendants = true
Panel.Parent = MainButton

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 12)
panelCorner.Parent = Panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(60, 60, 70)
panelStroke.Thickness = 1.5
panelStroke.Parent = Panel

-- Открытие меню с анимацией
local menuOpen = false
local tweenOpen = nil
MainButton.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    
    if tweenOpen then tweenOpen:Cancel() end
    
    if menuOpen then
        Panel.Visible = true
        tweenOpen = TweenService:Create(Panel, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 300, 0, 480)
        })
        tweenOpen:Play()
    else
        tweenOpen = TweenService:Create(Panel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0)
        })
        tweenOpen:Play()
        tweenOpen.Completed:Connect(function()
            if not menuOpen then
                Panel.Visible = false
            end
        end)
    end
end)

-- ==================== НОВЫЙ ДИЗАЙН МЕНЮ С ВКЛАДКАМИ ====================

-- Заголовок
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TitleBar.BorderSizePixel = 0
TitleBar.ZIndex = 11
TitleBar.Parent = Panel

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = TitleBar

local titleGradient = Instance.new("UIGradient")
titleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 50, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 30, 30))
})
titleGradient.Parent = TitleBar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔪 MM2 ULTIMATE v4.5"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 12
Title.Parent = TitleBar

-- Вкладки
local TabButtons = {}
local TabFrames = {}

local tabNames = {"⚔️ Combat", "🔍 Vision", "🎯 Tools", "⚙️ Misc"}
local tabKeys = {"Combat", "Vision", "Tools", "Misc"}

local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, 0, 0, 40)
TabBar.Position = UDim2.new(0, 0, 0, 50)
TabBar.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
TabBar.BorderSizePixel = 0
TabBar.ZIndex = 11
TabBar.Parent = Panel

local tabBarCorner = Instance.new("UICorner")
tabBarCorner.CornerRadius = UDim.new(0, 8)
tabBarCorner.Parent = TabBar

-- Создание вкладок
for i, tabName in ipairs(tabNames) do
    local tabButton = Instance.new("TextButton")
    tabButton.Size = UDim2.new(0.25, -4, 1, -6)
    tabButton.Position = UDim2.new((i-1) * 0.25, 3, 0, 3)
    tabButton.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    tabButton.Text = ""
    tabButton.AutoButtonColor = false
    tabButton.ZIndex = 12
    tabButton.Parent = TabBar

    local tabCorner = Instance.new("UICorner")
    tabCorner.CornerRadius = UDim.new(0, 6)
    tabCorner.Parent = tabButton

    local tabLabel = Instance.new("TextLabel")
    tabLabel.Size = UDim2.new(1, 0, 1, 0)
    tabLabel.BackgroundTransparency = 1
    tabLabel.Text = tabName
    tabLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    tabLabel.Font = Enum.Font.GothamBold
    tabLabel.TextSize = 12
    tabLabel.ZIndex = 13
    tabLabel.Parent = tabButton

    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, -20, 1, -100)
    contentFrame.Position = UDim2.new(0, 10, 0, 95)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Visible = (i == 1)
    contentFrame.ZIndex = 11
    contentFrame.Parent = Panel

    TabButtons[tabKeys[i]] = {button = tabButton, label = tabLabel}
    TabFrames[tabKeys[i]] = contentFrame

    tabButton.MouseButton1Click:Connect(function()
        for key, data in pairs(TabButtons) do
            data.button.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
            data.label.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
        for key, frame in pairs(TabFrames) do
            frame.Visible = false
        end
        tabButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        tabLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TabFrames[tabKeys[i]].Visible = true
    end)
end

-- Первая вкладка активна по умолчанию
if TabButtons["Combat"] then
    TabButtons["Combat"].button.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    TabButtons["Combat"].label.TextColor3 = Color3.fromRGB(255, 255, 255)
end

-- ==================== ФУНКЦИЯ СОЗДАНИЯ КНОПОК ====================
local yOffset = {Combat = 5, Vision = 5, Tools = 5, Misc = 5}

local function createStyledButton(parentTab, text, yPos, callback)
    local frame = TabFrames[parentTab]
    if not frame then return nil end

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 42)
    button.Position = UDim2.new(0, 0, 0, yOffset[parentTab])
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    button.Text = ""
    button.AutoButtonColor = false
    button.ZIndex = 12
    button.Parent = frame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = button

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(50, 50, 55)
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.8
    btnStroke.Parent = button

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.ZIndex = 13
    label.Parent = button

    -- Анимация при наведении
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 55)}):Play()
    end)
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(35, 35, 40)}):Play()
    end)

    button.MouseButton1Click:Connect(callback)

    yOffset[parentTab] = yOffset[parentTab] + 48

    return {button = button, label = label}
end

local function createStyledToggle(parentTab, text, yPos, defaultState, callback)
    local frame = TabFrames[parentTab]
    if not frame then return nil end

    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 42)
    container.Position = UDim2.new(0, 0, 0, yOffset[parentTab])
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    container.ZIndex = 12
    container.Parent = frame

    local contCorner = Instance.new("UICorner")
    contCorner.CornerRadius = UDim.new(0, 8)
    contCorner.Parent = container

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 220)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 13
    label.Parent = container

    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 50, 0, 24)
    toggleButton.Position = UDim2.new(1, -65, 0.5, -12)
    toggleButton.BackgroundColor3 = defaultState and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(60, 60, 65)
    toggleButton.Text = ""
    toggleButton.AutoButtonColor = false
    toggleButton.ZIndex = 13
    toggleButton.Parent = container

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(0, 12)
    toggleCorner.Parent = toggleButton

    local toggleKnob = Instance.new("Frame")
    toggleKnob.Size = UDim2.new(0, 18, 0, 18)
    toggleKnob.Position = defaultState and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
    toggleKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    toggleKnob.ZIndex = 14
    toggleKnob.Parent = toggleButton

    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = toggleKnob

    local state = defaultState

    toggleButton.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(toggleButton, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(60, 60, 65)}):Play()
        TweenService:Create(toggleKnob, TweenInfo.new(0.2), {Position = state and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)}):Play()
        callback(state)
    end)

    yOffset[parentTab] = yOffset[parentTab] + 48

    return {container = container, toggle = toggleButton, knob = toggleKnob, label = label}
end

-- ==================== ЭЛЕМЕНТЫ ВКЛАДОК ====================

-- Вкладка COMBAT
createStyledToggle("Combat", "🛡️ God Mode", 5, true, function(state)
    GOD_MODE = state
    if GOD_MODE and humanoid then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end)

createStyledButton("Combat", "⚡ Speed: 30", 5, function()
    local speedValues = {16, 30, 50, 70, 100}
    local currentIndex = table.find(speedValues, SPEED) or 2
    local newIndex = currentIndex % #speedValues + 1
    SPEED = speedValues[newIndex]
    if humanoid then humanoid.WalkSpeed = SPEED end
    
    -- Обновляем текст кнопки
    for _, child in ipairs(TabFrames["Combat"]:GetChildren()) do
        if child:IsA("TextButton") and child:FindFirstChild("TextLabel") then
            local lbl = child:FindFirstChild("TextLabel")
            if lbl and lbl.Text:find("Speed:") then
                lbl.Text = "⚡ Speed: " .. SPEED
            end
        end
    end
end)

createStyledButton("Combat", "🦘 Jump: 100", 5, function()
    local jumpValues = {50, 100, 200, 300}
    local currentIndex = table.find(jumpValues, JUMP_POWER) or 2
    local newIndex = currentIndex % #jumpValues + 1
    JUMP_POWER = jumpValues[newIndex]
    if humanoid then humanoid.JumpPower = JUMP_POWER end
    
    for _, child in ipairs(TabFrames["Combat"]:GetChildren()) do
        if child:IsA("TextButton") and child:FindFirstChild("TextLabel") then
            local lbl = child:FindFirstChild("TextLabel")
            if lbl and lbl.Text:find("Jump:") then
                lbl.Text = "🦘 Jump: " .. JUMP_POWER
            end
        end
    end
end)

createStyledButton("Combat", "🚀 Swipe Fling", 5, function()
    -- Активируется свайпом, просто индикатор
end)

createStyledToggle("Combat", "👻 Noclip", 5, false, function(state)
    noclipEnabled = state
end)

-- Вкладка VISION
createStyledToggle("Vision", "👁️ ESP Wallhack", 5, false, function(state)
    ESP_ENABLED = state
    if ESP_ENABLED then
        setupESP()
    else
        clearESP()
    end
end)

createStyledToggle("Vision", "🎭 Role ESP", 5, false, function(state)
    ROLE_ESP_ENABLED = state
    if ROLE_ESP_ENABLED then
        setupRoleESP()
    else
        clearRoleESP()
    end
end)

-- Вкладка TOOLS
createStyledButton("Tools", "🔫 Instant Pistol", 5, function()
    grabSheriffPistol()
end)

createStyledButton("Tools", "🔪 Get Knife", 5, function()
    local knife = nil
    for _, v in ipairs(workspace:GetDescendants()) do
        if v.Name:lower():find("knife") and v:IsA("Tool") then
            knife = v
            break
        end
    end
    if knife and character then
        knife.Parent = character
    end
end)

createStyledButton("Tools", "💀 Respawn", 5, function()
    if character and humanoid then
        humanoid.Health = 0
    end
end)

-- Вкладка MISC
createStyledButton("Misc", "📋 Copy Discord", 5, function()
    setclipboard("discord.gg/mm2hack")
end)

createStyledButton("Misc", "❌ Close Menu", 5, function()
    menuOpen = false
    if tweenOpen then tweenOpen:Cancel() end
    tweenOpen = TweenService:Create(Panel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    tweenOpen:Play()
    tweenOpen.Completed:Connect(function()
        Panel.Visible = false
    end)
end)

-- ==================== ФУНКЦИИ ESP И ПРОЧЕЕ (БЕЗ ИЗМЕНЕНИЙ) ====================

function detectPlayerRole(targetPlayer)
    local gameData = ReplicatedStorage:FindFirstChild("GameData")
    local roundInfo = ReplicatedStorage:FindFirstChild("RoundInfo")
    local roles = ReplicatedStorage:FindFirstChild("Roles")
    local playerData = ReplicatedStorage:FindFirstChild("PlayerData")
    
    for _, container in ipairs(ReplicatedStorage:GetChildren()) do
        if container:IsA("Folder") or container:IsA("Model") or container:IsA("Configuration") then
            local murdererValue = container:FindFirstChild("Murderer")
            local sheriffValue = container:FindFirstChild("Sheriff")
            local murdererFolder = container:FindFirstChild("Murderers")
            
            if murdererValue and murdererValue.Value == targetPlayer then
                return "Murderer"
            end
            if sheriffValue and sheriffValue.Value == targetPlayer then
                return "Sheriff"
            end
            if murdererFolder then
                for _, mv in ipairs(murdererFolder:GetChildren()) do
                    if mv:IsA("ObjectValue") and mv.Value == targetPlayer then
                        return "Murderer"
                    end
                end
            end
        end
        
        if container:IsA("RemoteEvent") or container:IsA("BindableEvent") then
            local parent = container.Parent
            local dataFolder = parent:FindFirstChild("Data") or parent:FindFirstChild("GameInfo")
            if dataFolder then
                local murderer = dataFolder:FindFirstChild("Murderer")
                local sheriff = dataFolder:FindFirstChild("Sheriff")
                if murderer and murderer.Value == targetPlayer then
                    return "Murderer"
                end
                if sheriff and sheriff.Value == targetPlayer then
                    return "Sheriff"
                end
            end
        end
    end
    
    if targetPlayer.Team then
        local teamName = targetPlayer.Team.Name:lower()
        if teamName:find("murder") or teamName:find("killer") then
            return "Murderer"
        elseif teamName:find("sheriff") or teamName:find("hero") then
            return "Sheriff"
        elseif teamName:find("innocent") or teamName:find("civilian") then
            return "Innocent"
        end
    end
    
    if targetPlayer.Character then
        for _, child in ipairs(targetPlayer.Character:GetChildren()) do
            if child:IsA("Tool") then
                local toolName = child.Name:lower()
                if toolName:find("knife") or toolName:find("murder") or toolName:find("weapon") then
                    return "Murderer"
                elseif toolName:find("gun") or toolName:find("sheriff") or toolName:find("revolver") or toolName:find("pistol") then
                    return "Sheriff"
                end
            end
        end
    end
    
    if targetPlayer.Backpack then
        for _, tool in ipairs(targetPlayer.Backpack:GetChildren()) do
            local toolName = tool.Name:lower()
            if toolName:find("knife") then
                return "Murderer"
            elseif toolName:find("gun") or toolName:find("sheriff") or toolName:find("pistol") then
                return "Sheriff"
            end
        end
    end
    
    return "Innocent"
end

function grabSheriffPistol()
    local pistol = nil
    
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Tool") then
            local name = obj.Name:lower()
            if name:find("gun") or name:find("sheriff") or name:find("revolver") or name:find("pistol") or name:find("magnum") then
                pistol = obj
                break
            end
        end
    end
    
    if not pistol then
        for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
            if obj:IsA("Tool") then
                local name = obj.Name:lower()
                if name:find("gun") or name:find("sheriff") or name:find("revolver") or name:find("pistol") or name:find("magnum") then
                    pistol = obj:Clone()
                    break
                end
            end
        end
    end
    
    if not pistol then
        for _, service in ipairs({Lighting, game:GetService("ServerStorage")}) do
            for _, obj in ipairs(service:GetDescendants()) do
                if obj:IsA("Tool") then
                    local name = obj.Name:lower()
                    if name:find("gun") or name:find("sheriff") or name:find("revolver") or name:find("pistol") or name:find("magnum") then
                        pistol = obj:Clone()
                        break
                    end
                end
            end
            if pistol then break end
        end
    end
    
    if not pistol then
        for _, targetPlayer in ipairs(Players:GetPlayers()) do
            if detectPlayerRole(targetPlayer) == "Sheriff" then
                if targetPlayer.Character then
                    for _, child in ipairs(targetPlayer.Character:GetChildren()) do
                        if child:IsA("Tool") then
                            pistol = child
                            break
                        end
                    end
                end
                if not pistol and targetPlayer.Backpack then
                    for _, child in ipairs(targetPlayer.Backpack:GetChildren()) do
                        if child:IsA("Tool") then
                            pistol = child
                            break
                        end
                    end
                end
                if pistol then break end
            end
        end
    end
    
    if pistol and character then
        pcall(function()
            pistol.Parent = character
        end)
        
        if pistol.Parent ~= character then
            local clone = pistol:Clone()
            clone.Parent = character
        end
        
        print("✅ Пистолет получен!")
    else
        print("❌ Пистолет не найден. Возможно, раунд не начался.")
    end
end

function setupESP()
    clearESP()
    
    for _, targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer ~= player then
            createESPForPlayer(targetPlayer)
        end
    end
    
    Players.PlayerAdded:Connect(function(newPlayer)
        if ESP_ENABLED and newPlayer ~= player then
            task.wait(1)
            createESPForPlayer(newPlayer)
        end
    end)
    
    Players.PlayerRemoving:Connect(function(leavingPlayer)
        if espObjects[leavingPlayer] then
            clearESPForPlayer(leavingPlayer)
        end
    end)
end

function createESPForPlayer(targetPlayer)
    if espObjects[targetPlayer] then return end
    
    local function onCharacterAdded(char)
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        local head = char:WaitForChild("Head", 5)
        if not hrp or not head then return end
        
        local highlight = Instance.new("Highlight")
        highlight.Name = "ESP_Highlight"
        highlight.FillColor = Color3.fromRGB(255, 255, 0)
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = Color3.fromRGB(255, 255, 0)
        highlight.OutlineTransparency = 0
        highlight.Adornee = char
        highlight.Parent = char
        
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "ESP_Billboard"
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = head
        
        local textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.BackgroundTransparency = 1
        textLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
        textLabel.Text = targetPlayer.Name
        textLabel.Font = Enum.Font.GothamBold
        textLabel.TextScaled = true
        textLabel.TextStrokeTransparency = 0.5
        textLabel.Parent = billboard
        
        local beam = Instance.new("Beam")
        beam.Name = "ESP_Beam"
        beam.Attachment0 = Instance.new("Attachment", hrp)
        beam.Attachment1 = Instance.new("Attachment", humanoidRootPart)
        beam.Color = ColorSequence.new(Color3.fromRGB(255, 255, 0))
        beam.Width0 = 0.2
        beam.Width1 = 0.2
        beam.Transparency = NumberSequence.new(0.5)
        beam.Parent = hrp
        
        espObjects[targetPlayer] = {
            highlight = highlight,
            billboard = billboard,
            beam = beam
        }
    end
    
    if targetPlayer.Character then
        onCharacterAdded(targetPlayer.Character)
    end
    
    targetPlayer.CharacterAdded:Connect(onCharacterAdded)
end

function clearESPForPlayer(targetPlayer)
    local data = espObjects[targetPlayer]
    if not data then return end
    
    if data.highlight then data.highlight:Destroy() end
    if data.billboard then data.billboard:Destroy() end
    if data.beam then data.beam:Destroy() end
    
    espObjects[targetPlayer] = nil
end

function clearESP()
    for targetPlayer, _ in pairs(espObjects) do
        clearESPForPlayer(targetPlayer)
    end
    espObjects = {}
end

function setupRoleESP()
    clearRoleESP()
    updateAllRoleESP()
end

function updateAllRoleESP()
    for _, targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer ~= player then
            createRoleESPForPlayer(targetPlayer)
        end
    end
    
    Players.PlayerAdded:Connect(function(newPlayer)
        if ROLE_ESP_ENABLED and newPlayer ~= player then
            task.wait(1)
            createRoleESPForPlayer(newPlayer)
        end
    end)
    
    Players.PlayerRemoving:Connect(function(leavingPlayer)
        if roleESPObjects[leavingPlayer] then
            clearRoleESPForPlayer(leavingPlayer)
        end
    end)
end

function createRoleESPForPlayer(targetPlayer)
    clearRoleESPForPlayer(targetPlayer)
    
    local function applyHighlight(char)
        if not ROLE_ESP_ENABLED then return end
        
        local role = detectPlayerRole(targetPlayer)
        roleCache[targetPlayer] = role
        
        local highlight = Instance.new("Highlight")
        highlight.Name = "RoleESP"
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Adornee = char
        highlight.Parent = char
        
        if role == "Murderer" then
            highlight.FillColor = Color3.fromRGB(255, 0, 0)
            highlight.OutlineColor = Color3.fromRGB(255, 50, 50)
        elseif role == "Sheriff" then
            highlight.FillColor = Color3.fromRGB(0, 100, 255)
            highlight.OutlineColor = Color3.fromRGB(50, 150, 255)
        else
            highlight.FillColor = Color3.fromRGB(0, 255, 0)
            highlight.OutlineColor = Color3.fromRGB(50, 255, 50)
        end
        
        roleESPObjects[targetPlayer] = highlight
        
        local head = char:FindFirstChild("Head")
        if head then
            local existingBillboard = head:FindFirstChild("RoleESP_Billboard")
            if existingBillboard then existingBillboard:Destroy() end
            
            local billboard = Instance.new("BillboardGui")
            billboard.Name = "RoleESP_Billboard"
            billboard.Size = UDim2.new(0, 200, 0, 30)
            billboard.StudsOffset = Vector3.new(0, 3, 0)
            billboard.AlwaysOnTop = true
            billboard.Parent = head
            
            local textLabel = Instance.new("TextLabel")
            textLabel.Size = UDim2.new(1, 0, 1, 0)
            textLabel.BackgroundTransparency = 1
            textLabel.Font = Enum.Font.GothamBold
            textLabel.TextScaled = true
            textLabel.TextStrokeTransparency = 0.5
            
            if role == "Murderer" then
                textLabel.Text = "🔴 Murderer"
                textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            elseif role == "Sheriff" then
                textLabel.Text = "🔵 Sheriff"
                textLabel.TextColor3 = Color3.fromRGB(0, 100, 255)
            else
                textLabel.Text = "🟢 Innocent"
                textLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
            end
            
            textLabel.Parent = billboard
        end
    end
    
    if targetPlayer.Character then
        applyHighlight(targetPlayer.Character)
    end
    
    targetPlayer.CharacterAdded:Connect(function(char)
        if ROLE_ESP_ENABLED then
            task.wait(0.5)
            applyHighlight(char)
        end
    end)
end

function clearRoleESPForPlayer(targetPlayer)
    local highlight = roleESPObjects[targetPlayer]
    if highlight then
        highlight:Destroy()
        roleESPObjects[targetPlayer] = nil
    end
    roleCache[targetPlayer] = nil
    
    if targetPlayer.Character then
        local head = targetPlayer.Character:FindFirstChild("Head")
        if head then
            local billboard = head:FindFirstChild("RoleESP_Billboard")
            if billboard then
                billboard:Destroy()
            end
        end
    end
end

function clearRoleESP()
    for targetPlayer, highlight in pairs(roleESPObjects) do
        if highlight then
            highlight:Destroy()
        end
    end
    roleESPObjects = {}
    roleCache = {}
end

spawn(function()
    while true do
        task.wait(2)
        if ROLE_ESP_ENABLED then
            for targetPlayer, highlight in pairs(roleESPObjects) do
                if targetPlayer and targetPlayer.Character and highlight then
                    local newRole = detectPlayerRole(targetPlayer)
                    if newRole ~= roleCache[targetPlayer] then
                        clearRoleESPForPlayer(targetPlayer)
                        createRoleESPForPlayer(targetPlayer)
                    end
                end
            end
        end
    end
end)

-- NOCLIP
local noclipEnabled = false
RunService.Stepped:Connect(function()
    if noclipEnabled and character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end)

-- SWIPE FLING
local touchStart = nil
local touchActive = false

local function isOnGUI(position)
    local objects = playerGui:GetGuiObjectsAtPosition(position.X, position.Y)
    return #objects > 0
end

UserInputService.TouchStarted:Connect(function(input, processed)
    if processed or isOnGUI
