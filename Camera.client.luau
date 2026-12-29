-- LocalScript em StarterPlayerScripts. Somente em sessões de teste no Studio.
local run = game:GetService("RunService")
if not run:IsStudio() then return end

local input = game:GetService("UserInputService")
local player = game:GetService("Players").LocalPlayer
local shots = {}
local active

local function stop()
    local take = active
    if not take then return end
    active = nil
    take.connection:Disconnect()
    local cam = take.camera
    if cam.Parent then
        cam.CFrame = take.frame
        cam.Focus = take.focus
        cam.FieldOfView = take.fov
        cam.CameraType = take.mode
    end
end

local function play()
    if active or not shots[1] or not shots[2] then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local take = {
        camera = cam, frame = cam.CFrame, focus = cam.Focus,
        fov = cam.FieldOfView, mode = cam.CameraType,
    }
    active = take
    cam.CameraType = Enum.CameraType.Scriptable
    local elapsed = 0
    take.connection = run.RenderStepped:Connect(function(dt)
        elapsed = elapsed + dt
        local t = math.min(elapsed / 3, 1)
        local blend = t * t * (3 - 2 * t)
        local a, b = shots[1], shots[2]
        cam.CFrame = a.frame:Lerp(b.frame, blend)
        cam.Focus = a.focus:Lerp(b.focus, blend)
        cam.FieldOfView = a.fov + (b.fov - a.fov) * blend
        if elapsed >= 4 then stop() end
    end)
end

local keys = {[Enum.KeyCode.J] = 1, [Enum.KeyCode.K] = 2}
input.InputBegan:Connect(function(event, processed)
    if processed or input:GetFocusedTextBox() then return end
    local key = event.KeyCode
    local slot = keys[key]
    local cam = workspace.CurrentCamera
    if slot and cam and not active then
        shots[slot] = {frame = cam.CFrame, focus = cam.Focus, fov = cam.FieldOfView}
        print("Plano salvo", slot)
    elseif key == Enum.KeyCode.P then
        play()
    elseif key == Enum.KeyCode.X then
        stop()
    end
end)
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(stop)
player.CharacterRemoving:Connect(stop)
script.Destroying:Connect(stop)
