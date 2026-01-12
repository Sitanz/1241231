local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")

-- 1. ULTIMATE SPEED UI
local screenGui = Instance.new("ScreenGui", pgui)
screenGui.Name = "InstantFishV56"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 300, 0, 150)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.Draggable = true
main.Active = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 60)
status.Text = "LOG: STANDBY\n[SPEED: MAXIMUM]"
status.TextColor3 = Color3.new(0, 1, 0)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code

local btnSpeed = Instance.new("TextButton", main)
btnSpeed.Size = UDim2.new(0, 260, 0, 60)
btnSpeed.Position = UDim2.new(0, 20, 0, 75)
btnSpeed.Text = "ACTIVATE INSTANT-LOOP"
btnSpeed.BackgroundColor3 = Color3.fromRGB(0, 50, 0)
btnSpeed.TextColor3 = Color3.new(1, 1, 1)

-- 2. THE INSTANT ENGINE
local speedActive = false
btnSpeed.MouseButton1Click:Connect(function()
    speedActive = not speedActive
    btnSpeed.Text = speedActive and "LOOP: ACTIVE" or "ACTIVATE INSTANT-LOOP"
    btnSpeed.BackgroundColor3 = speedActive and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(0, 50, 0)
end)

task.spawn(function()
    while task.wait() do
        if speedActive then
            -- TAHAP 1 & 2: Bypass Klik Ikan Ungu & UI Minigame
            for _, v in pairs(pgui:GetDescendants()) do
                -- Klik Ikan Ungu otomatis
                if v:IsA("ImageButton") and v.Visible and (v.Name:lower():match("fish") or v.Image:match("fish")) then
                    firesignal(v.MouseButton1Click)
                end
                
                -- TAHAP 3: Paksa Bar Hijau penuh seketika
                if v.Name == "Bar" or v.Name:lower():match("progress") then
                    if v:IsA("Frame") or v:IsA("ImageLabel") then
                        -- Hacker Logic: Mengubah ukuran bar di client agar script game mengira sudah selesai
                        if v.Parent:FindFirstChild("Indicator") or v.Parent:FindFirstChild("Marker") then
                            v.Size = UDim2.new(1, 0, 1, 0) -- Paksa penuh 100%
                        end
                    end
                end
            end
        end
    end
end)