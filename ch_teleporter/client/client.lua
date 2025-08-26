-- command to go to another player

RegisterCommand('goto', function(_,args)
    local targetId = args[1]

    -- Validation targetId for not empty
    if not targetId then
        TriggerEvent('chat:addMessage', {
            args = { 'Please provide a target ID.' }
        })

        return 
    end

    TriggerServerEvent('ch_teleporter:goto', targetId) --> Server Trigger
end)

-- command to bring a player to us
RegisterCommand('summon', function(_,args)
    local targetId = args[1]

    -- Validation targetId for not empty
    if not targetId then
        TriggerEvent('chat:addMessage', {
            args = { 'Please provide a target ID.' }
        })

        return 
    end

    TriggerServerEvent('ch_teleporter:summon', targetId) --> Server Trigger
end)


-- an event that teleports us to a specific location

RegisterNetEvent('ch_teleporter:teleport', function(targetCoordinates)
    local playerPed = PlayerPedId()
    SetEntityCoords(playerPed, targetCoordinates)
end)