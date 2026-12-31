EsoDoom = EsoDoom or {}

function EsoDoom.RegisterWindow()
    if EsoDoom.windowRegistered then
        return
    end
    SCENE_MANAGER:RegisterTopLevel(EsoDoom.windowControl, TOPLEVEL_LOCKS_UI_MODE)
    EsoDoom.windowRegistered = true
end

function EsoDoom.ShowWindow()
    if EsoDoom.windowControl == nil then
        EsoDoom.CreateWindowControls()
    end
    EsoDoom.RegisterWindow()
    if EsoDoom.windowControl:IsControlHidden() then
        SCENE_MANAGER:ShowTopLevel(EsoDoom.windowControl)
    end
    EsoDoom.windowControl:SetHandler("OnKeyDown", function(_, keyCode)
        EsoDoom.OnDoomKeyDown(keyCode)
        if EsoDoom.keyboardProbeActive then
            EsoDoom.SetStatusText("Key down: " .. tostring(keyCode))
        end
    end)
    EsoDoom.windowControl:SetHandler("OnKeyUp", function(_, keyCode)
        EsoDoom.OnDoomKeyUp(keyCode)
    end)
end

function EsoDoom.HideWindow()
    if EsoDoom.windowControl and not EsoDoom.windowControl:IsControlHidden() then
        SCENE_MANAGER:HideTopLevel(EsoDoom.windowControl)
    end
end
