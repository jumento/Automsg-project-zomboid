-- Solo ejecutar en el lado del servidor
if isClient() then return end

local lastTime = 0
local msgIndex = 1
local ticks = 0

local function processAutoMessages()
    -- Verificar si SandboxVars existe y si el mod está activado
    if not SandboxVars or not SandboxVars.AutoMsg_Enabled then return end
    
    local interval = SandboxVars.AutoMsg_Interval or 10
    local rawList = SandboxVars.AutoMsg_List
    
    if not rawList or rawList == "" then return end
    
    local currentTime = os.time()
    
    -- Inicializar tiempo en la primera ejecución
    if lastTime == 0 then
        lastTime = currentTime
        return
    end
    
    local diff = os.difftime(currentTime, lastTime)
    
    if diff >= (interval * 60) then -- Convertir minutos a segundos
        lastTime = currentTime
        
        -- Parsear mensajes separados por ;
        local messages = {}
        for msg in string.gmatch(rawList, "([^;]+)") do
            local trimmed = msg:match("^%s*(.-)%s*$") -- Eliminar espacios extra
            if trimmed and trimmed ~= "" then
                table.insert(messages, trimmed)
            end
        end
        
        if #messages == 0 then return end
        
        local textToSend = ""
        
        if SandboxVars.AutoMsg_Random then
            -- Aleatorio
            textToSend = messages[ZombRand(#messages) + 1]
        else
            -- Secuencial
            if msgIndex > #messages then msgIndex = 1 end
            textToSend = messages[msgIndex]
            msgIndex = msgIndex + 1
        end
        
        -- Enviar mensaje global (aparece como Server: mensaje)
        getTextSystem():transmitServerMessage(textToSend)
    end
end

-- Usamos OnTick para contar tiempo, pero chequeamos cada segundo para no sobrecargar
local function onTick()
    ticks = ticks + 1
    if ticks >= 60 then -- Aproximadamente cada segundo (suponiendo 60 FPS)
        ticks = 0
        processAutoMessages()
    end
end

Events.OnTick.Add(onTick)
