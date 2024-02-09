function Draw3DText(x, y, z, scl_factor, text)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    local p = GetGameplayCamCoords()
    local distance = GetDistanceBetweenCoords(p.x, p.y, p.z, x, y, z, 1)
    local scale = (1 / distance) * 2
    local fov = (1 / GetGameplayCamFov()) * 100
    local scale = scale * fov * scl_factor
    if onScreen then
        SetTextScale(0.0, scale)
        SetTextFont(0)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 215)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
        SetTextDropShadow()
        SetTextOutline()
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end

function IsPlayerWearingMask(player)
    local playerPed = GetPlayerPed(player)
    if DoesEntityExist(playerPed) then
        local props = {
            GetPedDrawableVariation(playerPed, 1),  -- Masks component ID
            GetPedTextureVariation(playerPed, 1)   -- Masks texture ID
        }
        if props[1] ~= 0 or props[2] ~= 0 then
            return true
        end
    end
    return false
end
