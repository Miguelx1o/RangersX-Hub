-- ╔══════════════════════════════════════════════╗
-- ║       RE:RANGERS X - CUSTOM SCRIPT HUB      ║
-- ║         Auto Farm / Auto Play / More         ║
-- ╚══════════════════════════════════════════════╝

-- === SERVICIOS ===
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- === VARIABLES DE ESTADO ===
local Settings = {
    AutoPlay = false,
    AutoUpgrade = false,
    AutoReplay = false,
    AutoVote = false,
    AutoSummon = false,
    AntiAFK = true,
    SpeedMultiplier = 1
}

local guiOpen = true

-- === CREAR GUI PRINCIPAL ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RangersXHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- Fondo principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Esquinas redondeadas
local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = MainFrame

-- Sombra
local Shadow = Instance.new("UIStroke")
Shadow.Color = Color3.fromRGB(100, 50, 200)
Shadow.Thickness = 2
Shadow.Transparency = 0.3
Shadow.Parent = MainFrame

-- === BARRA DE TÍTULO ===
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Color3.fromRGB(75, 0, 180)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

-- Fix para que solo las esquinas superiores sean redondeadas
local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 15)
TitleFix.Position = UDim2.new(0, 0, 1, -15)
TitleFix.BackgroundColor3 = Color3.fromRGB(75, 0, 180)
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0.8, 0, 1, 0)
TitleLabel.Position = UDim2.new(0.05, 0, 0, 0)
TitleLabel.Text = "⚔️ Rangers X Hub"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 18
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- Botón minimizar
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -38, 0.5, -15)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.BackgroundColor3 = Color3.fromRGB(120, 50, 220)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.BorderSizePixel = 0
MinBtn.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 8)
MinCorner.Parent = MinBtn

-- === CONTENEDOR DE BOTONES ===
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -20, 1, -55)
ContentFrame.Position = UDim2.new(0, 10, 0, 50)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 4
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 50, 200)
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 500)
ContentFrame.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Padding = UDim.new(0, 8)
ListLayout.Parent = ContentFrame

-- === FUNCIÓN PARA CREAR TOGGLES ===
local function CreateToggle(name, icon, description, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Size = UDim2.new(1, -10, 0, 45)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 48)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.Parent = ContentFrame

    local TogCorner = Instance.new("UICorner")
    TogCorner.CornerRadius = UDim.new(0, 8)
    TogCorner.Parent = ToggleFrame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Position = UDim2.new(0.03, 0, 0, 0)
    Label.Text = icon .. " " .. name
    Label.TextColor3 = Color3.fromRGB(220, 220, 255)
    Label.BackgroundTransparency = 1
    Label.Font = Enum.Font.GothamSemibold
    Label.TextSize = 14
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = ToggleFrame

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0, 55, 0, 28)
    ToggleBtn.Position = UDim2.new(1, -65, 0.5, -14)
    ToggleBtn.Text = "OFF"
    ToggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    ToggleBtn.Font = Enum.Font.GothamBold
    ToggleBtn.TextSize = 12
    ToggleBtn.BorderSizePixel = 0
    ToggleBtn.Parent = ToggleFrame

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = ToggleBtn

    local enabled = false

    ToggleBtn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            ToggleBtn.Text = "ON"
            ToggleBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 100, 40)
        else
            ToggleBtn.Text = "OFF"
            ToggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        end
        callback(enabled)
    end)

    return ToggleBtn
end

-- === FUNCIÓN PARA CREAR SECCIONES ===
local function CreateSection(title)
    local Section = Instance.new("TextLabel")
    Section.Size = UDim2.new(1, -10, 0, 25)
    Section.Text = "━━ " .. title .. " ━━"
    Section.TextColor3 = Color3.fromRGB(150, 100, 255)
    Section.BackgroundTransparency = 1
    Section.Font = Enum.Font.GothamBold
    Section.TextSize = 13
    Section.Parent = ContentFrame
end

