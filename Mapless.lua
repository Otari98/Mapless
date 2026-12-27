WorldMapFrame:SetScript("OnShow", function() HideUIPanel(WorldMapFrame) end)

local __UpdateMicroButtons = UpdateMicroButtons
function UpdateMicroButtons()
    __UpdateMicroButtons()
    WorldMapMicroButton:Disable()
end

local t = Minimap:CreateTexture("MinimapBlackout", "OVERLAY")
t:SetAllPoints()
t:SetTexture("Textures\\MinimapMask")
t:SetVertexColor(0,0,0,1)
