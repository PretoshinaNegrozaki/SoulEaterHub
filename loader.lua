-- 🩸 Soul Eater Hub | Loader
-- Executor: Arceus X

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local function SafeGet(url)
    local success, result = pcall(function()
        return game:HttpGetAsync(url)
    end)
    if success then
        return result
    else
        return nil
    end
end

-- ⚠️ TROQUE "SEUUSUARIO" PELO SEU NOME DO GITHUB
local script = SafeGet(
    "https://raw.githubusercontent.com/SEUUSUARIO/SoulEaterHub/main/main.lua"
)

if script then
    loadstring(script)()
else
    warn("❌ Soul Eater Hub | Falha ao carregar o script")
end
