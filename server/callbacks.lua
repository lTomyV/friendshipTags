QBCore.Functions.CreateCallback('friendshipTags:playerJoined', function(source, cb)
    local playerFriends = nil
    playerFriends = getPlayerFriends(source)

    local playerCitizenId = QBCore.Functions.GetPlayer(source).PlayerData.citizenid
    letMyFriendsKnowImOnline(playerCitizenId, source)

    local tag = generateTag()
    
    while not validateTag(tag) do
        tag = generateTag()
    end

    while playerFriends == nil do
        Wait(10)
    end

    tagTable[source] = tag

    TriggerClientEvent('friendshipTags:updateTagTable', -1, tagTable)

    sendToDiscord('3de5ff', 'FriendshipTags', 'El tag **'..tag..'** ha sido asignado a **'..GetPlayerName(source)..'**')

    cb(playerFriends)
end)