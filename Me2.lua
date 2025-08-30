local SIDE = "top"   -- anpassen an deine Seite oder "meBridge_0"
local BAR_WIDTH = 30
local UPDATEINTERVAL = 2

local me = peripheral.wrap(SIDE)
if not me then
    print("ME-Bridge nicht gefunden!")
    return
end

local function drawBar(used, total, width)
    local percent = used / total
    local filled = math.floor(width * percent)
    local bar = "[" .. string.rep("#", filled) .. string.rep("-", width - filled) .. "]"
    return bar, math.floor(percent * 100)
end

while true do
    local used = me.getUsedItemStorage and me.getUsedItemStorage() or 0
    local total = me.getTotalItemStorage and me.getTotalItemStorage() or 1

    term.clear()
    term.setCursorPos(1,1)
    print("== ME-Speicherübersicht ==")
    print()

    local bar, percent = drawBar(used, total, BAR_WIDTH)
    print(bar .. " " .. percent .. "% voll")
    print()
    print("Benutzt: " .. used .. " / " .. total .. " Bytes")

    sleep(UPDATEINTERVAL)
end