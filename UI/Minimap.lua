-- Botón en el borde del minimapa y entrada en el menú de addons del juego.
local _, ns = ...
local L = ns.L

local ICON = "Interface\\Icons\\INV_Misc_Map_01"
local DEFAULT_ANGLE = 220
local button

local function updatePosition()
    local angle = math.rad(ns.db.minimap.angle or DEFAULT_ANGLE)
    local radius = (Minimap:GetWidth() / 2) + 6
    button:ClearAllPoints()
    button:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

-- Mientras se arrastra, el botón sigue al cursor alrededor del minimapa.
local function onDragUpdate()
    local mx, my = Minimap:GetCenter()
    local cx, cy = GetCursorPosition()
    local scale = Minimap:GetEffectiveScale()
    cx, cy = cx / scale, cy / scale
    ns.db.minimap.angle = math.deg(math.atan2(cy - my, cx - mx))
    updatePosition()
end

local function showTooltip(owner)
    GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
    GameTooltip:AddLine(L.ADDON_NAME)
    GameTooltip:AddLine(L.MINIMAP_TIP_LEFT, 1, 1, 1)
    GameTooltip:AddLine(L.MINIMAP_TIP_DRAG, 1, 1, 1)
    GameTooltip:Show()
end

function ns.CreateMinimapButton()
    ns.db.minimap = ns.db.minimap or {}
    if button then return end

    button = CreateFrame("Button", "DungeonAddonMinimapButton", Minimap)
    button:SetSize(31, 31)
    button:SetFrameStrata("MEDIUM")
    button:SetFrameLevel(8)
    button:RegisterForClicks("AnyUp")
    button:RegisterForDrag("LeftButton")
    button:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local background = button:CreateTexture(nil, "BACKGROUND")
    background:SetSize(20, 20)
    background:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    background:SetPoint("TOPLEFT", 7, -5)

    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetSize(17, 17)
    icon:SetTexture(ICON)
    icon:SetPoint("TOPLEFT", 7, -6)

    local border = button:CreateTexture(nil, "OVERLAY")
    border:SetSize(53, 53)
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    border:SetPoint("TOPLEFT")

    button:SetScript("OnClick", function() ns.UI:Toggle() end)
    button:SetScript("OnEnter", showTooltip)
    button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    button:SetScript("OnDragStart", function(self)
        GameTooltip:Hide()
        self:SetScript("OnUpdate", onDragUpdate)
    end)
    button:SetScript("OnDragStop", function(self)
        self:SetScript("OnUpdate", nil)
    end)

    updatePosition()
    button:SetShown(not ns.db.minimap.hide)
end

function ns.ToggleMinimapButton()
    ns.db.minimap.hide = not ns.db.minimap.hide
    button:SetShown(not ns.db.minimap.hide)
    ns.Print(ns.db.minimap.hide and L.MINIMAP_HIDDEN or L.MINIMAP_SHOWN)
end

-- Entrada en el menú de addons (el botón de addons junto al minimapa).
-- Se declara en el .toc con AddonCompartmentFunc.
function DungeonAddon_OnAddonCompartmentClick()
    ns.UI:Toggle()
end
