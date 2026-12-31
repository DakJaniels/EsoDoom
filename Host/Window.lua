EsoDoom = EsoDoom or {}

function EsoDoom.ShowWindow()
    if EsoDoom.windowControl == nil then
        EsoDoom.CreateWindowControls()
    end
    EsoDoom.windowControl:SetHidden(false)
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
    if EsoDoom.windowControl then
        EsoDoom.windowControl:SetHidden(true)
    end
end
