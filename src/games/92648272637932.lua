-- +1 mog evolution
-- written by vgiamp
-- trans rights are human rights bitch
-- also this code is so ass lol, first time working on a serious script

return function(section, data)
    local elements = loadstring(game:HttpGet(getgitpath("src").."elements.lua"))()
    local env = getgenv()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")

    env.AutoClickPower = false

    local setdata = data and data[tostring(game.PlaceId)] or {}
    setdata.autoclickpower = setdata.autoclickpower or false
    if data then
        data[tostring(game.PlaceId)] = setdata
        if writefile then
            pcall(function()
                writefile("BrainrotPolice/Config.json", game:GetService("HttpService"):JSONEncode(data))
            end)
        end
    end

    local loopId = 0

    elements:Toggle("Auto Tap", section, setdata.autoclickpower, function(v)
        env.AutoClickPower = (v == true)
        pcall(function()
            if type(env.setconfig) == "function" then
                env.setconfig("autoclickpower", env.AutoClickPower)
            end
        end)

        loopId += 1
        if not env.AutoClickPower then return end

        local currentId = loopId
        task.spawn(function()
            while env.AutoClickPower and loopId == currentId do
                local powerRemotes = ReplicatedStorage:FindFirstChild("PowerRemotes")
                local clickPower = powerRemotes and powerRemotes:FindFirstChild("ClickPower")
                if clickPower then
                    clickPower:FireServer()
                end
                task.wait(0.045)
            end
        end)
    end)
end