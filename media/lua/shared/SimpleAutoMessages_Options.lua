if not getSandboxOptions then return end

local function addSandboxOptions()
    local options = getSandboxOptions()
    if not options then return end

    -- addOption(name, default_value)
    options:addOption("AutoMsg_Enabled", true)
    
    -- addOption(name, default, min, max)
    options:addOption("AutoMsg_Interval", 10, 1, 1440)
    
    options:addOption("AutoMsg_Random", false)
    
    options:addOption("AutoMsg_List", "Bienvenido al servidor;Unete a nuestro Discord;Diviertete")
end

Events.OnGameBoot.Add(addSandboxOptions)
