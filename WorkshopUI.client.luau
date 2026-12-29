if not game:GetService("RunService"):IsStudio() then return end
local player = game:GetService("Players").LocalPlayer
local event = game:GetService("ReplicatedStorage"):WaitForChild("KouthWorkshop")
local gui = Instance.new("ScreenGui")
gui.Name = "Bancada"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(292, 176)
panel.Position = UDim2.new(0.5, -146, 0, 12)
panel.BackgroundColor3 = Color3.fromRGB(18, 15, 23)
panel.Parent = gui
Instance.new("UICorner", panel)

local accent = Color3.fromRGB(255, 97, 172)
local function row(class, text, y, height)
    local ui = Instance.new(class)
    ui.Size = UDim2.new(1, -24, 0, height)
    ui.Position = UDim2.fromOffset(12, y)
    ui.BackgroundTransparency = 1
    ui.Font = Enum.Font.GothamMedium
    ui.TextColor3 = Color3.new(1, 1, 1)
    ui.TextSize = 14
    ui.Text = text
    ui.Parent = panel
    return ui
end

local status = row("TextLabel", "Sincronizando…", 5, 24)
status.TextColor3 = accent
local stock = row("TextLabel", "", 30, 40)
local messages = {
    ready = "KOUTH  /  BANCADA", crafted = "Item criado",
    stale = "Inventário atualizado. Tente de novo.",
    missing_material = "Material insuficiente", capacity = "Sem espaço",
}
local revision = -1
local unlock = 0
local function button(id, label, y)
    local ui = row("TextButton", label, y, 40)
    ui.BackgroundTransparency = 0
    ui.BackgroundColor3 = accent
    ui.TextColor3 = panel.BackgroundColor3
    Instance.new("UICorner", ui)
    ui.Activated:Connect(function()
        if revision < 0 or os.clock() < unlock then return end
        unlock = os.clock() + 0.3
        event:FireServer(id, revision)
    end)
end

button("torch", "Tocha   /   2 madeiras + 1 tecido", 77)
button("bandage", "Bandagem   /   2 tecidos", 124)
event.OnClientEvent:Connect(function(state)
    if state.revision < revision then return end
    revision = state.revision
    status.Text = messages[state.code] or "Pedido recusado"
    stock.Text = ("Madeira %d   ·   Tecido %d\\nTochas %d   ·   Bandagens %d"):format(
        state.wood, state.cloth, state.torch, state.bandage)
end)
repeat
    unlock = os.clock() + 0.3
    event:FireServer("sync")
    task.wait(1)
until revision >= 0
