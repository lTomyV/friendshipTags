QBCore = exports['qb-core']:GetCoreObject()

tagTable = {}

-- Get from the database table players, the column friends where the citizenid is equal to the citizenid of the player
QBCore.Functions.CreateCallback('friendshipTags:getPlayerFriends', function(source, cb)
    local src = source
    local player = QBCore.Functions.GetPlayer(src)
    local playerCitizenId = player.PlayerData.citizenid
    local friends = {}

    -- Using oxmysql get the column friends, from the table player where the citizenid is equal to playerCitizenId 
    local query = MySQL.query.await('SELECT friends FROM players WHERE citizenid = @citizenid', {
        ['@citizenid'] = playerCitizenId
    })

    -- Return the friends variable
    cb(friends)
end)

