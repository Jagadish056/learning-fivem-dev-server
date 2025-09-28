-- Notifications
function showNotifications(message, color, flash, saveToBrief)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    ThefeedNextPostBackgroundColor(color)
    EndTextCommandThefeedPostTicker(false, saveToBrief)
end

RegisterCommand('notify', function(_, _, rawCommand)
    showNotifications(rawCommand, 130, true, true)
end)

-- Advanced Notifications
function showAdvancedNotifications(message, sender, subject, textureDict, color, iconType, flash, saveToBrief)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    ThefeedNextPostBackgroundColor(color)
    EndTextCommandThefeedPostMessagetext(textureDict, textureDict, flash, iconType, sender, subject)
    EndTextCommandThefeedPostTicker(flash, saveToBrief)
end

RegisterCommand('notification', function(_, _, rawCommand)
    showAdvancedNotifications(rawCommand, 'This is Sender', 'This is Subject', 'CHAR_AMMUNATION', 130, 8, false, true)
end)

-- Alerts
function showAlert(message, beep, duration)
    AddTextEntry('CH_ALERT', message)

    BeginTextCommandDisplayHelp('CH_ALERT')
    EndTextCommandDisplayHelp(0, false, beep, duration)
end

RegisterCommand('alert', function(_, _, rawCommand)
    showAlert(rawCommand, true, -1)
end)

-- Markers
RegisterCommand('marker', function(_, _, rawCommand)

    CreateThread(function()
        local start = GetGameTimer()

        while GetGameTimer() < (start + 10000) do
            Wait(0)
            local playerCoordinates = GetEntityCoords(PlayerPedId())
            DrawMarker(6, playerCoordinates.x, playerCoordinates.y, playerCoordinates.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 0, 0, 220, 180, true, true, 2)

        end
    end)

end)

-- Subtitles
function showSubtitle(message, duration)
    BeginTextCommandPrint('STRING')
    AddTextComponentString(message)
    EndTextCommandPrint(duration, true)
end

RegisterCommand('subtitle', function(_, _, rawCommand)
    showSubtitle(rawCommand, 10000)
end)

-- Busy Spinners
function showBusySpinner(message)
    BeginTextCommandBusyspinnerOn('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandBusyString(5)
end

function hideBusySpinner()
   BusyspinnerOff()
end

RegisterCommand('spinner', function(_, _, rawCommand)
    if rawCommand == 'spinner' then
        hideBusySpinner()
    else
        showBusySpinner(rawCommand)
    end 
end)

-- Text Input
function getTextInput(title, inputLength)
    AddTextEntry('CH_INPUT', title)
    DisplayOnscreenKeyboard(1, 'CH_INPUT', p2, '', '', '', '', inputLength)

    while UpdateOnscreenKeyboard() == 0 do
        Citizen.Wait(0)
    end

    if UpdateOnscreenKeyboard() ~= 2 then  -- means ~= not equal
        local result = GetOnscreenKeyboardResult()
        Citizen.Wait(0)
        return result
    else
        Citizen.Wait(0)
        return nil
    end
end

RegisterCommand('input', function(_, _, rawCommand)
    local result = getTextInput(rawCommand, 30)

    showNotifications(result, 180, false, false)
end)
