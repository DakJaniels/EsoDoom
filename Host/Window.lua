EsoDoom = EsoDoom or {}

EsoDoom.ACTION_LAYER_NAME = "EsoDoom"

function EsoDoom.RegisterWindow()
    if EsoDoom.windowRegistered then
        return
    end
    SCENE_MANAGER:RegisterTopLevel(EsoDoom.windowControl, TOPLEVEL_LOCKS_UI_MODE)
    EsoDoom.windowRegistered = true
end

function EsoDoom.DoesWindowActionLayerExist()
    local actionLayerCount = GetNumActionLayers()
    for actionLayerIndex = 1, actionLayerCount do
        local actionLayerName = GetActionLayerInfo(actionLayerIndex)
        if actionLayerName == EsoDoom.ACTION_LAYER_NAME then
            return true
        end
    end
    return false
end

function EsoDoom.PushWindowActionLayer()
    if not EsoDoom.DoesWindowActionLayerExist() then
        EsoDoom.Print("EsoDoom Bindings.xml action layer is missing.")
        return
    end
    if IsActionLayerActiveByName(EsoDoom.ACTION_LAYER_NAME) then
        RemoveActionLayerByName(EsoDoom.ACTION_LAYER_NAME)
    end
    PushActionLayerByName(EsoDoom.ACTION_LAYER_NAME)
end

function EsoDoom.RemoveWindowActionLayer()
    if IsActionLayerActiveByName(EsoDoom.ACTION_LAYER_NAME) then
        RemoveActionLayerByName(EsoDoom.ACTION_LAYER_NAME)
    end
end

function EsoDoom.RegisterWindowActionLayerSceneCallback()
    if EsoDoom.windowActionLayerSceneCallbackRegistered then
        return
    end
    SCENE_MANAGER:RegisterCallback("SceneStateChanged", function(_, _, newState)
        if newState == SCENE_SHOWN and EsoDoom.windowControl and not EsoDoom.windowControl:IsControlHidden() then
            EsoDoom.PushWindowActionLayer()
        end
    end)
    EsoDoom.windowActionLayerSceneCallbackRegistered = true
end

function EsoDoom.ShowWindow()
    if EsoDoom.windowControl == nil then
        EsoDoom.CreateWindowControls()
    end
    EsoDoom.RegisterWindow()
    EsoDoom.RegisterWindowActionLayerSceneCallback()
    if EsoDoom.windowControl:IsControlHidden() then
        SCENE_MANAGER:ShowTopLevel(EsoDoom.windowControl)
    end
    EsoDoom.PushWindowActionLayer()
    EsoDoom.windowControl:SetHandler("OnKeyDown", function(_, keyCode)
        local keyHandled = EsoDoom.OnDoomKeyDown(keyCode)
        if EsoDoom.keyboardProbeActive then
            EsoDoom.SetStatusText("Key down: " .. tostring(keyCode))
        end
        return keyHandled
    end)
    EsoDoom.windowControl:SetHandler("OnKeyUp", function(_, keyCode)
        return EsoDoom.OnDoomKeyUp(keyCode)
    end)
end

function EsoDoom.HideWindow()
    EsoDoom.RemoveWindowActionLayer()
    if EsoDoom.windowControl and not EsoDoom.windowControl:IsControlHidden() then
        SCENE_MANAGER:HideTopLevel(EsoDoom.windowControl)
    end
end
