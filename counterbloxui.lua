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
    bombs_esp = tabs.items:AddLeftGroupbox("Bombs ESP");
    weapons_esp = tabs.items:AddRightGroupbox("Weapons ESP");
    grenades_esp = tabs.items:AddLeftGroupbox("Grenades ESP");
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
    chams_enabled = groupboxes.players_esp
        :AddToggle({
            Default = false;
            Text = "Chams ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Players] Enabled Chams ESP" or "[Players] Disabled Chams ESP", 1)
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
            Default = true;
            Text = "Midair Grenade ESP";
        })
        :OnChanged(function(value)
            lib_ui:Notify(value and "[Midair] Enabled Midair Grenade ESP" or "[Midair] Disabled Midair Grenade ESP", 1)
        end);
    
    color = groupboxes.midair_grenades_esp:AddColorPicker({
        Default = { 255, 128, 0 };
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