-- ==============================================
-- 🟢 JABAR HUB 🟢
-- Auto Marshmallow | Pencet E Otomatis
-- Tampilan sesuai contoh + Delete / Return
-- ==============================================
if not game:IsLoaded() then game.Loaded:Wait() end

-- Services
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Mouse = Players.LocalPlayer:GetMouse()

-- Hapus menu lama jika ada
if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- GUI Utama
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 360, 0, 380)
Main.Position = UDim2.new(0.5, -180, 0.5, -190)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true
Main.Parent = JabarHub
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

-- Judul
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "Jabar Hub Auto Marshmallow"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 18
Title.Font = Enum.Font.SourceSansBold

-- Sisa MS
local SisaMS = Instance.new("TextLabel", Main)
SisaMS.Size = UDim2.new(1, 0, 0, 30)
SisaMS.Position = UDim2.new(0, 0, 0, 45)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "Sisa MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 0)
SisaMS.TextSize = 16
SisaMS.Font = Enum.Font.SourceSansBold

-- MS Sudah Jadi
local JadiLabel = Instance.new("TextLabel", Main)
JadiLabel.Size = UDim2.new(1, -20, 0, 25)
JadiLabel.Position = UDim2.new(0, 10, 0, 80)
JadiLabel.BackgroundTransparency = 1
JadiLabel.Text = "MS Sudah Jadi:"
JadiLabel.TextColor3 = Color3.new(1, 1, 1)
JadiLabel.TextSize = 15
JadiLabel.Font = Enum.Font.SourceSans

-- Ukuran
local Small = Instance.new("TextLabel", Main)
Small.Size = UDim2.new(1, -20, 0, 22)
Small.Position = UDim2.new(0, 10, 0, 105)
Small.BackgroundTransparency = 1
Small.Text = "Small: 0"
Small.TextColor3 = Color3.fromRGB(200, 200, 200)
Small.TextSize = 15
Small.Font = Enum.Font.SourceSans

local Medium = Instance.new("TextLabel", Main)
Medium.Size = UDim2.new(1, -20, 0, 22)
Medium.Position = UDim2.new(0, 10, 0, 127)
Medium.BackgroundTransparency = 1
Medium.Text = "Medium: 0"
Medium.TextColor3 = Color3.fromRGB(200, 200, 200)
Medium.TextSize = 15
Medium.Font = Enum.Font.SourceSans

local Large = Instance.new("TextLabel", Main)
Large.Size = UDim2.new(1, -20, 0, 22)
Large.Position = UDim2.new(0, 10, 0, 149)
Large.BackgroundTransparency = 1
Large.Text = "Large: 0"
Large.TextColor3 = Color3.fromRGB(200, 200, 200)
Large.TextSize = 15
Large.Font = Enum.Font.SourceSans

-- Bahan
local WaterTxt = Instance.new("TextLabel", Main)
WaterTxt.Size = UDim2.new(1, -20, 0, 22)
WaterTxt.Position = UDim2.new(0, 10, 0, 180)
WaterTxt.BackgroundTransparency = 1
WaterTxt.Text = "Water: 0"
WaterTxt.TextColor3 = Color3.fromRGB(150, 180, 255)
WaterTxt.TextSize = 15
WaterTxt.Font = Enum.Font.SourceSans

local SugarTxt = Instance.new("TextLabel", Main)
SugarTxt.Size = UDim2.new(1, -20, 0, 22)
SugarTxt.Position = UDim2.new(0, 10, 0, 202)
SugarTxt.BackgroundTransparency = 1
SugarTxt.Text = "Sugar Block Bag: 0"
SugarTxt.TextColor3 = Color3.fromRGB(150, 180, 255)
SugarTxt.TextSize = 15
SugarTxt.Font = Enum.Font.SourceSans

local GelatinTxt = Instance.new("TextLabel", Main)
GelatinTxt.Size = UDim2.new(1, -20, 0, 22)
GelatinTxt.Position = UDim2.new(0, 10, 0, 224)
GelatinTxt.BackgroundTransparency = 1
GelatinTxt.Text = "Gelatin: 0"
GelatinTxt.TextColor3 = Color3.fromRGB(150, 180, 255)
GelatinTxt.TextSize = 15
GelatinTxt.Font = Enum.Font.SourceSans

-- Tombol Mulai
local StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -20, 0, 45)
StartBtn.Position = UDim2.new(0, 10, 0, 255)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
StartBtn.Text = "Start AutoMS"
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.TextSize = 18
StartBtn.Font = Enum.Font.SourceSansBold
StartBtn.AutoButtonColor = false
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 6)

-- Bagian Delete / Return
local ControlLabel = Instance.new("TextLabel", Main)
ControlLabel.Size = UDim2.new(1, -20, 0, 20)
ControlLabel.Position = UDim2.new(0, 10, 0, 310)
ControlLabel.BackgroundTransparency = 1
ControlLabel.Text = "🗑️ Object Control"
ControlLabel.TextColor3 = Color3.fromRGB(255, 120, 120)
ControlLabel.TextSize = 14
ControlLabel.Font = Enum.Font.SourceSansBold

local DeleteBtn = Instance.new("TextButton", Main)
DeleteBtn.Size = UDim2.new(0.47, -5, 0, 28)
DeleteBtn.Position = UDim2.new(0, 10, 0, 335)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(140, 30, 30)
DeleteBtn.Text = "Delete"
DeleteBtn.TextColor3 = Color3.new(1, 1, 1)
DeleteBtn.TextSize = 14
DeleteBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 4)

