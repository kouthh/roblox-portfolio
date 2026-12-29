-- ModuleScript para uso no servidor. O cliente escolhe apenas o id da receita.
local recipes = {
    torch = { wood = 2, cloth = 1 },
    bandage = { cloth = 2 },
}

-- A capacidade é medida em unidades, incluindo o item recém-criado.
local function craft(items, id, capacity)
    local cost = recipes[id]
    if not cost then return nil, "unknown_recipe" end

    local nextItems, total = {}, 0
    for name, count in pairs(items) do
        assert(count >= 0 and count % 1 == 0, "invalid inventory")
        nextItems[name] = count
        total = total + count
    end

    -- Trabalhar numa cópia evita consumo parcial se faltar um ingrediente.
    for name, amount in pairs(cost) do
        local left = (nextItems[name] or 0) - amount
        if left < 0 then return nil, "missing_material" end
        nextItems[name] = left > 0 and left or nil
        total = total - amount
    end
    if total + 1 > capacity then return nil, "capacity" end
    nextItems[id] = (nextItems[id] or 0) + 1
    return nextItems
end

return craft
