QBCore = exports['qb-core']:GetCoreObject()
myFriends = {}
tagTable = {}

RegisterNetEvent('QBCore:Client:OnPlayerLoaded', function()
    -- Use the server callback friendshipTags:playerJoined
    QBCore.Functions.TriggerCallback('friendshipTags:playerJoined', function(friends)
        myFriends = friends
    end)
end)

RegisterNetEvent('friendshipTags:friendOnline')
AddEventHandler('friendshipTags:friendOnline', function(friendServerId, friendName)
    myFriends[friendServerId] = friendName
end)

RegisterNetEvent('friendshipTags:updateTagTable')
AddEventHandler('friendshipTags:updateTagTable', function(newTagTable)
    tagTable = newTagTable
end)