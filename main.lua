-- 🩸 Soul Eater Hub | Main Core
-- Premium Script | No Key | Arceus X

repeat task.wait() until game:IsLoaded()

-- ======================
-- SERVICES
-- ======================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

-- ======================
-- SETTINGS (CONTROLADOS PELA UI)
-- ======================
getgenv().Settings = {
    AutoFarm = false,
    AutoQuest = false,
    AutoBoss = false,
    ESP_NPC = false,
    ESP_BOSS = false,
}

-- ======================
-- CHARACTER FUNCTIONS
-- ======================
local function GetChar()
    return LP.Character or LP.CharacterAdded:Wait()
end

local function IsPortador()
    local char = GetChar()
    return char:FindFirstChild("Humanoid") ~= nil
end

-- ======================
-- UI (RAYFIELD)
-- ======================
local Rayfield = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/shlexware/Rayfield/main/source"
))()

local Window = Rayfield:CreateWindow({
    Name = "🩸 Soul Eater Hub",
    LoadingTitle = "Soul Eater Hub",
    LoadingSubtitle = "Premium Edition",
    ConfigurationSaving = {
        Enabled = false
    },
    KeySystem = false
})

-- ======================
-- FARM TAB
-- ======================
local FarmTab = Window:CreateTab("🌾 Farm", 4483362458)

FarmTab:CreateToggle({
    Name = "Auto Farm",
    CurrentValue = false,
    Callback = function(v)
        Settings.AutoFarm = v
    end
})

FarmTab:CreateToggle({
    Name = "Auto Quest",
    CurrentValue = false,
    Callback = function(v)
        Settings.AutoQuest = v
    end
})

-- ======================
-- BOSS TAB
-- ======================
local BossTab = Window:CreateTab("👑 Boss", 4483362458)

BossTab:CreateToggle({
    Name = "Auto Boss (Bruxa)",
    CurrentValue = false,
    Callback = function(v)
        Settings.AutoBoss = v
    end
})

-- ======================
-- ESP TAB
-- ======================
local EspTab = Window:CreateTab("👁️ ESP", 4483362458)

EspTab:CreateToggle({
    Name = "ESP NPCs",
    CurrentValue = false,
    Callback = function(v)
        Settings.ESP_NPC = v
    end
})

EspTab:CreateToggle({
    Name = "ESP Boss",
    CurrentValue = false,
    Callback = function(v)
        Settings.ESP_BOSS = v
    end
})

-- ======================
-- STATUS TAB
-- ======================
local StatusTab = Window:CreateTab("📊 Status", 4483362458)

local ModeLabel = StatusTab:CreateLabel("Modo: Detectando...")

-- ======================
-- STATUS UPDATE
-- ======================
task.spawn(function()
    while task.wait(1) do
        if IsPortador() then
            ModeLabel:Set("Modo: Portador")
        else
            ModeLabel:Set("Modo: Arma")
        end
    end
end)

-- ======================
-- AUTO FARM (BASE SEGURA)
-- ======================
task.spawn(function()
    while task.wait(0.4) do
        if Settings.AutoFarm and IsPortador() then
            -- Base pronta
            -- Aqui entra movimentação + ataque
        end
    end
end)

-- ======================
-- AUTO BOSS (BASE)
-- ======================
task.spawn(function()
    while task.wait(1) do
        if Settings.AutoBoss and IsPortador() then
            -- Detector da Bruxa
            -- Teleporte seguro
        end
    end
end)

-- ======================
-- ESP BASE (ESTRUTURA)
-- ======================
-- Pronto para Highlight / BillboardGui

warn("🩸 Soul Eater Hub carregado com sucesso")
