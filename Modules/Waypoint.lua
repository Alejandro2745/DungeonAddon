-- Puntos de ruta: marca en el mapa a un NPC o la entrada de una dungeon.
local _, ns = ...
local L = ns.L

-- IDs de mapa posibles por zona: primero el del cliente moderno, luego el de
-- Classic. Se usa el primero que exista en el cliente. Un lugar puede fijar el
-- suyo con el campo mapID (usa /da pos para verlo).
local ZONE_MAPS = {
    ["Westfall"]   = { 52, 1436 },
    ["Stormwind"]  = { 1453 },   -- comprobado en el juego
    ["Dun Morogh"] = { 1426 },   -- comprobado en el juego
    ["Ironforge"]  = { 87, 1455 },
    ["Redridge"]   = { 49, 1433 },
    ["Loch Modan"] = { 1432 },   -- comprobado en el juego
    ["Elwynn"]     = { 37, 1429 },
    ["Ashenvale"]  = { 63, 1440 },
    ["Desolace"]   = { 66, 1443 },
    ["Dustwallow Marsh"] = { 70, 1445 },
    ["Orgrimmar"]  = { 85, 1454 },
    ["Moonglade"]  = { 80, 1450 },
    ["Tirisfal Glades"]   = { 1420 },   -- comprobado en el juego
    ["Silverpine Forest"] = { 21, 1421 },
    ["Undercity"]  = { 90, 1458 },
    ["Stranglethorn Vale"]  = { 224, 1434 },
    ["Hillsbrad Foothills"] = { 25, 1424 },
    ["Mulgore"]    = { 7, 1412 },
    -- Solo el de Classic: en el mapa moderno Los Baldíos están divididos en dos.
    ["The Barrens"] = { 1413 },
    ["Riverglades"] = { 2548 },   -- zona nueva de Forever (dato del usuario)
    -- IDs comprobados en el juego por el usuario.
    ["Alterac Mountains"]   = { 1416 },
    ["Dalaran"]             = { 1416 },   -- no tiene mapa propio: va en Montañas de Alterac
    ["Darnassus"]           = { 1457 },
    ["Azshara"]             = { 1447 },
    ["Felwood"]             = { 1448 },
    ["Feralas"]             = { 1444 },
    ["Swamp of Sorrows"]    = { 1435 },
    ["Tanaris"]             = { 1446 },
    ["The Hinterlands"]     = { 1425 },
    ["Thunder Bluff"]       = { 1456 },
    ["Un'Goro Crater"]      = { 1449 },
    ["Western Plaguelands"] = { 1422 },
    ["Badlands"]            = { 1418 },
    ["Wetlands"]            = { 1437 },
    ["Arathi Highlands"]    = { 1417 },
    ["Burning Steppes"]     = { 1428 },
    ["Blasted Lands"]       = { 1419 },
    ["Searing Gorge"]       = { 1427 },
    ["Duskwood"]            = { 1431 },
    ["Eastern Plaguelands"] = { 1423 },
    ["Thousand Needles"]    = { 1441 },
    -- De la guía RestedXP de Forever, sin comprobar en el juego.
    ["Darkshore"]           = { 1439 },
    ["Durotar"]             = { 1411 },
    ["Winterspring"]        = { 1452 },
    ["Shen'dralas"]         = { 2652 },   -- zona nueva de Forever (QuestieDB)
}

function ns.ResolveMapID(place)
    if place.mapID then return place.mapID end
    for _, id in ipairs(ZONE_MAPS[place.zone] or {}) do
        if C_Map.GetMapInfo(id) then return id end
    end
end

function ns.CanWaypoint(place)
    return place ~= nil and place.x ~= nil and place.y ~= nil
end

function ns.SetWaypoint(place, label)
    if not ns.CanWaypoint(place) then return end
    local mapID = ns.ResolveMapID(place)
    if not mapID then
        ns.Print(L.WAYPOINT_NO_MAP:format(place.zone))
        return
    end
    local x, y = place.x / 100, place.y / 100

    -- Si tienes TomTom, también se usa su flecha.
    if TomTom and TomTom.AddWaypoint then
        TomTom:AddWaypoint(mapID, x, y, { title = label, persistent = false })
    end

    if C_Map.CanSetUserWaypointOnMap(mapID) then
        C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(mapID, x, y))
        C_SuperTrack.SetSuperTrackedUserWaypoint(true)
        ns.Print(L.WAYPOINT_SET:format(label, place.zone, place.x, place.y))
    else
        ns.Print(L.WAYPOINT_FAILED:format(place.zone))
    end
end
