
config = _G.counterblox_config or {
    urls = {
        DXLibUI = "https://raw.githubusercontent.com/B0NBunny/DXLibUI/refs/heads/main/main.lua";
    };
    settings = {
        menu_toggle_keybind = "[F2]";
        esp_enabled = true;
    };
    items = {
        bombs_enabled = true;
        bombs_color = { 255, 255, 0 };
        weapons_enabled = true;
        weapons_color = { 0, 255, 255 };
        weapons_show_ammo = true;
        grenades_enabled = true;
        grenades_color = { 255, 0, 255 };
        smoke_radius_enabled = true;
        smoke_radius_color = { 0, 255, 0 };
        molotov_radius_enabled = true;
        molotov_radius_color = { 255, 165, 0 };
        midair_grenades_enabled = true;
        midair_grenades_color = { 255, 128, 0 };
    };
    players = {
        chinahat_enabled = false;
        chinahat_rainbow = true;
        chinahat_color = { 255, 0, 0 };
        chams_enabled = false;
        chams_enemy_color = { 255, 0, 0 };
        chams_team_color = { 0, 255, 0 };
        teamcheck_enabled = true;
    };
}

if _G.counterblox_config == nil then
    _G.counterblox_config = config
    config = _G.counterblox_config
end

lib_ui = loadstring(dx9.Get(config.urls.DXLibUI))()

interface = lib_ui:CreateWindow({
    Title = "Counterblox ESP | dx9ware | By kure | @anticurve";
    Size = { 450, 400 };
    Resizable = true;
    ToggleKey = config.settings.menu_toggle_keybind;
    FooterToggle = true;
    FooterRGB = true;
    FontColor = { 255, 255, 255 };
    MainColor = { 35, 35, 35 };
    BackgroundColor = { 25, 25, 25 };
    AccentColor = { 0, 122, 255 };
    OutlineColor = { 60, 60, 60 };
})

tabs = {
    settings = interface:AddTab("Settings");
    players = interface:AddTab("Players");
    items = interface:AddTab("Items");
}

groupboxes = {
    esp_settings = tabs.settings:AddLeftGroupbox("ESP Settings");
    players_esp = tabs.players:AddLeftGroupbox("Players ESP");
    bombs_esp = tabs.items:AddLeftGroupbox("Bomb ESP");
    weapons_esp = tabs.items:AddRightGroupbox("Weapons ESP");
    grenades_esp = tabs.items:AddLeftGroupbox("Dropped Grenades ESP");
    midair_grenades_esp = tabs.items:AddRightGroupbox("Midair Grenades ESP");
    grenade_radius_esp = tabs.items:AddLeftGroupbox("Grenade Radius ESP");
}

esp_settings = {
    enabled = groupboxes.esp_settings
        :AddToggle({
            Default = config.settings.esp_enabled;
            Text = "ESP Enabled";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Settings] Enabled Global ESP" or "[Settings] Disabled Global ESP", 1)
            config.settings.esp_enabled = value
        end);
}

players = {
    chinahat_enabled = groupboxes.players_esp
        :AddToggle({
            Default = config.players.chinahat_enabled;
            Text = "Chinahat ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Players] Enabled Chinahat ESP" or "[Players] Disabled Chinahat ESP", 1)
            config.players.chinahat_enabled = value
        end);
    
    chinahat_rainbow = groupboxes.players_esp
        :AddToggle({
            Default = config.players.chinahat_rainbow;
            Text = "Rainbow Chinahat";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Players] Enabled Rainbow Chinahat" or "[Players] Disabled Rainbow Chinahat", 1)
            config.players.chinahat_rainbow = value
        end);
    
    chinahat_color = groupboxes.players_esp:AddColorPicker({
        Default = config.players.chinahat_color;
        Text = "Chinahat Color";
    });
    
    chams_enabled = groupboxes.players_esp
        :AddToggle({
            Default = config.players.chams_enabled;
            Text = "Chams ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Players] Enabled Chams ESP" or "[Players] Disabled Chams ESP", 1)
            config.players.chams_enabled = value
        end);
    
    chams_enemy_color = groupboxes.players_esp:AddColorPicker({
        Default = config.players.chams_enemy_color;
        Text = "Enemy Chams Color";
    });
    
    chams_team_color = groupboxes.players_esp:AddColorPicker({
        Default = config.players.chams_team_color;
        Text = "Team Chams Color";
    });
    
    teamcheck_enabled = groupboxes.players_esp
        :AddToggle({
            Default = config.players.teamcheck_enabled;
            Text = "Team Check (Enemy Only)";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Players] Showing enemies only" or "[Players] Showing all players", 1)
            config.players.teamcheck_enabled = value
        end);
}

