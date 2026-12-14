-- Compatibility shim for Lua 5.1 / LuaJIT (KOReader, LÖVE, LÖVE Potion) and
-- Lua 5.2 - 5.4. Entry points load it and expose it as the global `compat`;
-- the engine only uses compat.band / compat.bor, but the full set is provided.

local compat = {}

-- Stdlib polyfills: each one is only installed where it is missing.
table.unpack = table.unpack or unpack

if not math.type then
    function math.type(x)
        if type(x) ~= "number" then return nil end
        if x % 1 == 0 then return "integer" end
        return "float"
    end
end

if not math.tointeger then
    function math.tointeger(x)
        if type(x) == "number" and x % 1 == 0 then return x end
        return nil
    end
end

-- Bitwise operations. The first available implementation wins:
--   1. native operators (Lua 5.3+), compiled with load() so that Lua 5.1 and
--      LuaJIT never have to parse them;
--   2. LuaJIT's `bit` library;
--   3. Lua 5.2's `bit32` library;
--   4. a pure-Lua fallback for plain Lua 5.1.
local ops = nil

-- Lua 5.1 / LuaJIT compile strings with loadstring(); 5.2+ use load().
local compileString = loadstring or load
local native = compileString([[
    return {
        band = function(a, b) return a & b end,
        bor = function(a, b) return a | b end,
        bxor = function(a, b) return a ~ b end,
        bnot = function(a) return ~a end,
        lshift = function(a, n) return a << n end,
        rshift = function(a, n) return a >> n end,
    }
]])
if native then
    ops = native()
end

if not ops then
    local ok, bitlib = pcall(require, "bit")
    if not ok then bitlib = rawget(_G, "bit32") end
    if bitlib then
        ops = {
            band = bitlib.band,
            bor = bitlib.bor,
            bxor = bitlib.bxor,
            bnot = bitlib.bnot,
            lshift = bitlib.lshift,
            rshift = bitlib.rshift,
        }
    end
end

if not ops then
    -- Pure-Lua fallback. Operates on 32-bit unsigned values: negative inputs
    -- wrap to their 32-bit two's-complement form.
    local TWO32 = 4294967296

    local function combine(a, b, bitFn)
        a, b = a % TWO32, b % TWO32
        local result, power = 0, 1
        for _ = 1, 32 do
            local x, y = a % 2, b % 2
            if bitFn(x, y) == 1 then result = result + power end
            a, b = (a - x) / 2, (b - y) / 2
            power = power * 2
        end
        return result
    end

    ops = {
        band = function(a, b) return combine(a, b, function(x, y) return x * y end) end,
        bor = function(a, b) return combine(a, b, function(x, y) return x + y - x * y end) end,
        bxor = function(a, b) return combine(a, b, function(x, y) return (x + y) % 2 end) end,
        bnot = function(a) return -a - 1 end,
        lshift = function(a, n) return (a * 2 ^ n) % TWO32 end,
        rshift = function(a, n) return math.floor((a % TWO32) / 2 ^ n) end,
    }
end

compat.band = ops.band
compat.bor = ops.bor
compat.bxor = ops.bxor
compat.bnot = ops.bnot
compat.lshift = ops.lshift
compat.rshift = ops.rshift

return compat
