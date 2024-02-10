-- Here will be the loop, that will check for nearby players and show their serverId over their head
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local playerPed = GetPlayerPed(-1)
        local playerPos = GetEntityCoords(playerPed)
        for _, player in ipairs(GetActivePlayers()) do
            local targetPed = GetPlayerPed(player)
            local targetPos = GetEntityCoords(targetPed)
            local distance = #(playerPos - targetPos)
            if distance < Config.showDistance and player ~= PlayerId() then
                local x, y, z = table.unpack(targetPos)

                if not (Config.hideWhenMasked and IsPlayerWearingMask(player)) then
                    local playerServerId = GetPlayerServerId(player)
                    
                    if myFriends[playerServerId] ~= nil then -- If playerServerId is in myFriends table, then show the nick asociated to that serverId
                        DrawText3D(x, y, z, myFriends[playerServerId])
                    elseif tagTable[playerServerId] ~= nil then -- If playerServerId is not in myFriends table, but its in tagTable, then show the tag asociated to that serverId
                        DrawText3D(x, y, z, tagTable[playerServerId])
                    else -- If playerServerId is not in myFriends table, and its not in tagTable, then show the serverId
                        DrawText3D(x, y, z, "BUG["..playerServerId.."]")
                    end
                end
            end
        end
    end
end)