-- ═══════════════════════════════════════
--          FUNCIONES DEL SCRIPT
-- ═══════════════════════════════════════

-- === AUTO PLAY ===
local function AutoPlayLoop()
    while Settings.AutoPlay do
        task.wait(1)
        pcall(function()
            -- Buscar botón de Play/Start en la GUI del juego
            local gameGui = PlayerGui:FindFirstChild("ScreenGui") or PlayerGui:FindFirstChild("MainGui")
            if gameGui then
                for _, btn in pairs(gameGui:GetDescendants()) do
                    if btn:IsA("TextButton") or btn:IsA("ImageButton") then
                        local btnText = btn:IsA("TextButton") and btn.Text:lower() or ""
                        if btnText:find("play") or btnText:find("start") or btnText:find("begin") or btnText:find("auto") then
                            pcall(function() btn:FindFirstAncestorWhichIsA("Frame").Visible = true end)
                            pcall(function() 
                                firesignal(btn, "MouseButton1Click")
                            end)
                        end
                    end
                end
            end

            -- Intentar via RemoteEvents
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    local remoteName = remote.Name:lower()
                    if remoteName:find("autoplay") or remoteName:find("auto_play") or remoteName:find("startwave") or remoteName:find("start_wave") or remoteName:find("play") then
                        pcall(function()
                            remote:FireServer()
                        end)
                    end
                end
            end
        end)
    end
end

-- === AUTO UPGRADE ===
local function AutoUpgradeLoop()
    while Settings.AutoUpgrade do
        task.wait(0.5)
        pcall(function()
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
                    local remoteName = remote.Name:lower()
                    if remoteName:find("upgrade") or remoteName:find("levelup") or remoteName:find("level_up") or remoteName:find("enhance") then
                        pcall(function()
                            if remote:IsA("RemoteEvent") then
                                remote:FireServer("All")
                                remote:FireServer()
                            elseif remote:IsA("RemoteFunction") then
                                remote:InvokeServer("All")
                                remote:InvokeServer()
                            end
                        end)
                    end
                end
            end

            -- Buscar botones de upgrade en la GUI
            for _, gui in pairs(PlayerGui:GetDescendants()) do
                if (gui:IsA("TextButton") or gui:IsA("ImageButton")) and gui.Visible then
                    local txt = gui:IsA("TextButton") and gui.Text:lower() or ""
                    if txt:find("upgrade") or txt:find("level") or txt:find("mejorar") then
                        pcall(function() firesignal(gui, "MouseButton1Click") end)
                    end
                end
            end
        end)
    end
end

-- === AUTO REPLAY ===
local function AutoReplayLoop()
    while Settings.AutoReplay do
        task.wait(2)
        pcall(function()
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    local remoteName = remote.Name:lower()
                    if remoteName:find("replay") or remoteName:find("retry") or remoteName:find("restart") or remoteName:find("again") then
                        pcall(function() remote:FireServer() end)
                    end
                end
            end

            -- Buscar botones de replay
            for _, gui in pairs(PlayerGui:GetDescendants()) do
                if (gui:IsA("TextButton") or gui:IsA("ImageButton")) and gui.Visible then
                    local txt = gui:IsA("TextButton") and gui.Text:lower() or ""
                    if txt:find("replay") or txt:find("retry") or txt:find("again") or txt:find("restart") or txt:find("rejoin") then
                        pcall(function() firesignal(gui, "MouseButton1Click") end)
                    end
                end
            end
        end)
    end
end

-- === AUTO VOTE ===
local function AutoVoteLoop()
    while Settings.AutoVote do
        task.wait(1)
        pcall(function()
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    local remoteName = remote.Name:lower()
                    if remoteName:find("vote") then
                        pcall(function() remote:FireServer(1) end)
                        pcall(function() remote:FireServer("Vote", 1) end)
                    end
                end
            end

            for _, gui in pairs(PlayerGui:GetDescendants()) do
                if (gui:IsA("TextButton") or gui:IsA("ImageButton")) and gui.Visible then
                    local txt = gui:IsA("TextButton") and gui.Text:lower() or ""
                    if txt:find("vote") or txt:find("votar") then
                        pcall(function() firesignal(gui, "MouseButton1Click") end)
                    end
                end
            end
        end)
    end
