RegisterCommand('+openhood', function()
    local playerId = PlayerPedId()
    local playerVehicle = GetVehiclePedIsIn(playerId)

    if playerVehicle <= 0 then
        return
    end 

    if GetPedInVehicleSeat(playerVehicle, -1) ~= playerId then -- ~= not equal to
        return
    end

    if GetVehicleDoorAngleRatio(playerVehicle, 4) > 0.1 then -- 4 is BONNET
        SetVehicleDoorShut(playerVehicle, 4, false)
    else
        SetVehicleDoorOpen(playerVehicle, 4, false, false)
    end
end)

RegisterCommand('+opentrunk', function()
    local playerId = PlayerPedId()
    local playerVehicle = GetVehiclePedIsIn(playerId)

    if playerVehicle <= 0 then
        return
    end 

    if GetPedInVehicleSeat(playerVehicle, -1) ~= playerId then -- ~= not equal to
        return
    end

    if GetVehicleDoorAngleRatio(playerVehicle, 5) > 0.1 then -- 5 is BOOT
        SetVehicleDoorShut(playerVehicle, 5, false)
    else
        SetVehicleDoorOpen(playerVehicle, 5, false, false)
    end
end)

RegisterKeyMapping( '+openhood', 'Open Vehicle Hood', 'keyboard', 'PAGEUP')
RegisterKeyMapping( '+opentrunk', 'Open Vehicle Trunk', 'keyboard', 'PAGEDOWN')

if false then -- Previous way to achieve same thing 
    CreateThread(function()
        while true do
            Wait(0)
            local playerId = PlayerPedId()
            local playerVehicle = GetVehiclePedIsIn(playerId, false) -- false is current vehicle, true is last vehicle 

            if playerVehicle > 0 and GetPedInVehicleSeat(playerVehicle, -1) == playerId then -- -1 is driving seat
                if IsControlJustReleased(0, 208) then
                    if GetVehicleDoorAngleRatio(playerVehicle, 4) > 0.1 then -- 4 is BONNET
                        SetVehicleDoorShut(playerVehicle, 4, false)
                    else
                        SetVehicleDoorOpen(playerVehicle, 4, false, false)
                    end
                end

                if IsControlJustReleased(0, 207) then
                    if GetVehicleDoorAngleRatio(playerVehicle, 5) > 0.1 then -- 5 is BOOT
                        SetVehicleDoorShut(playerVehicle, 5, false)
                    else
                        SetVehicleDoorOpen(playerVehicle, 5, false, false)
                    end
                end
            end
        end
    end)
end

-- press f8 type and enter 
-- con_miniConChannels *
-- to print f8 console log on the screen (no need to press f8 each time)