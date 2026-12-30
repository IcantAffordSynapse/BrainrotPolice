-- +1 mog evolution
-- written by vgiamp
-- trans rights are human rights bitch
-- also this code is so ass lol, first time working on a serious script

return function(section, data)
    local elements = loadstring(game:HttpGet(getgitpath("src").."elements.lua"))()
    local env = getgenv()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    env.AutoClickPower = false
    env.AutoMogEvo = false

    local setdata = data and data[tostring(game.PlaceId)] or {}
    setdata.autoclickpower = setdata.autoclickpower or false
    setdata.automogevo = setdata.automogevo or false
    if data then
        data[tostring(game.PlaceId)] = setdata
        if writefile then
            pcall(function()
                writefile("BrainrotPolice/Config.json", game:GetService("HttpService"):JSONEncode(data))
            end)
        end
    end

    local CLICK_DELAY = 0.045
    local MOG_DELAY = 0.045

    local clickLoopId = 0
    local mogLoopId = 0

    elements:Toggle("Auto Tap power", section, setdata.autoclickpower, function(v)
        env.AutoClickPower = (v == true)
        pcall(function()
            if type(env.setconfig) == "function" then
                env.setconfig("autoclickpower", env.AutoClickPower)
            end
        end)

        clickLoopId += 1
        if not env.AutoClickPower then return end

        local currentId = clickLoopId
        task.spawn(function()
            while env.AutoClickPower and clickLoopId == currentId do
                local powerRemotes = ReplicatedStorage:FindFirstChild("PowerRemotes")
                local clickPower = powerRemotes and powerRemotes:FindFirstChild("ClickPower")
                if clickPower then
                    clickPower:FireServer()
                end
                task.wait(CLICK_DELAY)
            end
        end)
    end)

    -- // imma be fr with you this toggle works like ass, cant find a way to make it actually good
	elements:Toggle("Auto Tap Mog Battle", section, setdata.automogevo, function(v)
        env.AutoMogEvo = (v == true)
        pcall(function()
            if type(env.setconfig) == "function" then
                env.setconfig("automogevo", env.AutoMogEvo)
            end
        end)

        mogLoopId += 1
        if not env.AutoMogEvo then return end

        local currentId = mogLoopId
        task.spawn(function()
            while env.AutoMogEvo and mogLoopId == currentId do
                local packet = ReplicatedStorage:FindFirstChild("Packet")
                local event = packet and packet:FindFirstChild("RemoteEvent")
                if event then
                    event:FireServer(buffer.fromstring("\x05"))
                end
                task.wait(MOG_DELAY)
            end
        end)
    end)
end