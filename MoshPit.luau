-- Uma instância por rodada. Chame hit apenas após validar o contato no servidor.
local MoshPit = {}

function MoshPit.new(clock)
    local players = {}
    local round = {}

    function round.hit(userId, inside)
        local state = players[userId]
        if not inside then return 0, state and state.score or 0 end
        local now = clock()
        if not state then
            state = { last = -math.huge, combo = 0, score = 0 }
            players[userId] = state
        end
        local elapsed = now - state.last
        -- Contatos repetidos do mesmo salto não renovam o combo.
        if elapsed < 0.5 then return 0, state.score end
        state.combo = elapsed <= 2 and math.min(4, state.combo + 1) or 1
        state.last = now
        local earned = 10 * state.combo
        state.score = state.score + earned
        return earned, state.score
    end

    function round.remove(userId)
        players[userId] = nil
    end

    return round
end

return MoshPit
