function generateTag()
    local tag = ''
    for i = 1, Config.tagLenght do
        local random = math.random(1, 2)
        if random == 1 then
            tag = tag..string.char(math.random(65, 90))
        else
            tag = tag..math.random(0, 9)
        end
    end

    return tag
end

function validateTag(tag)
    for k, v in pairs(tagTable) do
        if v == tag then
            return false
        end
    end

    return true
end

function getPlayerFriends(source)
    local _source = source
    local player = QBCore.Functions.GetPlayer(_source)
    local playerCitizenId = player.PlayerData.citizenid
    local friends = {}

    -- Select from the table friendships where creator = playerCitizenId
    local result = MySQL.Sync.fetchAll("SELECT * FROM friendships WHERE creator = @citizenId", {
        ['@citizenId'] = playerCitizenId
    })

    if result[1] ~= nil then
        for k, v in pairs(result) do
            local target = QBCore.Functions.GetPlayerByCitizenId(v.target)
            if target ~= nil then
                friends[target.source] = v.nick
            end
        end
    end

    return friends
end

function letMyFriendsKnowImOnline(citizenId, fuente)

    local result = MySQL.Sync.fetchAll("SELECT * FROM friendships WHERE target = @citizenId", {
        ['@citizenId'] = citizenId
    })

    if result[1] ~= nil then
        for k, v in pairs(result) do
            local target = QBCore.Functions.GetPlayerByCitizenId(v.creator)
            if target ~= nil then
                TriggerClientEvent('friendshipTags:friendOnline', fuente, target.source, v.nick)
            end
        end
    end
end

function getSourceFromTag(tag)
    for k, v in pairs(tagTable) do
        if v == tag then
            return k
        end
    end

    return nil
end

function removeTag(source)
    tagTable[source] = nil

    TriggerClientEvent('friendshipTags:updateTagTable', -1, tagTable)
end

function sendToDiscord(color, name, message)
    local embed = {
          {
              ["color"] = color,
              ["title"] = "**".. name .."**",
              ["description"] = message,
              ["footer"] = {
                ["text"] = "FriendshipTags",
              },
          }
      }
  
    PerformHttpRequest(Config.discordWebhook, function(err, text, headers) end, 'POST', json.encode({username = name, embeds = embed}), { ['Content-Type'] = 'application/json' })
end