bombs = {
    enabled = groupboxes.bombs_esp
        :AddToggle({
            Default = config.items.bombs_enabled;
            Text = "Bomb ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Bombs] Enabled Bomb ESP" or "[Bombs] Disabled Bomb ESP", 1)
            config.items.bombs_enabled = value
        end);
    
    color = groupboxes.bombs_esp:AddColorPicker({
        Default = config.items.bombs_color;
        Text = "Bomb Color";
    });
}

weapons = {
    enabled = groupboxes.weapons_esp
        :AddToggle({
            Default = config.items.weapons_enabled;
            Text = "Weapon ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Weapons] Enabled Weapon ESP" or "[Weapons] Disabled Weapon ESP", 1)
            config.items.weapons_enabled = value
        end);
    
    show_ammo = groupboxes.weapons_esp
        :AddToggle({
            Default = config.items.weapons_show_ammo;
            Text = "Show Ammo";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Weapons] Enabled Ammo Display" or "[Weapons] Disabled Ammo Display", 1)
            config.items.weapons_show_ammo = value
        end);
    
    color = groupboxes.weapons_esp:AddColorPicker({
        Default = config.items.weapons_color;
        Text = "Weapon Color";
    });
}

grenades = {
    enabled = groupboxes.grenades_esp
        :AddToggle({
            Default = config.items.grenades_enabled;
            Text = "Grenade ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Grenades] Enabled Grenade ESP" or "[Grenades] Disabled Grenade ESP", 1)
            config.items.grenades_enabled = value
        end);
    
    color = groupboxes.grenades_esp:AddColorPicker({
        Default = config.items.grenades_color;
        Text = "Grenade Color";
    });
}

midair_grenades = {
    enabled = groupboxes.midair_grenades_esp
        :AddToggle({
            Default = config.items.midair_grenades_enabled;
            Text = "Midair Grenade ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Midair] Enabled Midair Grenade ESP" or "[Midair] Disabled Midair Grenade ESP", 1)
            config.items.midair_grenades_enabled = value
        end);
    
    color = groupboxes.midair_grenades_esp:AddColorPicker({
        Default = config.items.midair_grenades_color;
        Text = "Midair Color";
    });
}

grenade_radius = {
    smoke_enabled = groupboxes.grenade_radius_esp
        :AddToggle({
            Default = config.items.smoke_radius_enabled;
            Text = "Smoke Radius";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Radius] Enabled Smoke Radius" or "[Radius] Disabled Smoke Radius", 1)
            config.items.smoke_radius_enabled = value
        end);
    
    molotov_enabled = groupboxes.grenade_radius_esp
        :AddToggle({
            Default = config.items.molotov_radius_enabled;
            Text = "Molotov Radius";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Radius] Enabled Molotov Radius" or "[Radius] Disabled Molotov Radius", 1)
            config.items.molotov_radius_enabled = value
        end);
    
    smoke_color = groupboxes.grenade_radius_esp:AddColorPicker({
        Default = config.items.smoke_radius_color;
        Text = "Smoke Color";
    });
    
    molotov_color = groupboxes.grenade_radius_esp:AddColorPicker({
        Default = config.items.molotov_radius_color;
        Text = "Molotov Color";
    });
}


