local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xqmt/juanitahaxx/refs/heads/main/library.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- EXAMPLE
do
    Window = Library:Window({ Name = "juanitahaxx free release" })
    local Watermark = Window:Watermark({ Name = "juanitahaxx" })
    local KeybindList = Window:KeybindList()

    do -- Window
        local CombatPage = Window:Page({ Name = "combat" })
        local MiscPage = Window:Page({ Name = "misc" })
        local VisualsPage = Window:Page({ Name = "visuals" })
        local PlayersPage = Window:Page({ Name = "players" })

        do -- Combat Page
            local LeftSection = CombatPage:Section({ Name = "Left", Side = 1 })
            local RightSection = CombatPage:Section({ Name = "Right", Side = 2 })

            do -- Section left
                local AutoParryToggle = LeftSection:Toggle({
                    Name = "Auto Parry",
                    Flag = "AutoParry",
                    Default = false,
                    Callback = function(v)
                        print("AutoParry:", v)
                    end
                })

                AutoParryToggle:Colorpicker({
                    Name = "Color 1",
                    Flag = "AutoParryColor1",
                    Default = Color3.fromRGB(255, 80, 80),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Color 1:", color, alpha)
                    end
                })

                AutoParryToggle:Colorpicker({
                    Name = "Color 2",
                    Flag = "AutoParryColor2",
                    Default = Color3.fromRGB(80, 255, 160),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Color 2:", color, alpha)
                    end
                })

                AutoParryToggle:Colorpicker({
                    Name = "Color 3",
                    Flag = "AutoParryColor3",
                    Default = Color3.fromRGB(120, 160, 255),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Color 3:", color, alpha)
                    end
                })

                AutoParryToggle:Keybind({
                    Name = "Auto Parry Bind",
                    Flag = "AutoParryKeybind",
                    Default = Enum.KeyCode.Q,
                    Mode = "Toggle",
                    Callback = function(state)
                        print("AutoParry Keybind:", state)
                    end
                })

                -- Toggle with Settings SubUI
                local AutoParrySub = AutoParryToggle:Settings({ Width = 220 })
                AutoParrySub:Toggle({
                    Name = "sub toggle",
                    Flag = "AutoParrySubToggle",
                    Default = false,
                    Callback = function(v)
                        print("AutoParry SubToggle:", v)
                    end
                })
                AutoParrySub:Slider({
                    Name = "sub slider",
                    Flag = "AutoParrySubSlider",
                    Min = 0,
                    Max = 100,
                    Default = 50,
                    Suffix = "%",
                    Callback = function(v)
                        print("AutoParry SubSlider:", v)
                    end
                })
                AutoParrySub:Colorpicker({
                    Name = "sub color",
                    Flag = "AutoParrySubColor",
                    Default = Color3.fromRGB(255, 100, 150),
                    Callback = function(c, a)
                        print("AutoParry SubColor:", c, a)
                    end
                })
                AutoParrySub:Textbox({
                    Name = "sub textbox",
                    Flag = "AutoParrySubTextbox",
                    Placeholder = "type...",
                    Callback = function(t)
                        print("AutoParry SubTextbox:", t)
                    end
                })
                AutoParrySub:Keybind({
                    Name = "sub keybind",
                    Flag = "AutoParrySubKeybind",
                    Default = Enum.KeyCode.E,
                    Mode = "Toggle",
                    Callback = function(s)
                        print("AutoParry SubKeybind:", s)
                    end
                })

                -- Risky Toggle + Settings SubUI
                local KillAuraToggle = LeftSection:Toggle({
                    Name = "Kill Aura",
                    Flag = "KillAura",
                    Default = false,
                    Callback = function(v)
                        print("KillAura (Risky):", v)
                    end
                })

                local KillAuraSub = KillAuraToggle:Settings({ Width = 220 })
                KillAuraSub:Toggle({
                    Name = "silent aim",
                    Flag = "KillAuraSilent",
                    Default = false,
                    Risky = true,
                    Callback = function(v)
                        print("KillAura Silent:", v)
                    end
                })
                KillAuraSub:Slider({
                    Name = "range",
                    Flag = "KillAuraRange",
                    Min = 1,
                    Max = 50,
                    Default = 15,
                    Suffix = " st",
                    Callback = function(v)
                        print("KillAura Range:", v)
                    end
                })

                LeftSection:Button({
                    Name = "Execute",
                    Risky = true,
                    Callback = function()
                        print("Clicked")
                        Library:Notification("Executed action", 3, Library.Theme.Accent)
                    end
                })

                LeftSection:Slider({
                    Name = "Walkspeed",
                    Flag = "walkspeed",
                    Min = 0,
                    Max = 100,
                    Default = 16,
                    Decimals = 1,
                    Suffix = "%",
                    Callback = function(value)
                        print("Walkspeed:", value)
                    end
                })

                LeftSection:Dropdown({
                    Name = "Target",
                    Flag = "target",
                    Items = { "Head", "Torso", "Random", "Foot" },
                    Default = "Head",
                    Multi = false,
                    Callback = function(value)
                        print("Target:", value)
                    end
                })

                LeftSection:MultiDropdown({
                    Name = "Hitboxes",
                    Flag = "hitboxes",
                    Items = { "Head", "Torso", "Left Arm", "Right Arm", "Legs" },
                    Default = { "Head", "Torso" },
                    Callback = function(values)
                        print("Hitboxes:", table.concat(values, ", "))
                    end
                })
            end

            do -- Right Section
                RightSection:Button({
                    Name = "post notif",
                    Callback = function()
                        Library:Notification(
                            "This is a notification",
                            5,
                            Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))
                        )
                    end
                })

                RightSection:Label({ Name = "default label" })

                RightSection:Label({ Name = "colorpicker" }):Colorpicker({
                    Name = "Colorpicker",
                    Flag = "color",
                    Default = Color3.fromRGB(255, 255, 255),
                    Alpha = 0,
                    Callback = function(value, alpha)
                        print("Colorpicker:", value, alpha)
                    end
                })

                RightSection:Label({ Name = "Keybind" }):Keybind({
                    Name = "Keybind",
                    Flag = "keybind",
                    Default = Enum.KeyCode.E,
                    Mode = "Toggle",
                    Callback = function(value)
                        print("Keybind 1:", value)
                    end
                })

                RightSection:Label({ Name = "second keybind" }):Keybind({
                    Name = "Keybind 2",
                    Flag = "keybind2",
                    Default = Enum.KeyCode.F,
                    Mode = "Hold",
                    Callback = function(value)
                        print("Keybind 2:", value)
                    end
                })

                RightSection:Label({ Name = "third keybind" }):Keybind({
                    Name = "Keybind 3",
                    Flag = "keybind3",
                    Default = Enum.KeyCode.R,
                    Mode = "Always",
                    Callback = function(value)
                        print("Keybind 3:", value)
                    end
                })

                RightSection:Textbox({
                    Name = "Textbox",
                    Flag = "textbox",
                    Default = "default",
                    Placeholder = "placeholder",
                    Numeric = false,
                    Finished = false,
                    Callback = function(value)
                        print("Textbox:", value)
                    end
                })
            end
        end

        do -- Misc Page
            local MovementSection = MiscPage:Section({ Name = "Movement", Side = 1 })
            local UtilitySection = MiscPage:Section({ Name = "Utility", Side = 2 })

            do -- Movement
                local SpeedToggle = MovementSection:Toggle({
                    Name = "Speed",
                    Flag = "MiscSpeed",
                    Default = false,
                    Risky = true,
                    Callback = function(v)
                        print("Speed (Risky):", v)
                    end
                })

                SpeedToggle:Keybind({
                    Name = "Speed Bind",
                    Flag = "MiscSpeedBind",
                    Default = Enum.KeyCode.V,
                    Mode = "Hold",
                    Callback = function(state)
                        print("Speed Bind:", state)
                    end
                })

                local SpeedSub = SpeedToggle:Settings({ Width = 220 })
                SpeedSub:Slider({
                    Name = "speed boost",
                    Flag = "MiscSpeedBoost",
                    Min = 1,
                    Max = 10,
                    Default = 2,
                    Suffix = "x",
                    Callback = function(v)
                        print("Speed Boost:", v)
                    end
                })
                SpeedSub:Toggle({
                    Name = "auto bhop",
                    Flag = "MiscSpeedBhop",
                    Default = false,
                    Callback = function(v)
                        print("Auto Bhop:", v)
                    end
                })

                MovementSection:Toggle({
                    Name = "Noclip",
                    Flag = "MiscNoclip",
                    Default = false,
                    Risky = true,
                    Callback = function(v)
                        print("Noclip (Risky):", v)
                    end
                })

                MovementSection:Slider({
                    Name = "Speed Multiplier",
                    Flag = "MiscSpeedValue",
                    Min = 1,
                    Max = 10,
                    Default = 1,
                    Decimals = 0.1,
                    Suffix = "x",
                    Callback = function(v)
                        print("Speed Multiplier:", v)
                    end
                })

                MovementSection:Slider({
                    Name = "Jump Power",
                    Flag = "MiscJumpPower",
                    Min = 0,
                    Max = 200,
                    Default = 50,
                    Decimals = 1,
                    Suffix = " st",
                    Callback = function(v)
                        print("Jump Power:", v)
                    end
                })

                MovementSection:MultiDropdown({
                    Name = "Misc Flags",
                    Flag = "MiscFlags",
                    Items = { "No Fall", "Auto Jump", "Strafe", "Bhop" },
                    Default = { "Auto Jump" },
                    Callback = function(values)
                        print("Misc Flags:", table.concat(values, ", "))
                    end
                })
            end

            do -- Utility
                UtilitySection:Textbox({
                    Name = "Custom Delay (ms)",
                    Flag = "MiscDelay",
                    Default = "50",
                    Placeholder = "numbers only...",
                    Numeric = true,
                    Finished = true,
                    Callback = function(value)
                        print("Custom Delay:", value)
                    end
                })

                local StatusLabel = UtilitySection:Label({ Name = "Status: Idle" })

                UtilitySection:Button({
                    Name = "Test Status Change",
                    Callback = function()
                        StatusLabel:SetText("Status: Updated at " .. os.date("%H:%M:%S"))
                        Library:Notification("Status updated", 2.5, Library.Theme.Accent)
                    end
                })

                UtilitySection:Dropdown({
                    Name = "Mode",
                    Flag = "MiscMode",
                    Items = { "Legit", "Semi", "Blatant" },
                    Default = "Legit",
                    Callback = function(value)
                        print("Misc Mode:", value)
                    end
                })

                local DynamicList = UtilitySection:List({
                    Flag = "MiscFeatureList",
                    Items = { "Auto Respawn", "Anti AFK", "Chat Logger", "FPS Boost" },
                    Default = "Anti AFK",
                    Multi = false,
                    Callback = function(value)
                        print("Selected Feature:", value)
                    end
                })

                UtilitySection:Button({
                    Name = "Refresh List Items",
                    Callback = function()
                        DynamicList:Refresh({ "Item A", "Item B", "Item C", "Item D" })
                        Library:Notification("List refreshed", 2, Library.Theme.Accent)
                    end
                })
            end
        end

        do -- Visuals Page
            local EspSection = VisualsPage:Section({ Name = "ESP", Side = 1 })
            local WorldSection = VisualsPage:Section({ Name = "World", Side = 2 })

            do -- ESP
                local BoxToggle = EspSection:Toggle({
                    Name = "Box",
                    Flag = "EspBox",
                    Default = false,
                    Callback = function(v)
                        print("Box ESP:", v)
                    end
                })

                BoxToggle:Colorpicker({
                    Name = "Box Color",
                    Flag = "EspBoxColor",
                    Default = Color3.fromRGB(176, 176, 209),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Box Color:", color, alpha)
                    end
                })

                local BoxSub = BoxToggle:Settings({ Width = 220 })
                BoxSub:Toggle({
                    Name = "filled",
                    Flag = "EspBoxFilled",
                    Default = false,
                    Callback = function(v)
                        print("Box Filled:", v)
                    end
                })
                BoxSub:Colorpicker({
                    Name = "fill color",
                    Flag = "EspBoxFillColor",
                    Default = Color3.fromRGB(255, 100, 150),
                    Callback = function(c, a)
                        print("Box Fill Color:", c, a)
                    end
                })
                BoxSub:Slider({
                    Name = "thickness",
                    Flag = "EspBoxThickness",
                    Min = 1,
                    Max = 5,
                    Default = 1,
                    Suffix = "px",
                    Callback = function(v)
                        print("Box Thickness:", v)
                    end
                })

                local NameToggle = EspSection:Toggle({
                    Name = "Names",
                    Flag = "EspNames",
                    Default = false,
                    Callback = function(v)
                        print("Names ESP:", v)
                    end
                })

                NameToggle:Colorpicker({
                    Name = "Name Color",
                    Flag = "EspNameColor",
                    Default = Color3.fromRGB(255, 255, 255),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Name Color:", color, alpha)
                    end
                })

                EspSection:MultiDropdown({
                    Name = "ESP Elements",
                    Flag = "EspElements",
                    Items = { "Box", "Name", "Distance", "Weapon", "Healthbar", "Tracers" },
                    Default = { "Box", "Name" },
                    Callback = function(values)
                        print("ESP Elements:", table.concat(values, ", "))
                    end
                })

                EspSection:Slider({
                    Name = "Max Distance",
                    Flag = "EspMaxDist",
                    Min = 100,
                    Max = 2000,
                    Default = 1000,
                    Decimals = 10,
                    Suffix = "m",
                    Callback = function(v)
                        print("Max Distance:", v)
                    end
                })
            end

            do -- World
                local AmbientToggle = WorldSection:Toggle({
                    Name = "Custom Ambient",
                    Flag = "WorldAmbient",
                    Default = false,
                    Callback = function(v)
                        print("Custom Ambient:", v)
                    end
                })

                AmbientToggle:Colorpicker({
                    Name = "Ambient",
                    Flag = "WorldAmbientColor",
                    Default = Color3.fromRGB(140, 140, 180),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Ambient Color:", color, alpha)
                    end
                })

                AmbientToggle:Colorpicker({
                    Name = "Outdoor",
                    Flag = "WorldOutdoorColor",
                    Default = Color3.fromRGB(200, 200, 220),
                    Alpha = 0,
                    Callback = function(color, alpha)
                        print("Outdoor Color:", color, alpha)
                    end
                })

                WorldSection:Dropdown({
                    Name = "Skybox",
                    Flag = "WorldSkybox",
                    Items = { "Default", "Night", "Purple", "Space" },
                    Default = "Default",
                    Callback = function(value)
                        print("Skybox:", value)
                    end
                })

                WorldSection:Slider({
                    Name = "Brightness",
                    Flag = "WorldBrightness",
                    Min = 0,
                    Max = 10,
                    Default = 2,
                    Decimals = 0.1,
                    Suffix = "",
                    Callback = function(v)
                        print("Brightness:", v)
                    end
                })

                WorldSection:Slider({
                    Name = "Fog End",
                    Flag = "WorldFogEnd",
                    Min = 100,
                    Max = 5000,
                    Default = 1000,
                    Decimals = 50,
                    Suffix = " st",
                    Callback = function(v)
                        print("Fog End:", v)
                    end
                })
            end
        end

        do -- Players Page
            local ListSection = PlayersPage:Section({ Name = "Player List", Side = 1 })
            local ActionsSection = PlayersPage:Section({ Name = "Actions", Side = 2 })

            local function GetPlayerNames()
                local Names = {}
                for _, Plr in Players:GetPlayers() do
                    table.insert(Names, Plr.Name)
                end
                return Names
            end

            local SelectedPlayer = nil
            local SelectedLabel = ActionsSection:Label({ Name = "Selected: none" })

            local PlayerList = ListSection:List({
                Flag = "SelectedPlayerList",
                Items = GetPlayerNames(),
                Default = "",
                Multi = false,
                Callback = function(value)
                    SelectedPlayer = value
                    SelectedLabel:SetText("Selected: " .. tostring(value or "none"))
                end
            })

            ListSection:Button({
                Name = "Refresh Players",
                Callback = function()
                    PlayerList:Refresh(GetPlayerNames())
                    Library:Notification("Player list refreshed", 2, Library.Theme.Accent)
                end
            })

            ActionsSection:MultiDropdown({
                Name = "Player Tags",
                Flag = "PlayerTags",
                Items = { "Whitelist", "Priority", "Enemy", "Friend" },
                Default = {},
                Callback = function(values)
                    print("Player Tags:", table.concat(values, ", "))
                end
            })

            ActionsSection:Button({
                Name = "Notify Selected",
                Callback = function()
                    if SelectedPlayer and SelectedPlayer ~= "" then
                        Library:Notification("Target: " .. SelectedPlayer, 3, Library.Theme.Accent)
                    else
                        Library:Notification("No player selected", 3, Color3.fromRGB(255, 80, 80))
                    end
                end
            })

            ActionsSection:Textbox({
                Name = "Note",
                Flag = "PlayerNote",
                Default = "",
                Placeholder = "add note...",
                Numeric = false,
                Finished = true,
                Callback = function(value)
                    print("Player Note:", value)
                end
            })

            local SpectatorList = ActionsSection:List({
                Flag = "MultiActionList",
                Items = { "Mute", "Hide ESP", "Ignore Aim", "Highlight" },
                Default = {},
                Multi = true,
                Callback = function(values)
                    if type(values) == "table" then
                        print("Player Options:", table.concat(values, ", "))
                    end
                end
            })
        end
    end

    do -- Watermark
        local FpsText = Watermark:Add("FPS: 0")
        local DateTimeText = Watermark:Add("")

        local FPS = 0
        local FrameCount = 0
        local Elapsed = 0

        Library:Connect(RunService.RenderStepped, function(DeltaT)
            FrameCount += 1
            Elapsed += DeltaT

            if Elapsed >= 1 then
                FPS = math.floor(FrameCount / Elapsed)
                FpsText:SetText("FPS: " .. FPS)
                FrameCount = 0
                Elapsed = 0
            end

            DateTimeText:SetText(os.date("%H:%M:%S %d/%m/%Y"))
        end)
    end
end

Window:Init()
