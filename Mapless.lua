WorldMapFrame:SetScript("OnShow", function() HideUIPanel(WorldMapFrame) end)

local __UpdateMicroButtons = UpdateMicroButtons
function UpdateMicroButtons()
    __UpdateMicroButtons()
    WorldMapMicroButton:Disable()
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:SetScript("OnEvent", function()
    frame:UnregisterEvent("PLAYER_ENTERING_WORLD")
    Minimap:SetMaskTexture("Textures\\MinimapMask")
    local t = Minimap:CreateTexture("MinimapBlackout", "OVERLAY")
    t:SetAllPoints()
    t:SetTexture("Textures\\MinimapMask")
    t:SetVertexColor(0,0,0,1)
    Minimap:EnableMouse(false)
end)
