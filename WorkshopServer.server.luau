-- Demonstração isolada para Studio. Nenhum inventário é salvo entre sessões.
if not game:GetService("RunService"):IsStudio() then return end
local Players = game:GetService("Players")
local Workshop = require(script.Parent.Workshop)
local sessions = {}
local event = Instance.new("RemoteEvent")
event.Name = "KouthWorkshop"

event.OnServerEvent:Connect(function(player, recipe, revision)
    if player.Parent ~= Players then return end
    local session = sessions[player]
    if not session then
        session = {request = Workshop.new(), nextAllowed = -math.huge}
        sessions[player] = session
    end
    local now = os.clock()
    if now < session.nextAllowed then return end
    session.nextAllowed = now + 0.15
    event:FireClient(player, session.request(recipe, revision))
end)

Players.PlayerRemoving:Connect(function(player)
    sessions[player] = nil
end)
event.Parent = game:GetService("ReplicatedStorage")
