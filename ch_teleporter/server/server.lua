RegisterNetEvent('ch_teleporter:goto', function(targetId)
    local playerId = source -- source comes from out of no where its magic
    local targetPed = GetPlayerPed(targetId) -- get entity handle of target
    print(source)
    if targetPed <= 0  then

        -- if playerId is -1, then it will send for all player exist in server
        TriggerClientEvent('chat:addMessage', playerId, {
            args = { source, 'Sorry, ' .. targetId .. ' doesn\'t seem to exist.' }
        })

        return 
    end

    -- get coordingate of the target
    local targetPos = GetEntityCoords(targetPed)

    -- send the coordinate to the client so it can go to the target
    TriggerClientEvent('ch_teleporter:teleport', playerId, targetPos)
end)

RegisterNetEvent('ch_teleporter:summon', function(targetId)
    local playerId = source 
    local playerPed = GetPlayerPed(playerId) 
    local playerPos = GetEntityCoords(playerPed)
    
    local targetPed = GetPlayerPed(targetId)

    if targetPed <= 0  then

        TriggerClientEvent('chat:addMessage', playerId, {
            args = { source, 'Sorry, ' .. targetId .. ' doesn\'t seem to exist.' }
        })

        return 
    end

    SetEntityCoords(targetPed, playerPos)
end)