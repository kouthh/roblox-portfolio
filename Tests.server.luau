-- Em Studio, coloque este Script e os dois ModuleScripts na mesma pasta.
local function loadModule(name)
    if script then return require(script.Parent:WaitForChild(name)) end
    return dofile(name .. ".luau")
end

local craft = loadModule("Crafting")
local pit = loadModule("MoshPit")
local checks = 0
local function check(condition, label)
    assert(condition, label)
    checks = checks + 1
end

local bag = {wood = 2, cloth = 1}
local out = craft(bag, "torch", 3)
check(out.torch == 1 and not out.wood and not out.cloth, "consume materials")
check(bag.wood == 2 and bag.cloth == 1 and not bag.torch, "original unchanged")
local function reject(items, id, cap, reason)
    local result, err = craft(items, id, cap)
    check(result == nil and err == reason, reason)
end
reject(bag, "axe", 3, "unknown_recipe")
reject(bag, "bandage", 3, "missing_material")
reject(bag, "torch", 0, "capacity")
check(bag.cloth == 1 and bag.wood == 2, "rollback")
check(craft({cloth=2, bandage=1}, "bandage", 2).bandage == 2, "stack")

local now = 0
local round = pit.new(function() return now end)
check(round.hit(1, false) == 0, "outside")
check(round.hit(1, true) == 10, "first")
now = 0.49
check(round.hit(1, true) == 0, "debounce")
check(round.hit(2, true) == 10, "independent players")
now = 0.5
check(round.hit(1, true) == 20, "cooldown boundary")
now = 2.5
check(round.hit(1, true) == 30, "combo boundary")
now = 3
check(round.hit(1, true) == 40, "max combo")
now = 4
check(round.hit(1, true) == 40, "cap")
now = 6.1
local earned, total = round.hit(1, true)
check(earned == 10 and total == 150, "timeout preserves score")
round.remove(1)
local _, fresh = round.hit(1, true)
check(fresh == 10, "cleanup")
print(checks .. " checks passed")