local ReturnBtn = Instance.new("TextButton", Main)
ReturnBtn.Size = UDim2.new(0.47, -5, 0, 28)
ReturnBtn.Position = UDim2.new(0.53, 5, 0, 335)
ReturnBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 140)
ReturnBtn.Text = "Return"
ReturnBtn.TextColor3 = Color3.new(1, 1, 1)
ReturnBtn.TextSize = 14
ReturnBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", ReturnBtn).CornerRadius = UDim.new(0, 4)

-- Variabel
local Running = false
local DeleteMode = false
local DeletedObjects = {}
local TotalMS = 0
local SmallCount = 0
local MediumCount = 0
local LargeCount = 0
local LocalPlayer = Players.LocalPlayer

-- Ambil Karakter
local function GetChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

-- Pegang Barang
local function Equip(name)
    local char = GetChar()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local bag = LocalPlayer:FindFirstChild("Backpack")
    if not bag then return false end
    if char:FindFirstChild(name) then return true end
    local tool = bag:FindFirstChild(name)
    if not tool then return false end
    hum:EquipTool(tool)
    task.wait(0.4)
    return true
end

-- ✅ FUNGSI PENCET E OTOMATIS
local function PressE()
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.15)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    task.wait(0.3)
end

-- Cari Kompor & Jalankan
local function UseStove()
    local char = GetChar()
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return false end

    local bestPrompt = nil
    local minDist = math.huge

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") and obj.Enabled then
            local pos = obj.Parent:IsA("BasePart") and obj.Parent.Position or (obj.Parent.PrimaryPart and obj.Parent.PrimaryPart.Position)
            if pos then
                local dist = (root.Position - pos).Magnitude
                if dist < obj.MaxActivationDistance and dist < minDist then
                    minDist = dist
                    bestPrompt = obj
                end
            end
        end
    end

    if bestPrompt then
        PressE()
        task.wait(bestPrompt.HoldDuration + 0.5)
        return true
    end
    return false
end

-- Simpan & Kembalikan Benda
local function SaveDeleted(obj)
    if not obj then return end
    table.insert(DeletedObjects, {
        Clone = obj:Clone(),
        Parent = obj.Parent,
        CFrame = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj.PrimaryPart and obj.PrimaryPart.CFrame)
    })
    if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    data.Clone.Parent = data.Parent
    if data.CFrame then
        if data.Clone:IsA("BasePart") then
            data.Clone.CFrame = data.CFrame
        elseif data.Clone:IsA("Model") and data.Clone.PrimaryPart then
            data.Clone:SetPrimaryPartCFrame(data.CFrame)
        end
    end
end

-- Klik Hapus
Mouse.Button1Down:Connect(function()
    if not DeleteMode or not Mouse.Target then return end
    if Mouse.Target:FindFirstAncestorOfClass("Model") == GetChar() then return end
    SaveDeleted(Mouse.Target)
    pcall(function() Mouse.Target:Destroy() end)
end)

-- Update Jumlah Bahan & Hasil
task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub:IsDescendantOf(CoreGui) then break end
        local w, s, g = 0, 0, 0
        SmallCount, MediumCount, LargeCount = 0, 0, 0
        TotalMS = 0

        local function Check(p)
            if not p then return end
            for _, v in ipairs(p:GetChildren()) do
                if v:IsA("Tool") then
                    if v.Name == "Water" then w = w + 1
                    elseif v.Name == "Sugar Block Bag" then s = s + 1
                    elseif v.Name == "Gelatin" then g = g + 1
                    elseif v.Name == "Marshmallow Small" then SmallCount += 1 TotalMS += 1
                    elseif v.Name == "Marshmallow Medium" then MediumCount += 1 TotalMS += 1
                    elseif v.Name == "Marshmallow Large" then LargeCount += 1 TotalMS += 1
                    end
                end
            end
        end

        Check(LocalPlayer.Backpack)
        Check(GetChar())

        SisaMS.Text = "Sisa MS: " .. TotalMS
        Small.Text = "Small: " .. SmallCount
        Medium.Text = "Medium: " .. MediumCount
        Large.Text = "Large: " .. LargeCount
        WaterTxt.Text = "Water: " .. w
        SugarTxt.Text = "Sugar Block Bag: " .. s
        GelatinTxt.Text = "Gelatin: " .. g
    end
end)

-- Proses Masak Otomatis
task.spawn(function()
    while task.wait(0.5) do
        if not Running then continue end
        local char = GetChar()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then task.wait(2) continue end

        -- Langkah 1
        if not Equip("Water") then Running = false break end
        UseStove()
        for _ = 1, 30 do if not Running then break end task.wait(1) end

        -- Langkah 2
        if not Running then continue end
        if not Equip("Sugar Block Bag") then Running = false break end
        UseStove()
        task.wait(0.8)

        -- Langkah 3
        if not Running then continue end
        if not Equip("Gelatin") then Running = false break end
        UseStove()
        task.wait(0.8)

        -- Langkah 4
        if not Running then continue end
        for _ = 1, 45 do if not Running then break end task.wait(1) end

        -- Langkah 5
        if not Running then continue end
        if not Equip("Empty Bag") then Running = false break end
        UseStove()
        task.wait(2)
    end
end)

-- Kontrol Tombol
StartBtn.MouseButton1Click:Connect(function()
    Running = not Running
    StartBtn.BackgroundColor3 = Running and Color3.fromRGB(180, 0, 0) or Color3.fromRGB(0, 180, 0)
    StartBtn.Text = Running and "Stop AutoMS" or "Start AutoMS"
end)

DeleteBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    DeleteBtn.BackgroundColor3 = DeleteMode and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(140, 30, 30)
end)

ReturnBtn.MouseButton1Click:Connect(ReturnLast)

-- Sembunyi/Tampil Menu: Tekan K
UserInputService.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

print("✅ Jabar Hub | Auto Marshmallow Loaded!")
