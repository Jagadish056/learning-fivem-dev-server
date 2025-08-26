RegisterCommand('car', function(source, args) 
    local vehicleName = args[1] or 'adder'

    if not IsModelInCdimage(vehicleName) or not IsModelAVehicle(vehicleName) then
        TriggerEvent('chat:addMessage', {
            args =  { 'Uh oh, '.. vehicleName ..' is not a vehicle.', } 
        }) 

        return
    end

    RequestModel(vehicleName) --> Spawn vehicle here..

    while not HasModelLoaded(vehicleName) do
        Wait(10)
    end

    local playerPed = PlayerPedId()
    local pos = GetEntityCoords(playerPed)
    local heading = GetEntityHeading(playerPed)

    local vehicle = CreateVehicle(vehicleName, pos, heading, true)

    SetPedIntoVehicle(playerPed, vehicle, -1) -- -1 for driving seat
    SetModelAsNoLongerNeeded(vehicleName) -- Remove the model when no needed

    TriggerEvent('chat:addMessage', {
        args =  { 'Nice, '.. vehicleName ..' is a vehicle.', } 
    }) 
end
)

-- or is equal to non-collascing operator
-- .. equal to concatenate string
