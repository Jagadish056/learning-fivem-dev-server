CreateThread(function()
    while true do
        Wait(10)

        local playerId = PlayerPedId()
        local playerCoords = GetEntityCoords(playerId)
        local playerHeading = GetEntityHeading(playerId)

        SendNUIMessage({
            type = 'position',
            x = playerCoords.x,
            y = playerCoords.y,
            z = playerCoords.z,
            heading = playerHeading,
        })
    end
end)

CreateThread(function()
    while true do
        Wait(1000)

        SendNUIMessage({ type = 'ping' })
    end
end)

-- NUI Callbacks

RegisterNUICallback('pong', function(data ,cb)
    print('Got pong, foo value is ', data.foo)

    cb({
        acceptedPong = true,
    })
end)

RegisterNUICallback('releaseFocus', function(data ,cb)
    cb({})
    SetNuiFocus(false, false)
end)

RegisterNUICallback('teleport', function(data ,cb)
    cb({})
    
    local x, y, z = tonumber(data.x), tonumber(data.y), tonumber(data.z)
    SetEntityCoords(PlayerPedId(),x, y,z)
end)

-- Key Bindings
RegisterCommand('+openteleporter', function()
    SetNuiFocus(true, true)
end)

RegisterKeyMapping('+openteleporter', 'Open Teleporter', 'Keyboard', 'F5')