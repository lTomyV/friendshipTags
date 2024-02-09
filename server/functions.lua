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