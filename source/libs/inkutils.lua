local ink = { }

function ink.asOrNil(item, Class)
    if Class == nil then error("Trying to as nil") end
    if item == nil then return nil end
    if item:is(Class) then 
        return item
    else
        return nil
    end
end

function ink.isInteger(val)
    if tonumber(val) == nil then return false end
    local e,f = math.modf(tonumber(val))
    return f == 0
end

-- Converts a value to text the way ink does: whole numbers print without a
-- fractional part (2.0 -> "2"). Lua 5.3+ tostring() gives "2.0" and Lua 5.1/LuaJIT
-- gives "2", so this keeps output identical across runtimes.
function ink.numberToString(val)
    if type(val) == "number" and val % 1 == 0 and val > -1e15 and val < 1e15 then
        return string.format("%d", val)
    end
    return tostring(val)
end

local elapsedTime = nil
function ink.resetElapsedTime()
    if playdate then
        playdate.resetElapsedTime()
    elseif picotron then
        elapsedTime = t()
    else
        elapsedTime = os.clock() * 1000
    end
end

function ink.getElapsedTime()
    if playdate then
        return playdate.getElapsedTime()*1000
    elseif picotron then
        return t() - elapsedTime
    else
        return os.clock()*1000 - elapsedTime
    end
end

function ink.ContainsAny(t)
    for _,_ in pairs(t) do
        return true
    end
    return false
end

return ink