local rainbowColors = {
    {255, 0, 0},
    {255, 127, 0},
    {255, 255, 0},
    {0, 255, 0},
    {0, 0, 255},
    {75, 0, 130},
    {148, 0, 211}
}

if _G.transitionTime == nil then
    _G.transitionTime = 0
end

if _G.colorIndex == nil then
    _G.colorIndex = 1
end

if _G.frameCounter == nil then
    _G.frameCounter = 0
end

local function lerp(a, b, t)
    return a + (b - a) * t
end

local function getSmoothRainbowColor()
    local totalColors = #rainbowColors
    local startColor = rainbowColors[_G.colorIndex]
    local endColor = rainbowColors[(_G.colorIndex % totalColors) + 1]

    local r = lerp(startColor[1], endColor[1], _G.transitionTime)
    local g = lerp(startColor[2], endColor[2], _G.transitionTime)
    local b = lerp(startColor[3], endColor[3], _G.transitionTime)

    return {r, g, b}
end

local function getScaleFromDistance(targetPos, localPos)
    if not localPos or not targetPos then 
        return 1.0 
    end
    
    local dx = targetPos.x - localPos.x
    local dy = targetPos.y - localPos.y
    local dz = targetPos.z - localPos.z
    local distance = math.sqrt(dx*dx + dy*dy + dz*dz)
    
    local baseDistance = 50 
    local scale = math.max(0.3, math.min(2.0, baseDistance / distance))
    
    return scale
end

local function getScaleFromScreen(headPos)
    local screenPos = dx9.WorldToScreen({headPos.x, headPos.y, headPos.z})
    if not screenPos then return 1.0 end
    
    local screenWidth = dx9.size().width
    local screenHeight = dx9.size().height
    
    local centerX = screenWidth / 2
    local centerY = screenHeight / 2
    local distFromCenter = math.sqrt((screenPos.x - centerX)^2 + (screenPos.y - centerY)^2)
    local maxDist = math.sqrt(centerX^2 + centerY^2)
    
    local scale = math.max(0.4, math.min(1.5, 1.0 - (distFromCenter / maxDist) * 0.6))
    
    return scale
end


local function addVec(v1, v2)
    return {x = v1.x + v2.x, y = v1.y + v2.y, z = v1.z + v2.z}
end

local function scaleVec(v, scale)
    return {x = v.x * scale, y = v.y * scale, z = v.z * scale}
end

local function Draw3DBox(position, cframe, size, color)
    local halfSize = {x = size.x / 2, y = size.y / 2, z = size.z / 2}
    local corners = {}
    
   
    for dx = -1, 1, 2 do
        for dy = -1, 1, 2 do
            for dz = -1, 1, 2 do
                local offset = addVec(
                    addVec(
                        scaleVec(cframe.RightVector, dx * halfSize.x),
                        scaleVec(cframe.UpVector, dy * halfSize.y)
                    ),
                    scaleVec(cframe.LookVector, dz * halfSize.z)
                )
                local worldPoint = addVec(position, offset)
                table.insert(corners, worldPoint)
            end
        end
    end
    
    
    local screenPoints = {}
    local allVisible = true
    for i, world in ipairs(corners) do
        local screenPos = dx9.WorldToScreen({world.x, world.y, world.z})
        if screenPos then
            screenPoints[i] = {x = screenPos.x, y = screenPos.y}
        else
            allVisible = false
            break
        end
    end
    
    
    if allVisible then
        
        local edges = {
            {1,2},{2,4},{4,3},{3,1}, 
            {5,6},{6,8},{8,7},{7,5}, 
            {1,5},{2,6},{3,7},{4,8}  
        }
        
        
        for _, edge in ipairs(edges) do
            local a, b = screenPoints[edge[1]], screenPoints[edge[2]]
            if a and b then
                dx9.DrawLine({a.x, a.y}, {b.x, b.y}, color)
            end
        end
    end
