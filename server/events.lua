QBCore = exports['qb-core']:GetCoreObject()
tagTable = {}

RegisterServerEvent('friendshipTags:addFriend')
AddEventHandler('friendshipTags:addFriend', function(fuente, tag, apodo)
    local _source = fuente
    local player = QBCore.Functions.GetPlayer(_source)
    local playerCitizenId = player.PlayerData.citizenid
    local target = QBCore.Functions.GetPlayer(getSourceFromTag(tag))

    if target == nil then
        TriggerClientEvent('QBCore:Notify', _source, Config.messages.player_not_online, 'error')
        return
    end

    local targetCitizenId = target.PlayerData.citizenid
    
    if playerCitizenId == targetCitizenId then
        TriggerClientEvent('QBCore:Notify', _source, Config.messages.cant_add_yourself, 'error')
        return
    end

    local result = MySQL.Sync.fetchAll("SELECT * FROM friendships WHERE creator = @creator AND target = @target", {
        ['@creator'] = playerCitizenId,
        ['@target'] = targetCitizenId
    })

    if result[1] ~= nil then
        TriggerClientEvent('QBCore:Notify', _source, Config.messages.already_friend, 'error')
        return
    end

    MySQL.Async.execute("INSERT INTO friendships (creator, target, nick) VALUES (@creator, @target, @nick)", {
        ['@creator'] = playerCitizenId,
        ['@target'] = targetCitizenId,
        ['@nick'] = apodo
    }, function(rowsChanged)
        if rowsChanged > 0 then
            TriggerClientEvent('QBCore:Notify', _source, Config.messages.friend_added, 'success')
            TriggerClientEvent('friendshipTags:friendOnline', _source, target.source, apodo)
        else
            TriggerClientEvent('QBCore:Notify', _source, Config.messages.error_adding_friend, 'error')
        end
    end)
end)

AddEventHandler('playerDropped', function (reason)
    sendToDiscord('ff3d3d', 'FriendshipTags', 'El jugador **'..GetPlayerName(source)..'** con el tag **'..tagTable[source]..'** ha abandonado el servidor.')

    removeTag(source)
end)