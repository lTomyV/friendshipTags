RegisterCommand(Config.commands.add_friend.cmd, function(source, args, rawCommand)
    local tag = args[1]
    local apodo = args[2]

    ¿if tag == nil then
        TriggerClientEvent('QBCore:Notify', source, Config.messages.not_tag_provided, 'error')
        return
    elseif apodo == nil then
        TriggerClientEvent('QBCore:Notify', source, Config.messages.no_nick_provided, 'error')
        return
    elseif string.len(apodo) > Config.maxLenghtNickname then
        TriggerClientEvent('QBCore:Notify', source, Config.messages.nick_too_long, 'error')
        return
    end

    TriggerEvent('friendshipTags:addFriend', source, tag, apodo)
end)

TriggerEvent('chat:addSuggestion', '/'..Config.commands.add_friend.cmd, Config.commands.add_friend.suggestion..' /'..Config.commands.add_friend.cmd..' <id> <apodo>')