end

-- === AUTO SUMMON ===
local function AutoSummonLoop()
    while Settings.AutoSummon do
        task.wait(1)
        pcall(function()
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
                    local remoteName = remote.Name:lower()
                    if remoteName:find("summon") or remoteName:find("spawn") or remoteName:find("deploy") or remoteName:find("place") then
                        pcall(function()
                            if remote:IsA("RemoteEvent") then
                                remote:FireServer()
                            else
                                remote:InvokeServer()
                            end
                        end)
                    end
                end
            end
        end)
    end
end

-- === ANTI-AFK ===
local function AntiAFKLoop()
    local VirtualUser = game:GetService("VirtualUser")
    while Settings.AntiAFK do
        task.wait(60)
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end
end

-- ═══════════════════════════════════════
--          CREAR BOTONES DEL GUI
-- ═══════════════════════════════════════

CreateSection("🎮 GAMEPLAY")

CreateToggle("Auto Play", "▶️", "Activa el juego automático", function(state)
    Settings.AutoPlay = state
    if state then
        task.spawn(AutoPlayLoop)
    end
end)

CreateToggle("Auto Upgrade", "⬆️", "Mejora unidades automáticamente", function(state)
    Settings.AutoUpgrade = state
    if state then
        task.spawn(AutoUpgradeLoop)
    end
end)

CreateToggle("Auto Replay", "🔄", "Repite partidas automáticamente", function(state)
    Settings.AutoReplay = state
    if state then
        task.spawn(AutoReplayLoop)
    end
end)

CreateSection("⚙️ AUTOMATIZACIÓN")

CreateToggle("Auto Vote", "🗳️", "Vota automáticamente", function(state)
    Settings.AutoVote = state
    if state then
        task.spawn(AutoVoteLoop)
    end
end)

CreateToggle("Auto Summon", "🎲", "Invoca rangers automáticamente", function(state)
    Settings.AutoSummon = state
    if state then
        task.spawn(AutoSummonLoop)
    end
end)

CreateSection("🛡️ UTILIDADES")

CreateToggle("Anti-AFK", "💤", "Evita ser expulsado por inactividad", function(state)
    Settings.AntiAFK = state
    if state then
        task.spawn(AntiAFKLoop)
    end
end)

-- === CRÉDITOS ===
local Credits = Instance.new("TextLabel")
Credits.Size = UDim2.new(1, -10, 0, 30)
Credits.Text = "🔧 Custom Hub | Re:Rangers X"
Credits.TextColor3 = Color3.fromRGB(100, 100, 140)
Credits.BackgroundTransparency = 1
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 11
Credits.Parent = ContentFrame

-- === BOTÓN MINIMIZAR ===
MinBtn.MouseButton1Click:Connect(function()
    guiOpen = not guiOpen
    ContentFrame.Visible = guiOpen
    if guiOpen then
        MainFrame.Size = UDim2.new(0, 320, 0, 420)
        MinBtn.Text = "—"
    else
        MainFrame.Size = UDim2.new(0, 320, 0, 50)
        MinBtn.Text = "+"
    end
end)

-- === TOGGLE CON TECLA (F para abrir/cerrar) ===
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

-- === INICIAR ANTI-AFK POR DEFECTO ===
task.spawn(AntiAFKLoop)

-- === NOTIFICACIÓN ===
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "⚔️ Rangers X Hub",
    Text = "Script cargado ✅ | Presiona F para mostrar/ocultar",
    Duration = 5
})

print("═══════════════════════════════════")
print("⚔️ Rangers X Hub - Cargado ✅")
print("🎮 Juego: Re:Rangers X")
print("📌 Presiona F para mostrar/ocultar")
print("═══════════════════════════════════")
