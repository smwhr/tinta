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

-- Converts a value to text the way ink's C# runtime does, using .NET Framework's
-- float.ToString() with invariant culture (verified on Windows PowerShell):
--   * floats use 7 significant digits and E notation from 1E+07 upwards
--     (2.0 -> "2", 1/3 -> "0.3333333", 1e7 -> "1E+07", 1e-5 -> "1E-05")
--   * ints are 32-bit in ink, so they print as plain digits (20000000 -> "20000000")
-- valueType is the Ink value type ("Int" or "Float"). Lua's tostring() differs on
-- all of these, and on Lua 5.3+ prints "2.0", so this keeps output identical
-- across runtimes.
function ink.numberToString(val, valueType)
    if type(val) ~= "number" then
        return tostring(val)
    end
    -- %d needs an integral value; an Int can hold a fraction after a cast from Float
    if valueType == "Int" and val % 1 == 0 then
        return string.format("%d", val)
    end
    -- .NET prints these special floats as words (float division by zero is not an error)
    if val ~= val then return "NaN" end
    if val == math.huge then return "Infinity" end
    if val == -math.huge then return "-Infinity" end
    return string.upper(string.format("%.7g", val))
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
