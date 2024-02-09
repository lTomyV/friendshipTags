-- Add the command in Config.commands.add_friend and print hello world

RegisterCommand(Config.commands.add_friend.cmd, function(source, args, rawCommand)
    local tag = args[1]
    local apodo = args[2]

    -- Check if tag and apodo are not nil, else return wich one is missing using QBCore notify, remeber that this is a server side file, and the notification should be sent to the source
    if tag == nil then
        TriggerClientEvent('QBCore:Notify', source, 'Debes ingresar el ID del jugador.', 'error')
        return
    elseif apodo == nil then
        TriggerClientEvent('QBCore:Notify', source, 'Debes ingresar el apodo del jugador.', 'error')
        return
    elseif string.len(apodo) > Config.maxLenghtNickname then
        TriggerClientEvent('QBCore:Notify', source, 'El apodo no puede tener más de '..Config.maxLenghtNickname..' caracteres.', 'error')
        return
    end

    TriggerEvent('friendshipTags:addFriend', source, tag, apodo)
end)

TriggerEvent('chat:addSuggestion', '/'..Config.commands.add_friend.cmd, Config.commands.add_friend.suggestion..' /'..Config.commands.add_friend.cmd..' <id> <apodo>')