end


local partSizes = {
    ["Head"] = {x = 1.1, y = 1.1, z = 1.1},  
    ["Torso"] = {x = 2, y = 2, z = 1},
    ["Left Arm"] = {x = 1, y = 2, z = 1},
    ["Right Arm"] = {x = 1, y = 2, z = 1},
    ["Left Leg"] = {x = 1, y = 3, z = 1},  
    ["Right Leg"] = {x = 1, y = 3, z = 1}, 
    
    ["UpperTorso"] = {x = 2, y = 2, z = 1},
    ["LeftUpperArm"] = {x = 1, y = 2, z = 1},
    ["RightUpperArm"] = {x = 1, y = 2, z = 1},
    ["LeftUpperLeg"] = {x = 1, y = 3, z = 1},  
    ["RightUpperLeg"] = {x = 1, y = 3, z = 1}  
}

if _G.ChamsESP == nil then
    _G.ChamsESP = function()
        if not esp_settings.enabled.Value or not players.chams_enabled.Value then
            return
        end
        
        local DataModel = dx9.GetDatamodel()
        if not DataModel then return end
        
        local Players = dx9.FindFirstChild(DataModel, 'Players')
        if not Players then return end
        
        local playerInstances = dx9.GetChildren(Players)
        
        
        local localPlayer = dx9.get_localplayer()
        local localPos = localPlayer and localPlayer.Position or nil
        
        
        local localTeam = nil
        local localPlayerInstance = nil
        
        if localPos then
            for _, p in next, playerInstances do
                local char = dx9.GetCharacter(p)
                if char then
                    local humanoidRootPart = dx9.FindFirstChild(char, "HumanoidRootPart")
                    if humanoidRootPart then
                        local pos = dx9.GetPosition(humanoidRootPart)
                        if pos then
                            local dist = math.sqrt((pos.x - localPos.x)^2 + (pos.y - localPos.y)^2 + (pos.z - localPos.z)^2)
                            if dist < 2 then
                                localTeam = dx9.GetTeam(p)
                                localPlayerInstance = p
                                break
                            end
                        end
                    end
                end
            end
        end
        
        
        for _, playerInstance in next, playerInstances do
            local shouldDraw = true
            local isTeammate = false
            
            
            if playerInstance == localPlayerInstance then
                shouldDraw = false
            end
            
            
            if shouldDraw and localTeam then
                local playerTeam = dx9.GetTeam(playerInstance)
                if playerTeam and playerTeam == localTeam then
                    isTeammate = true
                    
                    if players.teamcheck_enabled.Value then
                        shouldDraw = false
                    end
                end
            end
            
            if shouldDraw then
                local character = dx9.GetCharacter(playerInstance)
                
                if character then
                    
                    local chamsColor = isTeammate and players.chams_team_color.Value or players.chams_enemy_color.Value
                    
                    
                    local parts = dx9.GetChildren(character)
                    
                    for _, part in next, parts do
                        local partType = dx9.GetType(part)
                        local partName = dx9.GetName(part)
                        
                        
                        if (partType == "Part" or partType == "MeshPart") and partSizes[partName] then
                            local position = dx9.GetPosition(part)
                            local cframe = dx9.GetCFrame(part)
                            
                            if position and cframe then
                                Draw3DBox(position, cframe, partSizes[partName], chamsColor)
                            end
                        end
                    end
                end
            end
        end
    end
end

