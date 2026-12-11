-- Aviso en el chat al aceptar una misión que el addon conoce,
-- destacando qué objetivos se hacen afuera o en otra zona.
local _, ns = ...
local L = ns.L

local frame = CreateFrame("Frame")
frame:RegisterEvent("QUEST_ACCEPTED")
frame:SetScript("OnEvent", function(_, _, arg1, arg2)
    -- Clientes modernos envían (questID); algunos antiguos (índice, questID).
    local questID = arg2 or arg1
    if not ns.db or ns.db.notify == false then return end

    local q = ns.quests[questID]
    if not q then return end
    local d = ns.dungeons[q.dungeon]

    ns.Print(L.NOTIFY_QUEST:format(ns.DungeonName(d), ns.Color("title", ns.QuestTitle(q))))
    for _, o in ipairs(q.objectives or {}) do
        local line = "   " .. ns.WhereTag(o.where) .. " " .. o.text
        if o.hint then line = line .. ns.Color("muted", " - " .. o.hint) end
        print(line)
    end
    print("   " .. L.NOTIFY_MORE:format(d.key))
end)

function ns.ToggleNotify()
    ns.db.notify = (ns.db.notify == false)
    ns.Print(ns.db.notify and L.NOTIFY_ON or L.NOTIFY_OFF)
end
