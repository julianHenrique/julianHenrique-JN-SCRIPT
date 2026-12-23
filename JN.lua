
-- =====================================
--             JN SCRIPT
--          Julian Henrique
-- =====================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "JN_SCRIPT"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(540, 360)
main.Position = UDim2.new(0.5, -270, 0.5, -180)
main.BackgroundColor3 = Color3.fromRGB(15, 13, 21)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0, 12)

local outline = Instance.new("UIStroke", main)
outline.Color = Color3.fromRGB(145, 75, 220)
outline.Thickness = 2

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 48)
top.BackgroundColor3 = Color3.fromRGB(37, 23, 55)
top.BorderSizePixel = 0
top.Parent = main

local topCorner = Instance.new("UICorner", top)
topCorner.CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "JN SCRIPT"
title.TextColor3 = Color3.fromRGB(210, 170, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -45, 0, 9)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.BackgroundColor3 = Color3.fromRGB(120, 45, 65)
close.Font = Enum.Font.GothamBold
close.Parent = top
Instance.new("UICorner", close)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(10, 58)
sidebar.Size = UDim2.new(0, 145, 1, -68)
sidebar.BackgroundColor3 = Color3.fromRGB(25, 21, 33)
sidebar.Parent = main
Instance.new("UICorner", sidebar)

local sideLayout = Instance.new("UIListLayout", sidebar)
sideLayout.Padding = UDim.new(0, 7)
sideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local content = Instance.new("Frame")
content.Position = UDim2.fromOffset(165, 58)
content.Size = UDim2.new(1, -175, 1, -68)
content.BackgroundColor3 = Color3.fromRGB(22, 19, 29)
content.Parent = main
Instance.new("UICorner", content)

local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if not child:IsA("UICorner") then
            child:Destroy()
        end
    end
end

local function addOption(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.fromOffset(10, 10 + (#content:GetChildren() - 1) * 48)
    button.BackgroundColor3 = Color3.fromRGB(65, 38, 94)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = content
    Instance.new("UICorner", button)
    button.MouseButton1Click:Connect(callback or function() end)
end

local function showTab(tab)
    clearContent()

    local heading = Instance.new("TextLabel")
    heading.Size = UDim2.new(1, -20, 0, 35)
    heading.Position = UDim2.fromOffset(10, 5)
    heading.BackgroundTransparency = 1
    heading.Text = tab
    heading.TextColor3 = Color3.fromRGB(195, 140, 255)
    heading.TextSize = 19
    heading.Font = Enum.Font.GothamBold
    heading.Parent = content

    local options = {
        INICIO = {"Bem-vindo ao JN SCRIPT", "Desenvolvido por Julian Henrique"},
        FARM = {"Configurações de farm", "Farm automático: indisponível"},
        JOGADOR = {"Informações do jogador", "Velocidade: padrão", "Pulo: padrão"},
        EVENTOS = {"Eventos do jogo", "Consultar eventos"},
        TELEPORTE = {"Teleporte", "Selecione um destino"},
        CONFIGURAÇÕES = {"Tema: Preto e Roxo", "Fechar interface"}
    }

    for _, option in ipairs(options[tab] or {}) do
        addOption(option)
    end
end

local tabs = {
    "INICIO",
    "FARM",
    "JOGADOR",
    "EVENTOS",
    "TELEPORTE",
    "CONFIGURAÇÕES"
}

for _, tab in ipairs(tabs) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 42)
    button.BackgroundColor3 = Color3.fromRGB(75, 42, 105)
    button.Text = tab
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = sidebar
    Instance.new("UICorner", button)

    button.MouseButton1Click:Connect(function()
        showTab(tab)
    end)
end

showTab("INICIO")

print("JN SCRIPT carregado!")