if _G.ChinahatESP == nil then
    _G.ChinahatESP = function()
        if not esp_settings.enabled.Value or not players.chinahat_enabled.Value then
            return
        end
        
        local DataModel = dx9.GetDatamodel()
        if not DataModel then return end
        
        local Players = dx9.FindFirstChild(DataModel, 'Players')
        if not Players then return end
        
        local playerInstances = dx9.GetChildren(Players)
        
        
        local localPlayer = dx9.get_localplayer()
        local localPos = localPlayer and localPlayer.Position or nil
        
        
        local localTeam = nil
        local localPlayerInstance = nil
        
        if localPos then
            for _, p in next, playerInstances do
                local char = dx9.GetCharacter(p)
                if char then
                    local humanoidRootPart = dx9.FindFirstChild(char, "HumanoidRootPart")
                    if humanoidRootPart then
                        local pos = dx9.GetPosition(humanoidRootPart)
                        if pos then
                            local dist = math.sqrt((pos.x - localPos.x)^2 + (pos.y - localPos.y)^2 + (pos.z - localPos.z)^2)
                            if dist < 2 then
                                localTeam = dx9.GetTeam(p)
                                localPlayerInstance = p
                                break
                            end
                        end
                    end
                end
            end
        end
        
        
        for _, playerInstance in next, playerInstances do
            local shouldDraw = true
            
            
            if playerInstance == localPlayerInstance then
                shouldDraw = false
            end
            
            
            if shouldDraw and players.teamcheck_enabled.Value and localTeam then
                local playerTeam = dx9.GetTeam(playerInstance)
                if playerTeam and playerTeam == localTeam then
                    shouldDraw = false 
                end
            end
            
            if shouldDraw then
                local character = dx9.GetCharacter(playerInstance)
                
                if character then
                    local head = dx9.FindFirstChild(character, 'Head')
                    
                    if head then
                        local headPosition = dx9.GetPosition(head)
                        
                        if headPosition then
                            local screenPosition = dx9.WorldToScreen({headPosition.x, headPosition.y + 0.85, headPosition.z})
                            
                            if screenPosition then
                                
                                local currentColor
                                if players.chinahat_rainbow.Value then
                                    currentColor = getSmoothRainbowColor()
                                else
                                    currentColor = players.chinahat_color.Value
                                end
                                
                                
                                local scale
                                if localPos then
                                    scale = getScaleFromDistance(headPosition, localPos)
                                else
                                    scale = getScaleFromScreen(headPosition)
                                end
                                
                                
                                local baseSize = 35
                                local coneHeight = baseSize * 0.7 * scale
                                local radius = baseSize * 0.9 * scale
                                
                                local segments = 16
                                local baseCircle = {}
                                
                                
                                for i = 0, segments do
                                    local angle = (2 * math.pi / segments) * i
                                    local x = screenPosition.x + radius * math.cos(angle)
                                    local y = screenPosition.y + radius * math.sin(angle) * 0.5
                                    table.insert(baseCircle, {x, y})
                                end
                                
                                local topPoint = {screenPosition.x, screenPosition.y - coneHeight}
                                
                                
                                for i = 1, #baseCircle - 1 do
                                    dx9.DrawLine(baseCircle[i], baseCircle[i + 1], currentColor)
                                end
                                dx9.DrawLine(baseCircle[#baseCircle], baseCircle[1], currentColor)
                                
                                
                                for i = 1, #baseCircle do
                                    dx9.DrawLine(baseCircle[i], topPoint, currentColor)
                                end
                                
                                
                                local extraLines = 20
                                for i = 0, extraLines - 1 do
                                    local angle = (2 * math.pi / extraLines) * i
                                    local x = screenPosition.x + radius * math.cos(angle)
                                    local y = screenPosition.y + radius * math.sin(angle) * 0.5
                                    dx9.DrawLine({x, y}, topPoint, currentColor)
                                end
                            end
                        end
                    end
                end
            end
        end
        
        
        if players.chinahat_rainbow.Value then
            _G.frameCounter = _G.frameCounter + 1
            
            if _G.frameCounter % 3 == 0 then
                _G.transitionTime = _G.transitionTime + 0.05
                
                if _G.transitionTime >= 1 then
                    _G.transitionTime = 0
                    _G.colorIndex = _G.colorIndex + 1
                    if _G.colorIndex > #rainbowColors then
                        _G.colorIndex = 1
                    end
                end
            end
        end
    end
end

if _G.WeaponESP == nil then
    _G.WeaponESP = function()
        if not esp_settings.enabled.Value or not weapons.enabled.Value then
            return
        end
        
        local datamodel = dx9.GetDatamodel()
        if not datamodel then return end
        
        local workspace = dx9.FindFirstChild(datamodel, "Workspace")
        if not workspace then return end
        
        local debris = dx9.FindFirstChild(workspace, "Debris")
        if not debris then return end
        
        local weapon_color = weapons.color.Value
        local debris_items = dx9.GetChildren(debris)
        
        for _, item in next, debris_items do
            local ammo = dx9.FindFirstChild(item, "Ammo")
            local stored_ammo = dx9.FindFirstChild(item, "StoredAmmo")
            local mag = dx9.FindFirstChild(item, "Mag")
            
            if ammo and stored_ammo and mag then
                local weapon_name = dx9.GetName(item)
                
                if weapon_name == "AK47" or weapon_name == "M4A1" or weapon_name == "M4A4" or weapon_name == "AWP" or weapon_name == "DesertEagle" or weapon_name == "Scout" or weapon_name == "SG" or weapon_name == "M249" then
                    local position = dx9.GetPosition(mag)
                    if position then
                        local world_to_screen = dx9.WorldToScreen({ position.x, position.y, position.z })
                        if world_to_screen then
                            local display_text = weapon_name
                            
                            if weapons.show_ammo.Value then
                                local current_ammo = dx9.GetIntValue(ammo)
                                display_text = weapon_name .. " [" .. tostring(current_ammo) .. "]"
                            end
                            
                            dx9.DrawString(
                                { world_to_screen.x - (dx9.CalcTextWidth(display_text) / 2), world_to_screen.y },
                                weapon_color,
                                display_text
                            )
                        end
                    end
                end
            end
        end
    end
end

if _G.GrenadeESP == nil then
    _G.GrenadeESP = function()
        if not esp_settings.enabled.Value or not grenades.enabled.Value then
            return
        end
        
        local datamodel = dx9.GetDatamodel()
        if not datamodel then return end
        
        local workspace = dx9.FindFirstChild(datamodel, "Workspace")
        if not workspace then return end
        
        local debris = dx9.FindFirstChild(workspace, "Debris")
        if not debris then return end
        
        local grenade_color = grenades.color.Value
        local debris_items = dx9.GetChildren(debris)
        
        for _, item in next, debris_items do
            if dx9.GetType(item) == "MeshPart" then
                local item_name = dx9.GetName(item)
                
                if item_name == "Smoke Grenade" or item_name == "HE Grenade" or item_name == "Flashbang" or item_name == "Molotov" then
                    local position = dx9.GetPosition(item)
                    if position then
                        local world_to_screen = dx9.WorldToScreen({ position.x, position.y, position.z })
                        if world_to_screen then
                            dx9.DrawString(
                                { world_to_screen.x - (dx9.CalcTextWidth(item_name) / 2), world_to_screen.y },
                                grenade_color,
                                item_name
                            )
                        end
                    end
                end
            end
        end
    end
end

if _G.MidairGrenadeESP == nil then
    _G.MidairGrenadeESP = function()
        if not esp_settings.enabled.Value or not midair_grenades.enabled.Value then
            return
        end
        
        local datamodel = dx9.GetDatamodel()
        if not datamodel then return end
        
        local workspace = dx9.FindFirstChild(datamodel, "Workspace")
        if not workspace then return end
        
        local debris = dx9.FindFirstChild(workspace, "Debris")
        if not debris then return end
        
        local midair_color = midair_grenades.color.Value
        local debris_items = dx9.GetChildren(debris)
        
        for _, item in next, debris_items do
            local item_name = dx9.GetName(item)
            local item_type = dx9.GetType(item)
            
            if item_type == "MeshPart" and item_name == "Model" then
                local position = dx9.GetPosition(item)
                if position then
                    local world_to_screen = dx9.WorldToScreen({ position.x, position.y, position.z })
                    if world_to_screen then
                        dx9.DrawString(
                            { world_to_screen.x - (dx9.CalcTextWidth("GRENADE") / 2), world_to_screen.y },
                            midair_color,
                            "GRENADE"
                        )
                        
                        dx9.DrawCircle(
                            { world_to_screen.x, world_to_screen.y },
                            midair_color,
                            8
                        )
                    end
                end
            end
        end
    end
end

if _G.SmokeRadiusESP == nil then
    _G.SmokeRadiusESP = function()
        if not esp_settings.enabled.Value or not grenade_radius.smoke_enabled.Value then
            return
        end
        
        local datamodel = dx9.GetDatamodel()
        if not datamodel then return end
        
        local workspace = dx9.FindFirstChild(datamodel, "Workspace")
        if not workspace then return end
        
        local ray_ignore = dx9.FindFirstChild(workspace, "Ray_Ignore")
        if not ray_ignore then return end
        
        local smokes_folder = dx9.FindFirstChild(ray_ignore, "Smokes")
        if not smokes_folder then return end
        
        local smoke_color = grenade_radius.smoke_color.Value
        local smoke_items = dx9.GetChildren(smokes_folder)
        
        for _, smoke in next, smoke_items do
            local smoke_name = dx9.GetName(smoke)
            if smoke_name == "Smoke" then
                local position = dx9.GetPosition(smoke)
                if position then
                    local ground_y = position.y - 0.5
                    local world_radius = 10.5 
                    local segments = 36 
                    local circle_points = {}
                    
                    for i = 0, segments do
                        local angle = (2 * math.pi / segments) * i
                        local world_x = position.x + world_radius * math.cos(angle)
                        local world_z = position.z + world_radius * math.sin(angle)
                        local world_point = {x = world_x, y = ground_y, z = world_z}
                        
                        local screen_point = dx9.WorldToScreen({world_point.x, world_point.y, world_point.z})
                        if screen_point then
                            table.insert(circle_points, {screen_point.x, screen_point.y})
                        end
                    end
                    
                    for i = 1, #circle_points do
                        local next_i = (i % #circle_points) + 1
                        if circle_points[i] and circle_points[next_i] then
                            dx9.DrawLine(circle_points[i], circle_points[next_i], smoke_color)
                        end
                    end
                    
                    local center_screen = dx9.WorldToScreen({position.x, position.y, position.z})
                    if center_screen then
                        dx9.DrawString(
                            { center_screen.x - (dx9.CalcTextWidth("SMOKE") / 2), center_screen.y - 20 },
                            smoke_color,
                            "SMOKE"
                        )
                    end
                end
            end
        end
    end
end

if _G.MolotovRadiusESP == nil then
    _G.MolotovRadiusESP = function()
        if not esp_settings.enabled.Value or not grenade_radius.molotov_enabled.Value then
            return
        end
        
        local datamodel = dx9.GetDatamodel()
        if not datamodel then return end
        
        local workspace = dx9.FindFirstChild(datamodel, "Workspace")
        if not workspace then return end
        
        local ray_ignore = dx9.FindFirstChild(workspace, "Ray_Ignore")
        if not ray_ignore then return end
        
        local fires_folder = dx9.FindFirstChild(ray_ignore, "Fires")
        if not fires_folder then return end
        
        local molotov_color = grenade_radius.molotov_color.Value
        local fire_items = dx9.GetChildren(fires_folder)
        
        for _, fire in next, fire_items do
            local fire_name = dx9.GetName(fire)
            if fire_name == "Fire" then
                local position = dx9.GetPosition(fire)
                if position then
                    local ground_y = position.y - 0.5
                    local half_size = 12.0 
                    
                    local corners = {
                        {x = position.x - half_size, y = ground_y, z = position.z - half_size}, 
                        {x = position.x + half_size, y = ground_y, z = position.z - half_size}, 
                        {x = position.x + half_size, y = ground_y, z = position.z + half_size}, 
                        {x = position.x - half_size, y = ground_y, z = position.z + half_size}
                    }
                    
                    local screen_corners = {}
                    for i, corner in ipairs(corners) do
                        local screen_point = dx9.WorldToScreen({corner.x, corner.y, corner.z})
                        if screen_point then
                            screen_corners[i] = {screen_point.x, screen_point.y}
                        end
                    end
                    
                    if #screen_corners == 4 then
                        dx9.DrawLine(screen_corners[1], screen_corners[2], molotov_color)
                        dx9.DrawLine(screen_corners[2], screen_corners[3], molotov_color)
                        dx9.DrawLine(screen_corners[3], screen_corners[4], molotov_color)
                        dx9.DrawLine(screen_corners[4], screen_corners[1], molotov_color)
                    end
                    
                    local center_screen = dx9.WorldToScreen({position.x, position.y, position.z})
                    if center_screen then
                        dx9.DrawString(
                            { center_screen.x - (dx9.CalcTextWidth("MOLOTOV") / 2), center_screen.y - 20 },
                            molotov_color,
                            "MOLOTOV"
                        )
                    end
                end
            end
        end
    end
end

if _G.BombESP == nil then
    _G.BombESP = function()
        if not esp_settings.enabled.Value or not bombs.enabled.Value then
            return
        end
        
        local datamodel = dx9.GetDatamodel()
        if not datamodel then return end
        
        local workspace = dx9.FindFirstChild(datamodel, "Workspace")
        if not workspace then return end
        
        local debris = dx9.FindFirstChild(workspace, "Debris")
        
        local planted_c4 = dx9.FindFirstChild(workspace, "C4")
        local dropped_c4 = debris and dx9.FindFirstChild(debris, "C4") or nil
        
        local bomb_color = bombs.color.Value
        
        if dropped_c4 and dropped_c4 ~= 0 then
            local name = "C4"
            local position = dx9.GetPosition(dropped_c4)
            if position then
                local world_to_screen = dx9.WorldToScreen({ position.x, position.y, position.z })
                if world_to_screen then
                    dx9.DrawString(
                        { world_to_screen.x - (dx9.CalcTextWidth(name) / 2), world_to_screen.y },
                        bomb_color,
                        name
                    )
                end
            end
        end
        
        if planted_c4 and planted_c4 ~= 0 then
            local name = "Planted C4"
            local handle = dx9.FindFirstChild(planted_c4, "Handle")
            
            if handle then
                local position = dx9.GetPosition(handle)
                if position then
                    local world_to_screen = dx9.WorldToScreen({ position.x, position.y, position.z })
                    if world_to_screen then
                        dx9.DrawString(
                            { world_to_screen.x - (dx9.CalcTextWidth(name) / 2), world_to_screen.y },
                            bomb_color,
                            name
                        )
                    end
                end
            end
        end
    end
end


if _G.ChamsESP then
    _G.ChamsESP()
end

if _G.ChinahatESP then
    _G.ChinahatESP()
end

if _G.BombESP then
    _G.BombESP()
end

if _G.WeaponESP then
    _G.WeaponESP()
end

if _G.GrenadeESP then
    _G.GrenadeESP()
end

if _G.MidairGrenadeESP then
    _G.MidairGrenadeESP()
end

if _G.SmokeRadiusESP then
    _G.SmokeRadiusESP()
end

if _G.MolotovRadiusESP then
    _G.MolotovRadiusESP()
end
