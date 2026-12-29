-- Uma sessão por jogador. A revisão muda só quando o crafting é concluído.
local craft = script and require(script.Parent.Crafting) or dofile("Crafting.luau")
local Workshop = {}

function Workshop.new()
    local items = {wood = 4, cloth = 4}
    local revision = 0
    local function snapshot(code)
        return {
            code = code, revision = revision,
            wood = items.wood or 0, cloth = items.cloth or 0,
            torch = items.torch or 0, bandage = items.bandage or 0,
        }
    end

    -- Sem yield entre a leitura da revisão e a troca do inventário.
    return function(id, expected)
        if id == "sync" then return snapshot("ready") end
        if type(id) ~= "string" or #id > 16 then return snapshot("bad_request") end
        if expected ~= revision then return snapshot("stale") end
        local updated, reason = craft(items, id, 8)
        if not updated then return snapshot(reason) end
        items = updated
        revision = revision + 1
        return snapshot("crafted")
    end
end

return Workshop
