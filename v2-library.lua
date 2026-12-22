--[[
    juanitahaxx modified (modern clean edition + Lucide Icons) - made with gemini helium - credit sametexe
]]

if getgenv().Library then
    getgenv().Library:Exit()
end

cloneref = cloneref or function(...) return ... end 

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local CoreGui = cloneref(game:GetService("CoreGui"))

gethui = gethui or function() return CoreGui end

local LocalPlayer = Players.LocalPlayer
local IsMobile = UserInputService.TouchEnabled or false
local GuiInset = GuiService:GetGuiInset().Y
local Mouse = cloneref(LocalPlayer:GetMouse())

-- ปรับ Glow ให้สว่างขึ้นในที่มืด
local GLOW_TRANSPARENCY = 0.52
local BACKDROP_TRANSPARENCY = 0.55
local BACKDROP_BLUR_SIZE = 10

-- Ring opacities จาก lib.lua.txt (Ui::shadow)
local SHADOW = { 33, 23, 19, 16, 12, 8, 6 }

-- ระยะ Corner แบบ Modern พอดีๆ (ไม่โค้งเกินไป)
local CORNER = {
    Window = 8,
    Popup = 6,
    Section = 6,
    Element = 4,
    Badge = 4,
    Toggle = 3,
    Slider = 3,
    ColorSwatch = 3,
    Tiny = 2
}

-- โหลด Lucide Icons
local LucideIcons = {}
do
    local Ok, Res = pcall(function()
        return loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/46d30c19ba7bc601d6ec794a48dc3a89568b1eec/lucide/dist/Icons.lua"))()
    end)
    if Ok and type(Res) == "table" then
        LucideIcons = Res
    end
end

local function ResolveIcon(Icon)
    if not Icon or Icon == "" then return nil end
    local Str = tostring(Icon)
    if Str:find("rbxassetid://") or Str:find("rbxthumb://") or Str:find("http") then
        return Str
    end
    if tonumber(Str) then
        return "rbxassetid://" .. Str
    end
    return LucideIcons[Str:lower()] or nil
end

local Library = { 
    Flags = { },
    MenuKeybind = tostring(Enum.KeyCode.X), -- has to be a string

    Directory = "juanitaaaaaaa",
    Folders = {
        Assets = "/Assets",
        Configs = "/Configs",
        Themes = "/Themes"
    },

    FontSize = 10,
    FontName = "Inter Bold",
    Fonts = { },

    Animation = {
        Time = 0.24,
        Style = "Quint",
        Direction = "Out"
    },

    TabAnimation = {
        Time = 0.38,
        Style = "Quint",
        Direction = "Out"
    },

    ColorpickerAnimation = {
        Time = 0.32,
        Style = "Quint",
        Direction = "Out"
    },

    NotifAnimation = {
        Time = 0.55,
        Style = "Exponential",
        Direction = "Out"
    },

    ZIndexOrder = {
        ["OptionHolder"] = 10,
        ["KeybindWindow"] = 10,
        ["SettingsWindow"] = 10,
        ["ColorpickerWindow"] = 14
    },

    -- Ignore below
    Threads = { },
    Connections = { },
    SetFlags = { },

    ThemingStuff = { },
    ThemeMap = { },
    ActiveTweens = setmetatable({ }, { __mode = "k" }),

    OpenFrames = { },
    IsSliding = false,
    IsScrollingDropdown = false,

    GlowEnabled = true,
    GlowElements = { },
    GlowInstances = { },
    ToggleUpdaters = { },
    FadeControllers = { },
    TextObjects = { },

    TitleAnimationEnabled = true,
    TitleRainbowPastel = false,
    TitleAnimationMode = "default",

    DarkBackdropEnabled = true,
    BlurBackdropEnabled = true,
    RightImageEnabled = true,
    RightImageId = "rbxassetid://6029829105",
    RightImageX = 90,
    RightImageY = 45,
    RightImageSize = 220,
    BackdropHolder = nil,
    BackdropFrame = nil,
    BlurEffect = nil,
    Holder = nil,
    UnusedHolder = nil,

    CurrentWindow = nil,

    Font = nil,

    Notifications = { },
    KeyList = nil,

    Theme = nil,
    UIScaleObject = nil,
} do 
    Library.__index = Library
    Library.Icons = LucideIcons
    Library.ResolveIcon = function(Self, Icon)
        return ResolveIcon(Icon)
    end

    local Flags = Library.Flags 
    local SetFlags = Library.SetFlags

    local Keys = {
        ["Unknown"]           = "Unknown",
        ["Backspace"]         = "Back",
        ["Tab"]               = "Tab",
        ["Clear"]             = "Clear",
        ["Return"]            = "Return",
        ["Pause"]             = "Pause",
        ["Escape"]            = "Escape",
        ["Space"]             = "Space",
        ["QuotedDouble"]      = '"',
        ["Hash"]              = "#",
        ["Dollar"]            = "$",
        ["Percent"]           = "%",
        ["Ampersand"]         = "&",
        ["Quote"]             = "'",
        ["LeftParenthesis"]   = "(",
        ["RightParenthesis"]  = " )",
        ["Asterisk"]          = "*",
        ["Plus"]              = "+",
        ["Comma"]             = ",",
        ["Minus"]             = "-",
        ["Period"]            = ".",
        ["Slash"]             = "`",
        ["Three"]             = "3",
        ["Seven"]             = "7",
        ["Eight"]             = "8",
        ["Colon"]             = ":",
        ["Semicolon"]         = ";",
        ["LessThan"]          = "<",
        ["GreaterThan"]       = ">",
        ["Question"]          = "?",
        ["Equals"]            = "=",
        ["At"]                = "@",
        ["LeftBracket"]       = "LeftBracket",
        ["RightBracket"]      = "RightBracked",
        ["BackSlash"]         = "BackSlash",
        ["Caret"]             = "^",
        ["Underscore"]        = "_",
        ["Backquote"]         = "`",
        ["LeftCurly"]         = "{",
        ["Pipe"]              = "|",
        ["RightCurly"]        = "}",
        ["Tilde"]             = "~",
        ["Delete"]            = "Delete",
        ["End"]               = "End",
        ["KeypadZero"]        = "Keypad0",
        ["KeypadOne"]         = "Keypad1",
        ["KeypadTwo"]         = "Keypad2",
        ["KeypadThree"]       = "Keypad3",
        ["KeypadFour"]        = "Keypad4",
        ["KeypadFive"]        = "Keypad5",
        ["KeypadSix"]         = "Keypad6",
        ["KeypadSeven"]       = "Keypad7",
        ["KeypadEight"]       = "Keypad8",
        ["KeypadNine"]        = "Keypad9",
        ["KeypadPeriod"]      = "KeypadP",
        ["KeypadDivide"]      = "KeypadD",
        ["KeypadMultiply"]    = "KeypadM",
        ["KeypadMinus"]       = "KeypadM",
        ["KeypadPlus"]        = "KeypadP",
        ["KeypadEnter"]       = "KeypadE",
        ["KeypadEquals"]      = "KeypadE",
        ["Insert"]            = "Insert",
        ["Home"]              = "Home",
        ["PageUp"]            = "PageUp",
        ["PageDown"]          = "PageDown",
        ["RightShift"]        = "RightShift",
        ["LeftShift"]         = "LeftShift",
        ["RightControl"]      = "RightControl",
        ["LeftControl"]       = "LeftControl",
        ["LeftAlt"]           = "LeftAlt",
        ["RightAlt"]          = "RightAlt"
    }

    -- Folders
    if not isfolder(Library.Directory) then 
        makefolder(Library.Directory)
    end

    for _, Folder in Library.Folders do 
        if not isfolder(Library.Directory .. Folder) then 
            makefolder(Library.Directory .. Folder)
        end
    end

    if not isfile(Library.Directory .. "/autoload.json") then 
        writefile(Library.Directory .. "/autoload.json", "")
    end

    local Themes = {
        ["Preset"] = {
            ["Border"] = Color3.fromRGB(8, 8, 12),
            ["Outline"] = Color3.fromRGB(48, 48, 58),
            ["Background"] = Color3.fromRGB(13, 13, 16),
            ["Inline"] = Color3.fromRGB(20, 20, 25),
            ["Accent"] = Color3.fromRGB(176, 176, 224),
            ["Risky"] = Color3.fromRGB(255, 92, 92),
            ["Text"] = Color3.fromRGB(228, 228, 240),
            ["Inactive Text"] = Color3.fromRGB(136, 136, 152),
            ["Element"] = Color3.fromRGB(32, 32, 40),
            ["Element 2"] = Color3.fromRGB(46, 46, 56),
            ["Hovered Element"] = Color3.fromRGB(56, 56, 68)
        }
    }

    Library.Theme = Themes.Preset

    local function FindParentScrollingFrame(Obj)
        local Current = Obj and Obj.Parent
        while Current do
            if Current:IsA("ScrollingFrame") then
                return Current
            end
            Current = Current.Parent
        end
        return nil
    end

    local function FormatMultiDropdown(List)
        local Count = type(List) == "table" and #List or 0
        if Count == 0 then
            return "none"
        elseif Count > 2 then
            return tostring(Count) .. " selected"
        else
            return table.concat(List, ", ")
        end
    end

    -- Helper สำหรับ Modern UICorner
    local function AddCorner(Parent, Radius)
        local Target = (type(Parent) == "table" and Parent.Instance) or Parent
        if not Target then return nil end
        return Library:Create("UICorner", {
            Parent = Target,
            CornerRadius = UDim.new(0, Radius or CORNER.Element)
        })
    end

    -- Helper สำหรับ Modern UIStroke (LineJoinMode.Round กันขอบเหลี่ยมเพี้ยน)
    local function AddStroke(Parent, ThemeColor, Thickness, Transparency)
        local Target = (type(Parent) == "table" and Parent.Instance) or Parent
        if not Target then return nil end
        local Stroke = Library:Create("UIStroke", {
            Name = "\0",
            Parent = Target,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            LineJoinMode = Enum.LineJoinMode.Round,
            Thickness = Thickness or 1,
            Transparency = Transparency or 0,
            Color = Library.Theme[ThemeColor or "Outline"]
        })
        if ThemeColor and Library.Theme[ThemeColor] then
            Stroke:AddToTheme({ Color = ThemeColor })
        end
        return Stroke
    end

    -- Helper Gradient ไล่สีจางไปด้านขวาสำหรับ Topbar
    local function AddRightFadeGradient(Parent, StartTrans, MidTrans, EndTrans)
        local Target = (type(Parent) == "table" and Parent.Instance) or Parent
        if not Target then return nil end
        return Library:Create("UIGradient", {
            Name = "\0",
            Parent = Target,
            Rotation = 0,
            Transparency = NumberSequence.new{
                NumberSequenceKeypoint.new(0, StartTrans or 0),
                NumberSequenceKeypoint.new(0.55, MidTrans or 0.25),
                NumberSequenceKeypoint.new(1, EndTrans or 0.96)
            }
        })
    end

    -- Shadow helper จาก lib.lua.txt (ปรับ Step / Rings แยกได้)
    local function CreateShadow(Parent, Radius, ZIndex, Step, Rings)
        local Target = (type(Parent) == "table" and Parent.Instance) or Parent
        if not Target then return nil end
        local Z = ZIndex or 0
        local R = Radius or CORNER.Popup
        local RingStep = Step or 2
        local RingCount = Rings or #SHADOW

        local Holder = Library:Create("Frame", {
            Name = "\0",
            Parent = Target,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromOffset(0, 0),
            ZIndex = Z
        })

        for i = math.min(RingCount, #SHADOW), 1, -1 do
            local s = i * RingStep
            local Ring = Library:Create("Frame", {
                Name = "\0",
                Parent = Holder.Instance,
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BackgroundTransparency = 1 - SHADOW[i] / 255,
                BorderSizePixel = 0,
                Position = UDim2.fromOffset(-s, -s + 1),
                Size = UDim2.new(1, 2 * s, 1, 2 * s),
                ZIndex = Z
            })
            AddCorner(Ring, R + s)
        end

        return Holder
    end

    local function CreateGlow(Parent, ImageColor, IsThemeAccent, Spread, ZIndex, CustomTrans, StartHidden)
        local Pad = Spread or 22
        local TargetTrans = CustomTrans or GLOW_TRANSPARENCY
        local InitialTrans = (not StartHidden and Library.GlowEnabled) and TargetTrans or 1
        local Glow = Library:Create("ImageLabel", {
            Parent = Parent,
            Name = "\0",
            ImageColor3 = ImageColor or Library.Theme["Accent"],
            ScaleType = Enum.ScaleType.Slice,
            ImageTransparency = InitialTrans,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            Image = "http://www.roblox.com/asset/?id=18245826428",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, -Pad, 0, -Pad),
            Size = UDim2.new(1, Pad * 2, 1, Pad * 2),
            ZIndex = ZIndex or 1,
            BorderSizePixel = 0,
            SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79))
        })

        if IsThemeAccent then
            Glow:AddToTheme({ ImageColor3 = "Accent" })
        end

        return Glow
    end

    -- Smooth Fade Controller (จำค่าความโปร่งใสเดิม ป้องกันเด้ง/กะพริบ + ซิงก์ Glow + เช็ก IsActive)
    local function CreateFadeController(Root)
        local Controller = {
            Saved = nil,
            Tweens = { },
            Token = 0
        }

        local function IsGlowAllowed(GlowData)
            if not Library.GlowEnabled then return false end
            if type(GlowData) == "table" and GlowData.IsActive then
                return GlowData.IsActive() and true or false
            end
            return true
        end

        local function GetGlowTarget(GlowData)
            if type(GlowData) == "table" and GlowData.GetTransparency then
                return GlowData.GetTransparency()
            end
            return (type(GlowData) == "table" and GlowData.Transparency) or GLOW_TRANSPARENCY
        end

        local function GetProps(Obj)
            if Obj:IsA("Frame") then
                return { "BackgroundTransparency" }
            elseif Obj:IsA("TextLabel") or Obj:IsA("TextButton") or Obj:IsA("TextBox") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Obj:IsA("ImageLabel") or Obj:IsA("ImageButton") then
                return { "BackgroundTransparency", "ImageTransparency" }
            elseif Obj:IsA("ScrollingFrame") then
                return { "BackgroundTransparency", "ScrollBarImageTransparency" }
            elseif Obj:IsA("UIStroke") then
                return { "Transparency" }
            end
            return nil
        end

        local function CancelAll()
            for _, Tw in Controller.Tweens do
                Tw:Cancel()
            end
            table.clear(Controller.Tweens)
        end

        function Controller:Capture()
            local Map = { }
            local All = Root:GetDescendants()
            table.insert(All, Root)

            for _, Obj in All do
                local Props = GetProps(Obj)
                if not Props then continue end

                local GlowData = Library.GlowInstances[Obj]
                local ObjData = { }
                local HasAny = false
                for _, Prop in Props do
                    if GlowData and Prop == "ImageTransparency" then
                        if IsGlowAllowed(GlowData) then
                            local TargetTrans = GetGlowTarget(GlowData)
                            if TargetTrans < 1 then
                                ObjData[Prop] = TargetTrans
                                HasAny = true
                            end
                        end
                        continue
                    end

                    local Val = Obj[Prop]
                    if Val < 1 then
                        ObjData[Prop] = Val
                        HasAny = true
                    end
                end
                if HasAny then
                    Map[Obj] = ObjData
                end
            end
            Controller.Saved = Map
        end

        function Controller:SyncGlow(Bool)
            if not Controller.Saved then return end
            for Obj in Controller.Saved do
                local GlowData = Library.GlowInstances[Obj]
                if GlowData then
                    if Bool and IsGlowAllowed(GlowData) then
                        local TargetTrans = GetGlowTarget(GlowData)
                        if TargetTrans < 1 then
                            Controller.Saved[Obj] = { ImageTransparency = TargetTrans }
                        else
                            Controller.Saved[Obj] = nil
                        end
                    else
                        Controller.Saved[Obj] = nil
                    end
                end
            end
        end

        function Controller:FadeIn(Duration)
            Controller.Token += 1
            local MyToken = Controller.Token
            CancelAll()

            local Info = TweenInfo.new(Duration or 0.22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

            if not Controller.Saved then
                Controller:Capture()
                for Obj, Props in Controller.Saved do
                    if Obj and Obj.Parent then
                        for Prop in Props do
                            Obj[Prop] = 1
                        end
                    end
                end
            else
                Controller:SyncGlow(Library.GlowEnabled)
                for Obj, GlowData in Library.GlowInstances do
                    if Obj and Obj.Parent and Obj:IsDescendantOf(Root) then
                        Obj.ImageTransparency = 1
                        if IsGlowAllowed(GlowData) then
                            local TargetTrans = GetGlowTarget(GlowData)
                            if TargetTrans < 1 then
                                Controller.Saved[Obj] = { ImageTransparency = TargetTrans }
                            else
                                Controller.Saved[Obj] = nil
                            end
                        else
                            Controller.Saved[Obj] = nil
                        end
                    end
                end
            end

            Root.Visible = true

            local LastTween
            for Obj, Props in Controller.Saved do
                if Obj and Obj.Parent then
                    local Goal = { }
                    for Prop, OrigVal in Props do
                        Goal[Prop] = OrigVal
                    end
                    local Tw = TweenService:Create(Obj, Info, Goal)
                    Tw:Play()
                    table.insert(Controller.Tweens, Tw)
                    LastTween = Tw
                end
            end

            if LastTween then
                LastTween.Completed:Once(function()
                    if Controller.Token == MyToken then
                        table.clear(Controller.Tweens)
                        Controller.Saved = nil
                    end
                end)
            else
                Controller.Saved = nil
            end
        end

        function Controller:FadeOut(Duration)
            Controller.Token += 1
            local MyToken = Controller.Token
            CancelAll()

            if not Controller.Saved then
                Controller:Capture()
            end

            local Info = TweenInfo.new(Duration or 0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

            local LastTween
            for Obj, Props in Controller.Saved do
                if Obj and Obj.Parent then
                    local Goal = { }
                    for Prop in Props do
                        Goal[Prop] = 1
                    end
                    local Tw = TweenService:Create(Obj, Info, Goal)
                    Tw:Play()
                    table.insert(Controller.Tweens, Tw)
                    LastTween = Tw
                end
            end

            if LastTween then
                LastTween.Completed:Once(function()
                    if Controller.Token == MyToken then
                        Root.Visible = false
                        table.clear(Controller.Tweens)
                    end
                end)
            else
                Root.Visible = false
            end
        end

        table.insert(Library.FadeControllers, Controller)
        return Controller
    end

    -- Custom Font
    local CustomFont = { } do
        function CustomFont:New(Name, Weight, Style, Data)
            local Ok, Result = pcall(function()
                local FilePath = Data.Id
                if not isfile(FilePath) then 
                    writefile(FilePath, game:HttpGet(Data.Url))
                end

                local FontData = {
                    name = Name,
                    faces = {
                        {
                            name = Name,
                            weight = Weight,
                            style = Style,
                            assetId = getcustomasset(FilePath)
                        }
                    }
                }

                local JsonPath = `{Library.Directory .. Library.Folders.Assets}/{Name}.font`
                writefile(JsonPath, HttpService:JSONEncode(FontData))
                return Font.new(getcustomasset(JsonPath))
            end)

            if Ok and Result then
                return Result
            end
            return Library.Fonts["Default"]
        end

        local function LoadSmallestPixel7()
            local fontUrl = "https://raw.githubusercontent.com/viera1337/primordial/main/Smallest_Pixel_7.ttf"
            local fontFileName = "smallest_pixel_7.ttf"
            local jsonFileName = "smallest_pixel_7.json"

            local Ok, Result = pcall(function()
                if not isfile(fontFileName) then
                    writefile(fontFileName, game:HttpGet(fontUrl))
                end

                local FontData = {
                    name = "Smallest Pixel-7",
                    faces = {
                        {
                            name = "Regular",
                            weight = 400,
                            style = "normal",
                            assetId = getcustomasset(fontFileName)
                        }
                    }
                }

                writefile(jsonFileName, HttpService:JSONEncode(FontData))
                return Font.new(getcustomasset(jsonFileName))
            end)

            if Ok and Result then
                return Result
            end
            return Library.Fonts["Default"]
        end

        Library.Fonts["Default"] = CustomFont:New("TahomaXP", 400, "Regular", {
            Id = "TahomaXP",
            Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/fonts/windows-xp-tahoma.ttf"
        })

        Library.Fonts["Smallest Pixel 7"] = LoadSmallestPixel7()

        Library.Fonts["Inter SemiBold"] = CustomFont:New("InterSemiBold", 600, "Regular", {
            Id = "inter_semibold.ttf",
            Url = "https://raw.githubusercontent.com/orelicc/allu-v3/main/assets/fonts/inter_semibold.ttf"
        })

        Library.Fonts["Inter Medium"] = CustomFont:New("InterMedium", 500, "Regular", {
            Id = "inter_medium.ttf",
            Url = "https://raw.githubusercontent.com/orelicc/allu-v3/main/assets/fonts/inter_medium.ttf"
        })

        Library.Fonts["Inter Bold"] = CustomFont:New("InterBold", 700, "Regular", {
            Id = "inter_bold.ttf",
            Url = "https://raw.githubusercontent.com/orelicc/allu-v3/main/assets/fonts/inter_bold.ttf"
        })

        Library.Font = Library.Fonts["Inter Bold"] or Library.Fonts["Default"]
    end

    Library.SetFont = function(Self, Name)
        local TargetFont = Library.Fonts[Name]
        if not TargetFont then return end

        Library.FontName = Name
        Library.Font = TargetFont

        for _, Obj in Library.TextObjects do
            if Obj and Obj.Parent then
                Obj.FontFace = TargetFont
            end
        end
    end

    Library.SetFontSize = function(Self, Size)
        Size = math.clamp(tonumber(Size) or 10, 6, 24)
        Library.FontSize = Size

        for _, Obj in Library.TextObjects do
            if Obj and Obj.Parent then
                Obj.TextSize = Size
            end
        end
    end

    Library.SetDarkBackdrop = function(Self, Bool)
        Library.DarkBackdropEnabled = Bool
        local ShouldShow = Bool and (Library.CurrentWindow == nil or Library.CurrentWindow.IsOpen)
        local Info = TweenInfo.new(ShouldShow and 0.24 or 0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        if Library.BackdropFrame and Library.BackdropFrame.Instance then
            if ShouldShow then
                Library.BackdropFrame.Instance.Visible = true
                Library.BackdropFrame:Tween({ BackgroundTransparency = BACKDROP_TRANSPARENCY }, Info)
            else
                local Tw = Library.BackdropFrame:Tween({ BackgroundTransparency = 1 }, Info)
                if Tw then
                    Tw.Completed:Once(function()
                        if Library and Library.BackdropFrame and (not Library.DarkBackdropEnabled or (Library.CurrentWindow and not Library.CurrentWindow.IsOpen)) then
                            Library.BackdropFrame.Instance.Visible = false
                        end
                    end)
                end
            end
        end
    end

    Library.SetBlurBackdrop = function(Self, Bool)
        Library.BlurBackdropEnabled = Bool
        local ShouldShow = Bool and (Library.CurrentWindow == nil or Library.CurrentWindow.IsOpen)
        local Info = TweenInfo.new(ShouldShow and 0.24 or 0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        if Library.BlurEffect then
            if ShouldShow then
                Library.BlurEffect.Enabled = true
                TweenService:Create(Library.BlurEffect, Info, { Size = BACKDROP_BLUR_SIZE }):Play()
            else
                local Tw = TweenService:Create(Library.BlurEffect, Info, { Size = 0 })
                Tw:Play()
                Tw.Completed:Once(function()
                    if Library and Library.BlurEffect and (not Library.BlurBackdropEnabled or (Library.CurrentWindow and not Library.CurrentWindow.IsOpen)) then
                        Library.BlurEffect.Enabled = false
                    end
                end)
            end
        end
    end

    Library.SetRightImage = function(Self, Bool)
        Library.RightImageEnabled = Bool
        local Window = Library.CurrentWindow
        if not Window or not Window.Items or not Window.Items["RightImage"] then return end

        local RightImg = Window.Items["RightImage"]
        local ShouldShow = Bool and Window.IsOpen
        local Info = TweenInfo.new(ShouldShow and 0.24 or 0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        if ShouldShow then
            RightImg.Instance.Visible = true
            RightImg:Tween({ ImageTransparency = 0 }, Info)
        else
            local Tw = RightImg:Tween({ ImageTransparency = 1 }, Info)
            if Tw then
                Tw.Completed:Once(function()
                    if Library and RightImg and RightImg.Instance and not Library.RightImageEnabled then
                        RightImg.Instance.Visible = false
                    end
                end)
            else
                RightImg.Instance.Visible = false
            end
        end
    end

    Library.SetRightImageId = function(Self, Id)
        Id = tostring(Id or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if Id == "" then return end

        if tonumber(Id) then
            Id = "rbxassetid://" .. Id
        end

        Library.RightImageId = Id
        local Window = Library.CurrentWindow
        if Window and Window.Items and Window.Items["RightImage"] then
            Window.Items["RightImage"].Instance.Image = Id
        end
    end

    Library.SetRightImagePosition = function(Self, X, Y)
        if X ~= nil then
            Library.RightImageX = tonumber(X) or Library.RightImageX
        end
        if Y ~= nil then
            Library.RightImageY = tonumber(Y) or Library.RightImageY
        end

        local Window = Library.CurrentWindow
        if Window and Window.Items and Window.Items["RightImage"] then
            Window.Items["RightImage"].Instance.Position = UDim2.new(1, Library.RightImageX, 0, Library.RightImageY)
        end
    end

    Library.SetRightImageSize = function(Self, Size)
        Size = math.clamp(tonumber(Size) or Library.RightImageSize, 20, 400)
        Library.RightImageSize = Size

        local Window = Library.CurrentWindow
        if Window and Window.Items and Window.Items["RightImage"] then
            Window.Items["RightImage"].Instance.Size = UDim2.new(0, Size, 0, Size)
        end
    end

    Library.SetTitleAnimation = function(Self, Bool)
        Library.TitleAnimationEnabled = Bool
    end

    Library.SetTitleRainbowPastel = function(Self, Bool)
        Library.TitleRainbowPastel = Bool
    end

    Library.SetTitleAnimationMode = function(Self, Mode)
        Library.TitleAnimationMode = tostring(Mode or "default"):lower()
    end

    Library.Exit = function(Self)
        for _, Connection in Library.Connections do 
            Connection:Disconnect()
        end

        for _, Thread in Library.Threads do 
            coroutine.close(Thread)
        end

        if Self.BlurEffect then
            Self.BlurEffect:Destroy()
        end

        if Self.BackdropHolder then
            Self.BackdropHolder.Instance:Destroy()
        end

        if Self.Holder then 
            Self.Holder.Instance:Destroy()
        end

        if Self.UnusedHolder then 
            Self.UnusedHolder.Instance:Destroy()
        end

        for Index, Value in Library.Notifications do 
            Value.Items.Notification.Instance:Destroy()
        end

        if Self.NotifHolder then 
            Self.NotifHolder.Instance:Destroy()
        end

        Library = nil
        getgenv().Library = nil
    end

    Library.Create = function(Self, Class, Properties)
        local Data = {
            Class = Class,
            Properties = Properties,
            Instance = Instance.new(Class)
        }

        local IsTextObject = Class == "TextLabel" or Class == "TextButton" or Class == "TextBox"
        if IsTextObject then
            table.insert(Library.TextObjects, Data.Instance)
        end

        for Index, Property in Properties do 
            if Property == "FontFace" then
                Data.Instance[Property] = Library.Font
                continue
            end

            if Property == "TextSize" then 
                Data.Instance[Property] = Library.FontSize
                continue
            end

            if Property == "Name" then 
                Data.Instance[Property] = "\0"
                continue
            end

            if Class == "TextButton" then 
                if Property == "AutoButtonColor" then 
                    Data.Instance[Property] = false
                    continue
                end

                if Property == "Text" then 
                    Data.Instance[Property] = ""
                    continue
                end
            end

            Data.Instance[Index] = Property
        end

        return setmetatable(Data, Library)
    end

    Library.Thread = function(Self, Function)
        local NewThread = coroutine.create(Function)
        
        coroutine.wrap(function()
            coroutine.resume(NewThread)
        end)()

        table.insert(Library.Threads, NewThread)
        return NewThread
    end

    Library.Connect = function(Self, Signal, Callback)
        local Connection

        if Self.Instance then
            if Self.Instance[Signal] then 
                if IsMobile and Signal == "MouseButton1Down" then 
                    Connection = Self.Instance.InputBegan:Connect(function(Input)
                        if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                            Callback(Input)
                        end
                    end)
                    table.insert(Library.Connections, Connection)
                    return Connection
                end
                
                Connection = Self.Instance[Signal]:Connect(Callback)
            else
                Connection = Signal:Connect(Callback)
            end
        else
            Connection = Signal:Connect(Callback)
        end

        table.insert(Library.Connections, Connection)
        return Connection
    end

    Library.Tween = function(Self, Properties, Info, IsRawItem)
        if not Library then return end 

        local Object = Self.Instance or IsRawItem
        Info = Info or TweenInfo.new(Library.Animation.Time, Enum.EasingStyle[Library.Animation.Style], Enum.EasingDirection[Library.Animation.Direction])

        if not Object then 
            return 
        end

        local NewTween = TweenService:Create(Object, Info, Properties)
        local HasColorProp = false
        for Prop in Properties do
            if Prop == "TextColor3" or Prop == "BackgroundColor3" or Prop == "ImageColor3" or Prop == "Color" or Prop == "ScrollBarImageColor3" or Prop == "PlaceholderColor3" then
                HasColorProp = true
                break
            end
        end
        if HasColorProp then
            if Library.ActiveTweens[Object] then
                Library.ActiveTweens[Object]:Cancel()
            end
            Library.ActiveTweens[Object] = NewTween
            NewTween.Completed:Once(function()
                if Library and Library.ActiveTweens and Library.ActiveTweens[Object] == NewTween then
                    Library.ActiveTweens[Object] = nil
                end
            end)
        end

        NewTween:Play()

        return NewTween
    end

    Library.SetGlow = function(Self, Bool)
        Library.GlowEnabled = Bool
        local GlowInfo = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        for _, Controller in Library.FadeControllers do
            if Controller and Controller.SyncGlow then
                Controller:SyncGlow(Bool)
            end
        end

        for _, Entry in Library.GlowElements do
            if Entry.Glow and Entry.Glow.Instance then
                local ShouldShow = Bool and (not Entry.IsActive or Entry.IsActive())
                local TargetTrans = (Entry.GetTransparency and Entry.GetTransparency()) or Entry.Transparency or GLOW_TRANSPARENCY
                Entry.Glow:Tween({ ImageTransparency = ShouldShow and TargetTrans or 1 }, GlowInfo)
            end
        end

        for _, UpdateFn in Library.ToggleUpdaters do
            UpdateFn()
        end
    end

    Library.RegisterGlow = function(Self, GlowObj, IsActiveFn, CustomTrans, GetTransFn)
        local TargetTrans = CustomTrans or GLOW_TRANSPARENCY
        local Entry = {
            Glow = GlowObj,
            IsActive = IsActiveFn,
            Transparency = TargetTrans,
            GetTransparency = GetTransFn
        }
        table.insert(Library.GlowElements, Entry)
        if GlowObj and GlowObj.Instance then
            Library.GlowInstances[GlowObj.Instance] = Entry
        end
        return Entry
    end

    Library.SetScale = function(Self, Value)
        if not Library.UIScaleObject then return end
        Library.UIScaleObject:Tween(
            { Scale = Value },
            TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        )
    end

    Library.GetTweenProperty = function(Self, IsRawItem)
        local Object = Self.Instance or IsRawItem

        if not Object then 
            return { }
        end

        if Object:IsA("Frame") then
            return { "BackgroundTransparency" }
        elseif Object:IsA("TextLabel") or Object:IsA("TextButton") then
            return { "TextTransparency", "BackgroundTransparency" }
        elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
            return { "BackgroundTransparency", "ImageTransparency" }
        elseif Object:IsA("ScrollingFrame") then
            return { "BackgroundTransparency", "ScrollBarImageTransparency" }
        elseif Object:IsA("TextBox") then
            return { "TextTransparency", "BackgroundTransparency" }
        elseif Object:IsA("UIStroke") then 
            return { "Transparency" }
        end
    end

    Library.Fade = function(Self, Property, Visibility, IsRawItem)
        local Object = Self.Instance or IsRawItem

        if not Object then 
            return 
        end

        local OldTransparency = Object[Property]
        if OldTransparency == 1 then
            return nil
        end

        Object[Property] = Visibility and 1 or OldTransparency
        local NewTween = Library:Tween({ [Property] = Visibility and OldTransparency or 1 }, nil, Object)

        NewTween.Completed:Once(function()
            if not Visibility and Object and Object.Parent then
                Object[Property] = OldTransparency
            end
        end)

        return NewTween
    end

    Library.FadeDescendants = function(Self, Visibility, Callback)
        if Visibility then 
            Self.Instance.Visible = true 
        end

        local LastTween
        local Children = Self.Instance:GetDescendants()
        table.insert(Children, Self.Instance)

        for _, Child in Children do 
            local TransparencyProperty = Library:GetTweenProperty(Child)
            if not TransparencyProperty then 
                continue 
            end

            for _, Property in TransparencyProperty do
                local Tween = Library:Fade(Property, Visibility, Child)
                if Tween then
                    LastTween = Tween
                end
            end
        end

        if LastTween then
            LastTween.Completed:Once(function()
                if not Visibility then
                    Self.Instance.Visible = false
                end
                if Callback and type(Callback) == "function" then 
                    Callback()
                end
            end)
        else
            Self.Instance.Visible = Visibility
            if Callback and type(Callback) == "function" then 
                Callback()
            end
        end
    end

    Library.MakeDraggable = function(Self)
        if not Self.Instance then 
            return
        end
    
        local Gui = Self.Instance
        local Dragging = false 
        local DragStart
        local StartPosition 
    
        local Set = function(Input)
            local Scale = Library:GetScreenScale()
            local DragDelta = (Input.Position - DragStart) / Scale
            
            local NewX = StartPosition.X.Offset + DragDelta.X
            local NewY = StartPosition.Y.Offset + DragDelta.Y

            local ScreenSize = Gui.Parent.AbsoluteSize / Scale
            local GuiSize = Gui.AbsoluteSize / Scale
            
            NewX = math.clamp(NewX, 0, ScreenSize.X - GuiSize.X)
            NewY = math.clamp(NewY, 0, ScreenSize.Y - GuiSize.Y)
    
            Self:Tween({Position = UDim2.new(0, NewX, 0, NewY)}, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out))
        end
    
        local InputChanged
    
        Self:Connect("InputBegan", function(Input)
            if Library.IsSliding then
                return
            end

            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                Dragging = true
                DragStart = Input.Position
                StartPosition = Gui.Position
    
                if InputChanged then 
                    return
                end
    
                InputChanged = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End or Input.UserInputState == Enum.UserInputState.Cancel then
                        Dragging = false
                        InputChanged:Disconnect()
                        InputChanged = nil
                    end
                end)
            end
        end)
    
        Library:Connect(UserInputService.InputChanged, function(Input)
            if Library.IsSliding then
                Dragging = false
                return
            end
            if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                if Dragging then
                    Set(Input)
                end
            end
        end)
    
        return Dragging
    end

    Library.MakeResizeable = function(Self, Minimum)
        if not Self.Instance then 
            return
        end

        local Gui = Self.Instance

        local Resizing = false 
        local CurrentSide = nil

        local StartMouse = nil 
        local StartPosition = nil 
        local StartSize = nil
        
        local EdgeThickness = 3

        local MakeEdge = function(Name, Position, Size)
            local Button = Library:Create("TextButton", {
                Name = "\0",
                Size = Size,
                Position = Position,
                BackgroundColor3 = Library.Theme["Accent"],
                BackgroundTransparency = 1,
                Text = "",
                BorderSizePixel = 0,
                AutoButtonColor = false,
                ZIndex = 10,
                Parent = Gui,
            })  Button:AddToTheme({BackgroundColor3 = "Accent"})
            AddCorner(Button, CORNER.Tiny)

            return Button
        end

        local Edges = {
            {Button = MakeEdge("Left", UDim2.new(0, 0, 0, CORNER.Window), UDim2.new(0, EdgeThickness, 1, -CORNER.Window * 2)), Side = "L"},
            {Button = MakeEdge("Right", UDim2.new(1, -EdgeThickness, 0, CORNER.Window), UDim2.new(0, EdgeThickness, 1, -CORNER.Window * 2)), Side = "R"},
            {Button = MakeEdge("Top", UDim2.new(0, CORNER.Window, 0, 0), UDim2.new(1, -CORNER.Window * 2, 0, EdgeThickness)), Side = "T"},
            {Button = MakeEdge("Bottom", UDim2.new(0, CORNER.Window, 1, -EdgeThickness), UDim2.new(1, -CORNER.Window * 2, 0, EdgeThickness)), Side = "B"},
        }

        local BeginResizing = function(Side)
            if Library.IsSliding then return end
            Resizing = true 
            CurrentSide = Side 

            StartMouse = UserInputService:GetMouseLocation()
            StartPosition = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset)
            StartSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset)
            
            for Index, Value in Edges do 
                Value.Button.Instance.BackgroundTransparency = (Value.Side == Side) and 0.35 or 1
            end
        end

        local EndResizing = function()
            Resizing = false 
            CurrentSide = nil

            for Index, Value in Edges do 
                Value.Button.Instance.BackgroundTransparency = 1
            end
        end

        for Index, Value in Edges do 
            Value.Button:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    BeginResizing(Value.Side)
                end
            end)
        end

        Library:Connect(UserInputService.InputEnded, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                if Resizing then
                    EndResizing()
                end
            end
        end)

        Library:Connect(RunService.RenderStepped, function()
            if not Resizing or not CurrentSide then 
                return 
            end

            local MouseLocation = UserInputService:GetMouseLocation()
            local dx = MouseLocation.X - StartMouse.X
            local dy = MouseLocation.Y - StartMouse.Y
        
            local x, y = StartPosition.X, StartPosition.Y
            local w, h = StartSize.X, StartSize.Y

            if CurrentSide == "L" then
                x = StartPosition.X + dx
                w = StartSize.X - dx
            elseif CurrentSide == "R" then
                w = StartSize.X + dx
            elseif CurrentSide == "T" then
                y = StartPosition.Y + dy
                h = StartSize.Y - dy
            elseif CurrentSide == "B" then
                h = StartSize.Y + dy
            end
        
            if w < Minimum.X then
                if CurrentSide == "L" then
                    x = x - (Minimum.X - w)
                end
                w = Minimum.X
            end
            if h < Minimum.Y then
                if CurrentSide == "T" then
                    y = y - (Minimum.Y - h)
                end
                h = Minimum.Y
            end
        
            Self:Tween({Position = UDim2.fromOffset(x, y)}, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out))
            Self:Tween({Size = UDim2.fromOffset(w, h)}, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out))
        end)
    end

    Library.IsMouseOverFrame = function(Self, Position)
        if not Self or not Self.Instance then 
            return false
        end

        local Object = Self.Instance
        local CheckPos = Position and Vector2.new(Position.X, Position.Y) or Vector2.new(Mouse.X, Mouse.Y)

        return CheckPos.X >= Object.AbsolutePosition.X and CheckPos.X <= Object.AbsolutePosition.X + Object.AbsoluteSize.X 
            and CheckPos.Y >= Object.AbsolutePosition.Y and CheckPos.Y <= Object.AbsolutePosition.Y + Object.AbsoluteSize.Y
    end

    Library.SafeCall = function(Self, Function, ...)
        local Arguements = { ... }
        local Success, Result = pcall(Function, table.unpack(Arguements))

        if not Success then
            warn(Result)
            return false
        end

        return Success, Result
    end

    Library.Round = function(Self, Number, Float)
        local Multiplier = 1 / (Float or 1)
        return math.floor(Number * Multiplier) / Multiplier
    end

    Library.GetConfig = function(Self)
        local Config = { }

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Library.Flags do 
                if type(Value) == "table" and Value.Key then
                    Config[Index] = {Key = tostring(Value.Key), Mode = Value.Mode}
                elseif type(Value) == "table" and Value.Color then
                    Config[Index] = {Color = "#" .. Value.HexValue, Alpha = Value.Alpha}
                else
                    Config[Index] = Value
                end
            end
        end)

        if not Success then
            warn("Failed to get config:\n"..Result)
            return
        end

        return HttpService:JSONEncode(Config)
    end

    Library.LoadConfig = function(Self, Config)
        local Decoded = HttpService:JSONDecode(Config)

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Decoded do 
                local SetFunction = Library.SetFlags[Index]

                if not SetFunction then
                    continue
                end

                if type(Value) == "table" and Value.Key then 
                    SetFunction(Value)
                elseif type(Value) == "table" and Value.Color then
                    SetFunction(Value.Color, Value.Alpha)
                else
                    SetFunction(Value)
                end
            end
        end)

        return Success, Result
    end

    Library.GetConfigsList = function(Self, Element)
        local List = { }
        local ReturnList = { }

        List = listfiles(Library.Directory .. Library.Folders.Configs)

        for Index = 1, #List do 
            local File = List[Index]

            if File:sub(-5) == ".json" then
                local Position = File:find(".json", 1, true)
                local StartPosition = Position

                local Character = File:sub(Position, Position)
                while Character ~= "/" and Character ~= "\\" and Character ~= "" do
                    Position = Position - 1
                    Character = File:sub(Position, Position)
                end

                if Character == "/" or Character == "\\" then
                    table.insert(ReturnList, File:sub(Position + 1, StartPosition - 1))
                end
            end
        end

        Element:Refresh(ReturnList)
    end

    Library.AddToTheme = function(Self, Properties)
        local Object = Self.Instance

        local ThemeData = {
            Item = Object,
            Properties = Properties,
        }

        for Property, Value in ThemeData.Properties do
            if type(Value) == "string" then
                if not Library.Theme[Value] then
                    Object[Property] = Value 
                else
                    Object[Property] = Library.Theme[Value]
                end
            else
                Object[Property] = Value()
            end
        end

        table.insert(Library.ThemingStuff, ThemeData)
        Library.ThemeMap[Object] = ThemeData
        return Self
    end

    Library.ChangeItemTheme = function(Self, Properties)
        local Object = Self.Instance

        if not Library.ThemeMap[Object] then 
            return
        end

        Library.ThemeMap[Object].Properties = Properties
        Library.ThemeMap[Object] = Library.ThemeMap[Object]
    end

    Library.ChangeTheme = function(Self, Theme, Color)
        Library.Theme[Theme] = Color

        for _, Item in Library.ThemingStuff do
            local Obj = Item.Item
            if not Obj or not Obj.Parent then
                continue
            end
            for Property, Value in Item.Properties do
                if type(Value) == "string" and Value == Theme then
                    if Library.ActiveTweens[Obj] then
                        Library.ActiveTweens[Obj]:Cancel()
                        Library.ActiveTweens[Obj] = nil
                    end
                    Obj[Property] = Color
                elseif type(Value) == "function" then
                    if Library.ActiveTweens[Obj] then
                        Library.ActiveTweens[Obj]:Cancel()
                        Library.ActiveTweens[Obj] = nil
                    end
                    Obj[Property] = Value()
                end
            end
        end
    end

    Library.OnHover = function(Self, OnHoverEnter, OnHoverLeave)
        local Object = Self.Instance

        if not Object then 
            return 
        end 

        Library:Connect(Object.MouseEnter, function(...)
            if Library.IsSliding or Library.IsScrollingDropdown then
                return
            end
            OnHoverEnter(...)
        end)

        Library:Connect(Object.MouseLeave, function(...)
            OnHoverLeave(...)
        end)
    end

    Library.GetScreenScale = function(Self)
        if Library.UIScaleObject and Library.UIScaleObject.Instance then
            return Library.UIScaleObject.Instance.Scale
        end
        return 1
    end
    
    Library.PopupPosition = function(Self, Anchor, Popup, ExtraY)
        local Scale = Library:GetScreenScale()
        ExtraY = ExtraY or 0
    
        local X = Anchor.AbsolutePosition.X / Scale
        local Y = (Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y + GuiInset + ExtraY) / Scale
    
        return UDim2.fromOffset(X, Y)
    end

    Library.VisibleCheck = function(Self)
        local Object = Self.Instance 

        if not Object then 
            return 
        end

        local OriginalParent = Object.Parent

        Library:Connect(Object:GetPropertyChangedSignal("Visible"), function()
            local IsVisible = Object.Visible
            Object.Parent = IsVisible and OriginalParent or Library.UnusedHolder.Instance
        end)
    end

    Library.GetTheme = function(Self)
        local Config = { }

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Library.Flags do 
                if type(Value) == "table" and Value.Color and tostring(Value.Flag):find("Theming") then
                    Config[Index] = {Color = "#" .. Value.HexValue, Alpha = Value.Alpha}
                end
            end
        end)

        if not Success then
            warn("Failed to get theme:\n"..Result)
            return
        end

        return HttpService:JSONEncode(Config)
    end

    Library.LoadTheme = function(Self, Config)
        local Decoded = HttpService:JSONDecode(Config)

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Decoded do 
                if type(Value) == "table" and Value.Color and tostring(Index):find("Theming") then
                    local SetFunction = Library.SetFlags[Index]
                    if SetFunction then
                        SetFunction(Value.Color, Value.Alpha)
                    end
                end
            end
        end)

        return Success, Result
    end

    Library.GetThemesList = function(Self, Element)
        local List = { }
        local ReturnList = { }

        List = listfiles(Library.Directory .. Library.Folders.Themes)

        for Index = 1, #List do 
            local File = List[Index]

            if File:sub(-5) == ".json" then
                local Position = File:find(".json", 1, true)
                local StartPosition = Position

                local Character = File:sub(Position, Position)
                while Character ~= "/" and Character ~= "\\" and Character ~= "" do
                    Position = Position - 1
                    Character = File:sub(Position, Position)
                end

                if Character == "/" or Character == "\\" then
                    table.insert(ReturnList, File:sub(Position + 1, StartPosition - 1))
                end
            end
        end

        table.sort(ReturnList)
        Element:Refresh(ReturnList)
    end

    -- Full-screen Dark Backdrop + Subtle Blur
    Library.BackdropHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        DisplayOrder = 1,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library.BackdropFrame = Library:Create("Frame", {
        Parent = Library.BackdropHolder.Instance,
        Name = "\0",
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = BACKDROP_TRANSPARENCY,
        BorderSizePixel = 0,
        Visible = true
    })

    local BlurEffect = Instance.new("BlurEffect")
    BlurEffect.Size = BACKDROP_BLUR_SIZE
    BlurEffect.Enabled = true
    BlurEffect.Parent = Lighting
    Library.BlurEffect = BlurEffect

    Library.Holder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        DisplayOrder = 2,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library.NotifHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        DisplayOrder = 3,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library.UnusedHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        Name = "\0",
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    -- Preset Themes ทั้งหมด 12 ธีม
    local PresetThemesFolder = Library.Directory .. Library.Folders.Themes .. "/"
    local function SavePresetTheme(Name, T)
        local Payload = {
            ["AccentTheming"]          = { Color = T.Accent,          Alpha = 0 },
            ["RiskyTheming"]           = { Color = T.Risky or "#ff5c5c", Alpha = 0 },
            ["BackgroundTheming"]      = { Color = T.Background,      Alpha = 0 },
            ["InlineTheming"]          = { Color = T.Inline,          Alpha = 0 },
            ["OutlineTheming"]         = { Color = T.Outline,         Alpha = 0 },
            ["BorderTheming"]          = { Color = T.Border,          Alpha = 0 },
            ["ElementTheming"]         = { Color = T.Element,         Alpha = 0 },
            ["Element 2Theming"]       = { Color = T.Element2,        Alpha = 0 },
            ["Hovered ElementTheming"] = { Color = T.Hovered,         Alpha = 0 },
            ["TextTheming"]            = { Color = T.Text,            Alpha = 0 },
            ["Inactive TextTheming"]   = { Color = T.InactiveText,    Alpha = 0 }
        }
        writefile(PresetThemesFolder .. Name .. ".json", HttpService:JSONEncode(Payload))
    end

    local BuiltInPresets = {
        ["Gamesense"] = {
            Accent = "#a6e22e", Risky = "#ff5555", Background = "#101010", Inline = "#171717",
            Outline = "#2a2a2a", Border = "#070707", Element = "#212121", Element2 = "#2f2f2f",
            Hovered = "#3a3a3a", Text = "#e4e4e4", InactiveText = "#7c7c7c"
        },
        ["Neverlose"] = {
            Accent = "#0099ff", Risky = "#ff4e5f", Background = "#0b0e14", Inline = "#111621",
            Outline = "#1e2738", Border = "#05070b", Element = "#161d2b", Element2 = "#222d42",
            Hovered = "#2b3852", Text = "#e6eefc", InactiveText = "#7383a1"
        },
        ["Fatality"] = {
            Accent = "#e52d5a", Risky = "#ff3b3b", Background = "#140f1e", Inline = "#1b1429",
            Outline = "#2d2142", Border = "#0a0710", Element = "#221933", Element2 = "#31244a",
            Hovered = "#3c2c59", Text = "#ece6f5", InactiveText = "#8879a1"
        },
        ["Primordial"] = {
            Accent = "#d8869e", Risky = "#ff5c6c", Background = "#121215", Inline = "#18181c",
            Outline = "#2c2c34", Border = "#09090b", Element = "#202026", Element2 = "#2e2e36",
            Hovered = "#393944", Text = "#e8e4e6", InactiveText = "#807a7e"
        },
        ["Tokyo Night"] = {
            Accent = "#7aa2f7", Risky = "#f7768e", Background = "#16161e", Inline = "#1a1b26",
            Outline = "#292e42", Border = "#0e0e14", Element = "#24283b", Element2 = "#333952",
            Hovered = "#3f4663", Text = "#c0caf5", InactiveText = "#6e78a0"
        },
        ["Catppuccin"] = {
            Accent = "#cba6f7", Risky = "#f38ba8", Background = "#11111b", Inline = "#181825",
            Outline = "#313244", Border = "#0a0a10", Element = "#242434", Element2 = "#35364a",
            Hovered = "#41435c", Text = "#cdd6f4", InactiveText = "#7f849c"
        },
        ["Dracula"] = {
            Accent = "#bd93f9", Risky = "#ff5555", Background = "#191a21", Inline = "#21222c",
            Outline = "#383a4a", Border = "#0f1014", Element = "#282a36", Element2 = "#383b4d",
            Hovered = "#44475a", Text = "#f8f8f2", InactiveText = "#828aa6"
        },
        ["Nord"] = {
            Accent = "#88c0d0", Risky = "#bf616a", Background = "#1e222a", Inline = "#242933",
            Outline = "#3b4252", Border = "#14171d", Element = "#2e3440", Element2 = "#3e4656",
            Hovered = "#4c566a", Text = "#eceff4", InactiveText = "#818a9c"
        },
        ["Midnight"] = {
            Accent = "#b0b0e0", Risky = "#ff5c5c", Background = "#0d0d10", Inline = "#141419",
            Outline = "#30303a", Border = "#08080c", Element = "#202028", Element2 = "#2e2e38",
            Hovered = "#383844", Text = "#e4e4f0", InactiveText = "#888898"
        },
        ["Monochrome"] = {
            Accent = "#ffffff", Risky = "#ff6b6b", Background = "#0c0c0c", Inline = "#141414",
            Outline = "#2d2d2d", Border = "#050505", Element = "#1f1f1f", Element2 = "#2c2c2c",
            Hovered = "#383838", Text = "#f0f0f0", InactiveText = "#808080"
        },
        ["Sakura"] = {
            Accent = "#ff9ec4", Risky = "#ff5c77", Background = "#141015", Inline = "#1c161e",
            Outline = "#352838", Border = "#0b080c", Element = "#261e29", Element2 = "#362b3b",
            Hovered = "#423447", Text = "#f5e9ef", InactiveText = "#947d89"
        },
        ["Ocean"] = {
            Accent = "#00d4ff", Risky = "#ff5c7a", Background = "#0a1117", Inline = "#101a24",
            Outline = "#1f3245", Border = "#05090c", Element = "#172533", Element2 = "#22374c",
            Hovered = "#2c4661", Text = "#e3f2ff", InactiveText = "#6e8ca6"
        }
    }

    for ThemeName, ThemeData in BuiltInPresets do
        SavePresetTheme(ThemeName, ThemeData)
    end

    do
        local ColorpickerInfo = TweenInfo.new(Library.ColorpickerAnimation.Time, Enum.EasingStyle[Library.ColorpickerAnimation.Style], Enum.EasingDirection[Library.ColorpickerAnimation.Direction])
        local SliderInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local DropOpenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local DropCloseInfo = TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local HoverInInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        local HoverOutInfo = TweenInfo.new(0.30, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

        -- (โค้ด CreateColorpicker, CreateKeybind, Watermark, KeybindList, Notification คงเดิม)
        Library.CreateColorpicker = function(Self, Data)
            local Colorpicker = {
                Hue = 0,
                Saturation = 0,
                Value = 0,

                Alpha = 0,

                Color = Color3.fromRGB(255, 255, 255),
                HexValue = "#FFFFFF",

                Flag = Data.Flag,
                IsOpen = false,

                Items = { }
            }

            local CheckerAsset = "rbxassetid://18274452449"

            local function GetAmbientGlowTrans()
                return math.clamp(0.68 + ((1 - 0.68) * (Colorpicker.Alpha or 0)), 0, 1)
            end

            local function GetCoreGlowTrans()
                return math.clamp(0.56 + ((1 - 0.56) * (Colorpicker.Alpha or 0)), 0, 1)
            end

            local Items = { } do 
                Items["ColorpickerButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    Size = UDim2.new(0, 23, 0, 10),
                    BorderSizePixel = 0,
                    ClipsDescendants = false,
                    ZIndex = 3,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color3.fromRGB(22, 22, 26)
                })
                AddCorner(Items["ColorpickerButton"], CORNER.ColorSwatch)

                Items["ButtonChecker"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = CheckerAsset,
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.new(0, 6, 0, 6),
                    Visible = false,
                    ZIndex = 4
                })
                AddCorner(Items["ButtonChecker"], CORNER.ColorSwatch)

                Items["ColorpickerFill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83),
                    BackgroundTransparency = 0,
                    ZIndex = 5
                })
                AddCorner(Items["ColorpickerFill"], CORNER.ColorSwatch)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["ColorpickerFill"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 190, 200))
                    }
                })

                Items["Glow"] = CreateGlow(Items["ColorpickerButton"].Instance, Color3.fromRGB(255, 57, 83), false, 14, 1, 0.68)
                Library:RegisterGlow(Items["Glow"], nil, 0.68, GetAmbientGlowTrans)

                Items["InnerGlow"] = CreateGlow(Items["ColorpickerButton"].Instance, Color3.fromRGB(255, 57, 83), false, 4, 2, 0.56)
                Library:RegisterGlow(Items["InnerGlow"], nil, 0.56, GetCoreGlowTrans)

                Items["ColorpickerWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    Visible = false,
                    Active = true,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 1049, 0, 216),
                    Size = UDim2.new(0, 240, 0, 190),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                AddCorner(Items["ColorpickerWindow"], CORNER.Popup)
                AddStroke(Items["ColorpickerWindow"], "Outline", 1)

                Items["WindowShadow"] = CreateShadow(Items["ColorpickerWindow"].Instance, CORNER.Popup, Library.ZIndexOrder.ColorpickerWindow - 1)
                
                Items["CurrentColor"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 10, 1, -10),
                    Size = UDim2.new(1, -20, 0, 10),
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow,
                    BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                })
                AddCorner(Items["CurrentColor"], CORNER.ColorSwatch)

                Items["CurrentChecker"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["CurrentColor"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = CheckerAsset,
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.new(0, 6, 0, 6),
                    Visible = false,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow
                })
                AddCorner(Items["CurrentChecker"], CORNER.ColorSwatch)

                Items["CurrentColorFill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["CurrentColor"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 1,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83),
                    BackgroundTransparency = 0
                })
                AddCorner(Items["CurrentColorFill"], CORNER.ColorSwatch)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["CurrentColorFill"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(175, 175, 175))
                    }
                })
                
                Items["Alpha"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -10, 0, 10),
                    Size = UDim2.new(0, 15, 1, -40),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow,
                    BackgroundColor3 = Color3.fromRGB(35, 35, 35)
                })
                AddCorner(Items["Alpha"], CORNER.ColorSwatch)

                Items["AlphaChecker"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = CheckerAsset,
                    ScaleType = Enum.ScaleType.Tile,
                    TileSize = UDim2.new(0, 6, 0, 6),
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow
                })
                AddCorner(Items["AlphaChecker"], CORNER.ColorSwatch)
                
                Items["Fill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 1
                })
                AddCorner(Items["Fill"], CORNER.ColorSwatch)
                
                Items["AlphaGradient"] = Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Fill"].Instance,
                    Rotation = 90,
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    }
                })
                
                Items["AlphaDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Size = UDim2.new(1, 0, 0, 2),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 2
                })
                AddCorner(Items["AlphaDragger"], CORNER.Tiny)
                AddStroke(Items["AlphaDragger"], "Border", 1)
                
                Items["Hue"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -35, 0, 10),
                    Size = UDim2.new(0, 15, 1, -40),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow
                })
                AddCorner(Items["Hue"], CORNER.ColorSwatch)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
                    }
                })
                
                Items["HueDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    Size = UDim2.new(1, 0, 0, 2),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 1
                })
                AddCorner(Items["HueDragger"], CORNER.Tiny)
                AddStroke(Items["HueDragger"], "Border", 1)
                
                Items["Palette"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    Position = UDim2.new(0, 10, 0, 10),
                    Size = UDim2.new(1, -70, 1, -40),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83)
                })
                AddCorner(Items["Palette"], CORNER.ColorSwatch)
                
                Items["Saturation"] = Library:Create("Frame", {
                    Name = "\0",
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 1
                })
                AddCorner(Items["Saturation"], CORNER.ColorSwatch)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Saturation"].Instance,
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                })
                
                Items["Value"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 1,
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                })
                AddCorner(Items["Value"], CORNER.ColorSwatch)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Value"].Instance,
                    Rotation = 90,
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }
                })
                
                Items["PaletteDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(0, 3, 0, 3),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.ColorpickerWindow + 2
                })
                AddCorner(Items["PaletteDragger"], CORNER.Tiny)
                AddStroke(Items["PaletteDragger"], "Border", 1)

                Colorpicker.Items = Items
            end

            local CPFade = CreateFadeController(Items["ColorpickerWindow"].Instance)

            function Colorpicker:SetVisibility(Bool)
                Items["ColorpickerButton"].Instance.Visible = Bool
            end

            function Colorpicker:Update(IsFromAlpha)
                local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                local Alpha = math.clamp(Colorpicker.Alpha or 0, 0, 1)

                Colorpicker.Alpha = Alpha
                Colorpicker.Color = Color3.fromHSV(Hue, Saturation, Value)
                Colorpicker.HexValue = Colorpicker.Color:ToHex()

                Items["ButtonChecker"].Instance.Visible = Alpha > 0.01
                Items["CurrentChecker"].Instance.Visible = Alpha > 0.01

                Items["ColorpickerFill"]:Tween({
                    BackgroundColor3 = Colorpicker.Color,
                    BackgroundTransparency = Alpha
                })
                Items["Glow"]:Tween({
                    ImageColor3 = Colorpicker.Color,
                    ImageTransparency = Library.GlowEnabled and GetAmbientGlowTrans() or 1
                })
                Items["InnerGlow"]:Tween({
                    ImageColor3 = Colorpicker.Color,
                    ImageTransparency = Library.GlowEnabled and GetCoreGlowTrans() or 1
                })
                Items["Palette"]:Tween({BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)})

                Flags[Colorpicker.Flag] = {
                    Alpha = Alpha,
                    Color = Colorpicker.Color,
                    HexValue = Colorpicker.HexValue,
                    Flag = Colorpicker.Flag,
                    Transparency = Alpha
                }

                Items["CurrentColorFill"]:Tween({
                    BackgroundColor3 = Colorpicker.Color,
                    BackgroundTransparency = Alpha
                })
    
                if not IsFromAlpha then 
                    Items["Fill"]:Tween({BackgroundColor3 = Colorpicker.Color})
                end
    
                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Colorpicker.Color, Alpha)
                end
            end

            local ColorpickerWindow = Items["ColorpickerWindow"].Instance
            local ColorpickerButton = Items["ColorpickerButton"].Instance
            local IsSettings = Data.Section and Data.Section.IsSettings

            function Colorpicker:SetOpen(Bool)
                if Colorpicker.IsOpen == Bool then
                    return
                end

                Colorpicker.IsOpen = Bool
                
                if Bool then 
                    for _, Value in Library.OpenFrames do
                        if Value ~= Colorpicker and Value ~= IsSettings then
                            Value:SetOpen(false)
                        end
                    end

                    ColorpickerWindow.Position = Library:PopupPosition(ColorpickerButton, ColorpickerWindow, 6)
                    CPFade:FadeIn(0.2)

                    Library.OpenFrames[Colorpicker] = Colorpicker 
                else
                    CPFade:FadeOut(0.16)

                    if Library.OpenFrames[Colorpicker] then 
                        Library.OpenFrames[Colorpicker] = nil
                    end
                end
            end
    
            local SlidingPalette = false
            local SlidingHue = false
            local SlidingAlpha = false
            local ActiveCPInput = nil
            local CPParentScroll = nil

            local function BeginCPSlide(Input, Mode)
                if ActiveCPInput or Library.IsSliding then
                    return
                end

                ActiveCPInput = Input
                Library.IsSliding = true

                CPParentScroll = FindParentScrollingFrame(Items["ColorpickerButton"].Instance)
                if CPParentScroll then
                    CPParentScroll.ScrollingEnabled = false
                end

                if Mode == "Palette" then
                    SlidingPalette = true
                    Colorpicker:SlidePalette(Input)
                elseif Mode == "Hue" then
                    SlidingHue = true
                    Colorpicker:SlideHue(Input)
                elseif Mode == "Alpha" then
                    SlidingAlpha = true
                    Colorpicker:SlideAlpha(Input)
                end
            end

            local function EndCPSlide()
                if not SlidingPalette and not SlidingHue and not SlidingAlpha then
                    return
                end
                SlidingPalette = false
                SlidingHue = false
                SlidingAlpha = false
                ActiveCPInput = nil

                if CPParentScroll then
                    CPParentScroll.ScrollingEnabled = true
                    CPParentScroll = nil
                end

                task.defer(function()
                    Library.IsSliding = false
                end)
            end
            
            function Colorpicker:SlidePalette(Input)
                if not Input or not SlidingPalette then
                    return
                end
    
                local ValueX = math.clamp(1 - (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local ValueY = math.clamp(1 - (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)
    
                Colorpicker.Saturation = ValueX
                Colorpicker.Value = ValueY
    
                local SlideX = math.clamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local SlideY = math.clamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)
    
                Items["PaletteDragger"]:Tween({Position = UDim2.new(SlideX, 0, SlideY, 0)}, ColorpickerInfo)
                Colorpicker:Update()
            end
    
            function Colorpicker:SlideHue(Input)
                if not Input or not SlidingHue then
                    return
                end

                local ValueY = math.clamp((Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y, 0, 1)
    
                Colorpicker.Hue = ValueY
    
                local SlideY = math.clamp((Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y, 0, 0.99)
    
                Items["HueDragger"]:Tween({Position = UDim2.new(0, 0, SlideY, 0)}, ColorpickerInfo)
                Colorpicker:Update()
            end
    
            function Colorpicker:SlideAlpha(Input)
                if not Input or not SlidingAlpha then
                    return
                end
    
                local ValueY = math.clamp((Input.Position.Y - Items["Alpha"].Instance.AbsolutePosition.Y) / Items["Alpha"].Instance.AbsoluteSize.Y, 0, 1)
    
                Colorpicker.Alpha = ValueY
    
                local SlideY = math.clamp((Input.Position.Y - Items["Alpha"].Instance.AbsolutePosition.Y) / Items["Alpha"].Instance.AbsoluteSize.Y, 0, 0.99)
    
                Items["AlphaDragger"]:Tween({Position = UDim2.new(0, 0, SlideY, 0)}, ColorpickerInfo)
                Colorpicker:Update(true)
            end
    
            function Colorpicker:Set(Color, Alpha)
                if type(Color) == "table" then
                    Color = Color3.fromRGB(Color[1], Color[2], Color[3])
                elseif type(Color) == "string" then
                    Color = Color3.fromHex(Color)
                end 

                Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                Colorpicker.Alpha = math.clamp(Alpha or 0, 0, 1)
    
                local PaletteValueX = math.clamp(1 - Colorpicker.Saturation, 0, 0.99)
                local PaletteValueY = math.clamp(1 - Colorpicker.Value, 0, 0.99)
    
                local AlphaPositionY = math.clamp(Colorpicker.Alpha, 0, 0.99)
                local HuePositionY = math.clamp(Colorpicker.Hue, 0, 0.99)
    
                Items["PaletteDragger"]:Tween({Position = UDim2.new(PaletteValueX, 0, PaletteValueY, 0)}, ColorpickerInfo)
                Items["HueDragger"]:Tween({Position = UDim2.new(0, 0, HuePositionY, 0)}, ColorpickerInfo)
                Items["AlphaDragger"]:Tween({Position = UDim2.new(0, 0, AlphaPositionY, 0)}, ColorpickerInfo)
                Colorpicker:Update()
            end

            Items["ColorpickerButton"]:Connect("MouseButton1Down", function()
                if Library.IsSliding then return end
                Colorpicker:SetOpen(not Colorpicker.IsOpen)
            end)
    
            Items["Palette"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    BeginCPSlide(Input, "Palette")
                end
            end)
    
            Items["Hue"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    BeginCPSlide(Input, "Hue")
                end
            end)
    
            Items["Alpha"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    BeginCPSlide(Input, "Alpha")
                end
            end)
    
            Library:Connect(UserInputService.InputChanged, function(Input)
                if not ActiveCPInput then return end
                if Input.UserInputType == Enum.UserInputType.Touch and Input ~= ActiveCPInput then
                    return
                end
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if SlidingPalette then 
                        Colorpicker:SlidePalette(Input)
                    elseif SlidingHue then
                        Colorpicker:SlideHue(Input)
                    elseif SlidingAlpha then
                        Colorpicker:SlideAlpha(Input)
                    end
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Input == ActiveCPInput or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        EndCPSlide()
                    end
                end
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Colorpicker.IsOpen then
                        if ActiveCPInput or Items["ColorpickerWindow"]:IsMouseOverFrame(Input.Position) or Items["ColorpickerButton"]:IsMouseOverFrame(Input.Position) then 
                            return 
                        end

                        Colorpicker:SetOpen(false)
                    end
                end
            end)

            if Data.Default then
                Colorpicker:Set(Data.Default, Data.Alpha)
            end
    
            SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                Colorpicker:Set(Value, Alpha)
            end

            return Colorpicker, Items 
        end

        Library.CreateKeybind = function(Self, Data)
            local Keybind = {
                Flag = Data.Flag,
                IsOpen = false,

                Key = "",
                Mode = "",
                Value = "",

                Toggled = false,
                Picking = false,

                Items = { },
            }

            local Items = { } do
                Items["KeyButtonOutline"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1
                })
                
                Items["KeyButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["KeyButtonOutline"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "none",
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({BackgroundColor3 = 'Element', TextColor3 = 'Text'})
                AddCorner(Items["KeyButton"], CORNER.Badge)
                AddStroke(Items["KeyButton"], "Outline", 1)
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["KeyButton"].Instance,
                    PaddingBottom = UDim.new(0, 1),
                    PaddingRight = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6)
                })             
                
                Items["KeybindWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    Visible = false,
                    Active = true,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 200, 0, 50),
                    Position = UDim2.new(0.5749104022979736, 0, 0.8196721076965332, 0),
                    BorderSizePixel = 0,
                    ZIndex = Library.ZIndexOrder.KeybindWindow,
                    AutomaticSize = Enum.AutomaticSize.None,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                AddCorner(Items["KeybindWindow"], CORNER.Popup)
                AddStroke(Items["KeybindWindow"], "Outline", 1)

                Items["WindowShadow"] = CreateShadow(Items["KeybindWindow"].Instance, CORNER.Popup, Library.ZIndexOrder.KeybindWindow - 1)

                Items["KeybindContent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    ZIndex = Library.ZIndexOrder.KeybindWindow,
                    AutomaticSize = Enum.AutomaticSize.Y
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["KeybindContent"].Instance,
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["KeybindContent"].Instance,
                    Padding = UDim.new(0, 8)
                })

                local function SyncKeybindSize()
                    local Scale = Library:GetScreenScale()
                    local H = math.ceil(Items["KeybindContent"].Instance.AbsoluteSize.Y / (Scale > 0 and Scale or 1))
                    Items["KeybindWindow"].Instance.Size = UDim2.new(0, 200, 0, H)
                end
                Library:Connect(Items["KeybindContent"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncKeybindSize)
                task.defer(SyncKeybindSize)
                
                Keybind.Items = Items
            end

            Items["KeyButton"]:OnHover(function()
                Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, HoverInInfo)
            end, function()
                Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme.Element}, HoverOutInfo)
            end)

            local KeybindWindow = Items["KeybindWindow"].Instance
            local KeyButton = Items["KeyButton"].Instance
            local IsSettings = Data.Section and Data.Section.IsSettings
            local KBFade = CreateFadeController(KeybindWindow)

            function Keybind:SetOpen(Bool)
                if Keybind.IsOpen == Bool then
                    return
                end

                Keybind.IsOpen = Bool
                
                if Bool then 
                    for _, Value in Library.OpenFrames do 
                        if Value ~= Keybind and Value ~= IsSettings then
                            Value:SetOpen(false)
                        end
                    end

                    KeybindWindow.Position = Library:PopupPosition(KeyButton, KeybindWindow, 6)
                    KBFade:FadeIn(0.2)

                    Library.OpenFrames[Keybind] = Keybind 
                else
                    KBFade:FadeOut(0.16)

                    if Library.OpenFrames[Keybind] then 
                        Library.OpenFrames[Keybind] = nil
                    end
                end
            end
    
            function Keybind:SetMode()
                Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }
    
                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end
            end

            local KeybindObject 

            if Library.KeyList and Data.Name ~= "Menu Keybind" then 
                KeybindObject = Library.KeyList:Add("", "", "")
            end

            local Update = function()
                if KeybindObject then 
                    KeybindObject:Set(Data.Name, Keybind.Mode, Keybind.Value)
                    KeybindObject:SetStatus(Keybind.Toggled)
                end
            end

            local ModeDropdown = Library:Dropdown({
                Name = "Mode",
                Flag = Keybind.Flag .. "ModeDropdown",
                Parent = Items["KeybindContent"],
                Items = { "Toggle", "Hold", "Always" },
                Default = "Toggle",
                Callback = function(Value)
                    Keybind.Mode = Value
                    Keybind:SetMode()

                    if Value == "Always" then 
                        Keybind:Press(true)
                    end

                    Update()
                end
            })

            local ShowInKeybindsList = Library:Toggle({
                Name = "Show in keybinds list",
                Flag = Keybind.Flag .. "ShowInKeybindsList",
                Parent = Items["KeybindContent"],
                Default = true,
                Callback = function(Value)
                    if KeybindObject then 
                        KeybindObject:SetVis(Value)
                        Update()
                    end
                end
            })
    
            function Keybind:Press(Bool)
                if Keybind.Mode == "Toggle" then 
                    Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.Mode == "Hold" then 
                    Keybind.Toggled = Bool
                elseif Keybind.Mode == "Always" then 
                    Keybind.Toggled = true
                end
    
                Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }
    
                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end
    
            function Keybind:Set(Key)
                if string.find(tostring(Key), "Enum") then 
                    if Key == Enum.UserInputType.Touch then
                        return
                    end

                    Keybind.Key = tostring(Key)
    
                    Key = Key.Name == "Backspace" and "none" or Key.Name
    
                    local KeyString = Keys[Keybind.Key] or string.gsub(Key, "Enum.", "") or "none"
                    local TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "none"
    
                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay:lower()
    
                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }
    
                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif type(Key) == "table" then
                    if tostring(Key.Key) == "Enum.UserInputType.Touch" then
                        return
                    end

                    local RealKey = Key.Key == "Backspace" and "none" or Key.Key
                    Keybind.Key = tostring(Key.Key)
    
                    if Key.Mode then
                        Keybind.Mode = Key.Mode
                        Keybind:SetMode()
                    else
                        Keybind.Mode = "Toggle"
                        Keybind:SetMode()
                    end
    
                    local KeyString = Keys[Keybind.Key] or string.gsub(tostring(RealKey), "Enum.", "") or RealKey
                    local TextToDisplay = KeyString and string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "none"
    
                    TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "")
    
                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay:lower()
    
                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end
                    
                    Update()
                elseif table.find({"Toggle", "Hold", "Always"}, Key) then
                    Keybind.Mode = Key
                    Keybind:SetMode()
    
                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                Keybind.Picking = false
            end
    
            local PickToken = 0
            local PickConnection = nil
            local PickFadeTween = nil
            local PickFadeInfo = TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

            local function SetKeyTextSmooth(NewText)
                local Label = Items["KeyButton"].Instance
                if not Label or not Label.Parent then return end
                if Label.Text == NewText then return end

                if PickFadeTween then
                    PickFadeTween:Cancel()
                    PickFadeTween = nil
                end

                PickFadeTween = TweenService:Create(Label, PickFadeInfo, { TextTransparency = 1 })
                PickFadeTween:Play()
                PickFadeTween.Completed:Once(function()
                    if not Label or not Label.Parent then return end
                    Label.Text = NewText
                    PickFadeTween = TweenService:Create(Label, PickFadeInfo, { TextTransparency = 0 })
                    PickFadeTween:Play()
                end)
            end

            Items["KeyButton"]:Connect("MouseButton1Click", function()
                if Library.IsSliding then return end

                if PickConnection then
                    PickConnection:Disconnect()
                    PickConnection = nil
                end

                PickToken += 1
                local MyToken = PickToken
                local PreviousText = (Keybind.Value ~= "" and Keybind.Value:lower()) or "none"

                Keybind.Picking = true
                SetKeyTextSmooth(". . .")

                PickConnection = UserInputService.InputBegan:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.Touch then
                        return
                    end

                    if Input.UserInputType == Enum.UserInputType.Keyboard then
                        Keybind:Set(Input.KeyCode)
                    else
                        Keybind:Set(Input.UserInputType)
                    end

                    PickToken += 1
                    if PickConnection then
                        PickConnection:Disconnect()
                        PickConnection = nil
                    end

                    if PickFadeTween then
                        PickFadeTween:Cancel()
                        PickFadeTween = nil
                    end
                    Items["KeyButton"].Instance.TextTransparency = 0
                end)

                task.delay(3, function()
                    if PickToken ~= MyToken or not Keybind.Picking then return end

                    Keybind.Picking = false
                    if PickConnection then
                        PickConnection:Disconnect()
                        PickConnection = nil
                    end

                    SetKeyTextSmooth(PreviousText)
                end)
            end)
    
            Library:Connect(UserInputService.InputBegan, function(Input, GPE)
                if Keybind.Value == "none" then
                    return
                end
    
                if not GPE and Input.UserInputType ~= Enum.UserInputType.Touch then
                    if tostring(Input.KeyCode) == Keybind.Key then
                        if Keybind.Mode == "Toggle" then 
                            Keybind:Press()
                        elseif Keybind.Mode == "Hold" then 
                            Keybind:Press(true)
                        elseif Keybind.Mode == "Always" then 
                            Keybind:Press(true)
                        end
                    elseif tostring(Input.UserInputType) == Keybind.Key then
                        if Keybind.Mode == "Toggle" then 
                            Keybind:Press()
                        elseif Keybind.Mode == "Hold" then 
                            Keybind:Press(true)
                        elseif Keybind.Mode == "Always" then 
                            Keybind:Press(true)
                        end
                    end
                end

                if (Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch) and Keybind.IsOpen then 
                    if not Items["KeybindWindow"]:IsMouseOverFrame(Input.Position) and not ModeDropdown.Items.OptionHolder:IsMouseOverFrame(Input.Position) then
                        Keybind:SetOpen(false)
                    end
                end
            end)
    
            Library:Connect(UserInputService.InputEnded, function(Input, GPE)
                if GPE or Input.UserInputType == Enum.UserInputType.Touch then
                    return
                end

                if Keybind.Value == "None" then
                    return
                end
    
                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.Mode == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.Mode == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                end
            end)
    
            Items["KeyButton"]:Connect("MouseButton2Down", function()
                if Library.IsSliding then return end
                Keybind:SetOpen(not Keybind.IsOpen)
            end)
    
            if Data.Default then 
                Keybind:Set({
                    Mode = Data.Mode or "Toggle",
                    Key = Data.Default,
                })
            end
    
            SetFlags[Keybind.Flag] = function(Value)
                Keybind:Set(Value)
            end

            return Keybind, Items 
        end

        Library.Watermark = function(Self, Params)
            Params = Params or { }

            local Watermark = {
                Name = Params.Name or Params.name or "Watermark",
                Items = { }
            }

            local Items = { } do 
                Items["Watermark"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.new(0, 94, 0, GuiInset + 10),
                    Size = UDim2.new(0, 0, 0, 38),
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    AutomaticSize = Enum.AutomaticSize.None,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                AddCorner(Items["Watermark"], CORNER.Popup)
                AddStroke(Items["Watermark"], "Outline", 1)

                Items["Watermark"]:MakeDraggable()

                Items["Shadow"] = CreateShadow(Items["Watermark"].Instance, CORNER.Popup, 0, 1, 5)

                Items["Liner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.new(0, 6, 0, 0),
                    Size = UDim2.new(1, -12, 0, 2),
                    BorderSizePixel = 0,
                    ZIndex = 4,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                AddCorner(Items["Liner"], CORNER.Tiny)
                AddRightFadeGradient(Items["Liner"], 0, 0.25, 0.95)
                
                Items["ContentWrap"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                local function SyncWatermarkSize()
                    local Scale = Library:GetScreenScale()
                    local W = math.ceil(Items["ContentWrap"].Instance.AbsoluteSize.X / (Scale > 0 and Scale or 1))
                    Items["Watermark"].Instance.Size = UDim2.new(0, W, 0, 38)
                end
                Library:Connect(Items["ContentWrap"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncWatermarkSize)
                task.defer(SyncWatermarkSize)

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["ContentWrap"].Instance,
                    PaddingTop = UDim.new(0, 7),
                    PaddingBottom = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 6)
                })
                
                Items["Inline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ContentWrap"].Instance,
                    Size = UDim2.new(0, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                AddCorner(Items["Inline"], CORNER.Element)
                AddStroke(Items["Inline"], "Outline", 1, 0.45)
                
                Items["Holder"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Inline"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingRight = UDim.new(0, 9),
                    PaddingLeft = UDim.new(0, 9)
                })
                
                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Library.Theme["Accent"],
                    Text = Watermark.Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Accent'})
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Title"].Instance,
                    PaddingBottom = UDim.new(0, 1)
                })

                Watermark.Items = Items 
            end

            function Watermark:SetVisibility(Bool)
                Items["Watermark"].Instance.Visible = Bool
            end

            function Watermark:SetText(Text)
                Items["Title"].Instance.Text = tostring(Text)
            end
            
            function Watermark:Add(Text)
                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Size = UDim2.new(0, 1, 1, -10),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    BackgroundTransparency = 0.25,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                
                local NewItem = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Text,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = NewItem.Instance,
                    PaddingBottom = UDim.new(0, 1)
                })

                function NewItem:SetText(Text)
                    NewItem.Instance.Text = tostring(Text)
                end

                function NewItem:SetVisibility(Bool)
                    NewItem.Instance.Visible = Bool
                end

                return NewItem
            end

            Self.Watermark = Watermark
            return setmetatable(Watermark, Library)
        end

        local KeybindTweenInfo = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        
        Library.KeybindList = function(Self)
            local KeybindList = {
                Items = {},
                Keys = {}
            }
        
            local Items = {} do
                Items["KeybindList"] = Library:Create("Frame", {
                    Name = "\0", 
                    Parent = Library.Holder.Instance, 
                    AnchorPoint = Vector2.new(0, 0.5), 
                    Position = UDim2.new(0, 10, 0.5, 0), 
                    Size = UDim2.new(0, 34, 0, 46), 
                    ClipsDescendants = false, 
                    BorderSizePixel = 0, 
                    ZIndex = 1,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = "Background"})
                AddCorner(Items["KeybindList"], CORNER.Popup)
                AddStroke(Items["KeybindList"], "Outline", 1)

                Items["KeybindList"]:MakeDraggable()

                Items["Shadow"] = CreateShadow(Items["KeybindList"].Instance, CORNER.Popup, 0, 1, 5)
        
                Items["Liner"] = Library:Create("Frame", {
                    Parent = Items["KeybindList"].Instance, 
                    AnchorPoint = Vector2.new(0, 0), 
                    Position = UDim2.new(0, 6, 0, 0), 
                    Size = UDim2.new(1, -12, 0, 2), 
                    BorderSizePixel = 0, 
                    ZIndex = 4,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = "Accent"})
                AddCorner(Items["Liner"], CORNER.Tiny)
                AddRightFadeGradient(Items["Liner"], 0, 0.25, 0.95)
        
                Items["Inline"] = Library:Create("Frame", {
                    Parent = Items["KeybindList"].Instance, 
                    Size = UDim2.new(0, 8, 0, 24), 
                    Position = UDim2.new(0, 8, 0, 10), 
                    ClipsDescendants = true,
                    BorderSizePixel = 0, 
                    ZIndex = 2,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = "Inline"})
                AddCorner(Items["Inline"], CORNER.Element)
                AddStroke(Items["Inline"], "Outline", 1, 0.45)
        
                Items["Content"] = Library:Create("Frame", {
                    Parent = Items["Inline"].Instance, 
                    BackgroundTransparency = 1, 
                    Position = UDim2.new(0, 0, 0, 0), 
                    Size = UDim2.new(0, 0, 0, 24), 
                    ZIndex = 3,
                    BorderSizePixel = 0
                })
            end
        
            Library.KeyList = KeybindList
            Self.KeybindList = KeybindList
        
            function KeybindList:SetVisibility(Bool)
                Items["KeybindList"].Instance.Visible = Bool
            end
        
            function KeybindList:UpdateSize()
                local Width = 0
                local Y = 6
                local Count = 0
        
                for Index, Value in KeybindList.Keys do
                    if Value.Showing then
                        local RowHeight = 14
        
                        Value.Object.Instance.Visible = true
                        Width = math.max(Width, Value.Object.Instance.TextBounds.X)
        
                        Value.Object:Tween({Position = UDim2.new(0, 8, 0, Y), Size = UDim2.new(0, Value.Object.Instance.TextBounds.X, 0, RowHeight), TextTransparency = 0}, KeybindTweenInfo)
        
                        Y += RowHeight + 4
                        Count += 1
                    end
                end
        
                local TargetHeight = Count > 0 and math.max(24, Y + 5) or 24
        
                Items["Content"].Instance.Size = UDim2.new(0, Width, 0, TargetHeight)
        
                Items["Inline"]:Tween({Size = UDim2.new(0, Width + 16, 0, TargetHeight)}, KeybindTweenInfo)
                Items["KeybindList"]:Tween({Size = UDim2.new(0, Width + 32, 0, TargetHeight + 18)}, KeybindTweenInfo)

                local ActiveKeys = { }

                for Index, Value in KeybindList.Keys do
                    if Value.Showing then
                        table.insert(ActiveKeys, Value.Object.Instance.Text)
                    end
                end
        
                if #ActiveKeys == 0 then 
                    Items["KeybindList"].Instance.Visible = false
                else
                    Items["KeybindList"].Instance.Visible = true
                end
            end
        
            function KeybindList:Add(Name, Mode, Key)
                local NewKeyText = Library:Create("TextLabel", {
                    Parent = Items["Content"].Instance, 
                    FontFace = Library.Font, 
                    TextSize = Library.FontSize, 
                    TextColor3 = Library.Theme["Text"], 
                    Text = Name .. " - " .. Mode .. " [" .. Key .. "]", 
                    BackgroundTransparency = 1, 
                    BorderSizePixel = 0, 
                    ZIndex = 3,
                    Size = UDim2.new(0, 0, 0, 14), 
                    Position = UDim2.new(0, -8, 0, 6), 
                    TextTransparency = 1, 
                    Visible = false, 
                    TextYAlignment = Enum.TextYAlignment.Center, 
                    TextXAlignment = Enum.TextXAlignment.Left
                }):AddToTheme({TextColor3 = "Text"})
        
                local CanShow = true
        
                local NewKey = {
                    Object = NewKeyText,
                    Showing = false
                }
        
                table.insert(KeybindList.Keys, NewKey)
        
                function NewKey:SetVis(Bool)
                    CanShow = Bool

                    if not Bool then
                        NewKey:SetStatus(false)
                    end
                end
        
                function NewKey:Set(Name, Mode, Key)
                    NewKey.Object.Instance.Text = Name .. " - " .. Mode .. " [" .. Key .. "]"
                    KeybindList:UpdateSize()
                end
        
                function NewKey:SetStatus(Bool)
                    Bool = Bool and CanShow
        
                    if NewKey.Showing == Bool then
                        return
                    end
        
                    NewKey.Showing = Bool
        
                    if Bool then
                        NewKeyText.Instance.Visible = true
                        NewKeyText.Instance.Position = UDim2.new(0, 0, 0, NewKeyText.Instance.Position.Y.Offset)
                        NewKeyText.Instance.TextTransparency = 1
        
                        KeybindList:UpdateSize()
                    else
                        NewKeyText:Tween({Position = UDim2.new(0, 0, 0, NewKeyText.Instance.Position.Y.Offset), TextTransparency = 1}, KeybindTweenInfo)
        
                        KeybindList:UpdateSize()
        
                        task.delay(KeybindTweenInfo.Time, function()
                            if not NewKey.Showing then
                                NewKeyText.Instance.Visible = false
                            end
                        end)
                    end
                end
        
                return NewKey
            end
        
            KeybindList:UpdateSize()
            return setmetatable(KeybindList, Library)
        end

        local NotifTweenInfo = TweenInfo.new(Library.NotifAnimation.Time, Enum.EasingStyle[Library.NotifAnimation.Style], Enum.EasingDirection[Library.NotifAnimation.Direction])

        Library.Notification = function(Self, Name, Duration, Color)
            Duration = Duration or 5
            Color = Color or Library.Theme.Accent
        
            local Notification = {
                Duration = Duration,
                Removing = false,
                Items = {}
            }
        
            local Padding = 10
            local Spacing = 8
        
            local function UpdatePositions()
                local Y = GuiInset + Padding + 4
            
                for Index, Value in Library.Notifications do
                    local Height = Value.Items["Notification"].Instance.AbsoluteSize.Y
                    Value.Items["Notification"]:Tween({Position = UDim2.new(0, Padding, 0, Y)}, NotifTweenInfo)
                    Y += Height + Spacing
                end
            end
        
            local Items = {} do
                Items["Notification"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.NotifHolder.Instance,
                    Size = UDim2.new(0, 0, 0, 28),
                    AnchorPoint = Vector2.new(0, 0),
                    Position = UDim2.new(0, -280, 0, GuiInset + Padding + 4),
                    BorderSizePixel = 0,
                    ClipsDescendants = false,
                    ZIndex = 1,
                    AutomaticSize = Enum.AutomaticSize.None,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = "Inline"})
                AddCorner(Items["Notification"], CORNER.Section)
                AddStroke(Items["Notification"], "Outline", 1)

                Items["Shadow"] = CreateShadow(Items["Notification"].Instance, CORNER.Section, 0)
        
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    PaddingRight = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10)
                })
        
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Notification"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 3, 0.5, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = "Text"})
        
                Items["Liner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    Position = UDim2.new(0, -6, 0.5, -8),
                    Size = UDim2.new(0, 2, 0, 16),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Color
                })
                AddCorner(Items["Liner"], CORNER.Tiny)

                Items["LinerGlow"] = CreateGlow(Items["Liner"].Instance, Color, false, 12, 1, GLOW_TRANSPARENCY)
        
                Items["DurationLiner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, -6, 1, -1),
                    Size = UDim2.new(1, 12, 0, 2),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Color
                })
                AddCorner(Items["DurationLiner"], CORNER.Tiny)
                AddRightFadeGradient(Items["DurationLiner"], 0, 0.25, 0.9)
        
                Notification.Items = Items
            end

            local ShadowHolder = Items["Shadow"].Instance
            local SavedShadow = { }
            for _, Child in ShadowHolder:GetChildren() do
                if Child:IsA("Frame") then
                    SavedShadow[Child] = Child.BackgroundTransparency
                end
            end

            local GlowTargetTrans = Library.GlowEnabled and GLOW_TRANSPARENCY or 1
        
            local FadeNotification = function(Transparency)
                Items["Notification"]:Tween({BackgroundTransparency = Transparency}, NotifTweenInfo)
        
                for _, Value in Items["Notification"].Instance:GetDescendants() do
                    if Value == ShadowHolder then
                        continue
                    elseif SavedShadow[Value] then
                        Library:Tween({BackgroundTransparency = Transparency >= 1 and 1 or SavedShadow[Value]}, NotifTweenInfo, Value)
                    elseif Value == Items["LinerGlow"].Instance then
                        Library:Tween({ImageTransparency = Transparency >= 1 and 1 or GlowTargetTrans}, NotifTweenInfo, Value)
                    elseif Value:IsA("TextLabel") then
                        Library:Tween({TextTransparency = Transparency}, NotifTweenInfo, Value)
                    elseif Value:IsA("Frame") then
                        Library:Tween({BackgroundTransparency = Transparency}, NotifTweenInfo, Value)
                    elseif Value:IsA("UIStroke") then
                        Library:Tween({Transparency = Transparency}, NotifTweenInfo, Value)
                    end
                end
            end
        
            table.insert(Library.Notifications, 1, Notification)
            task.wait()

            local Scale = Library:GetScreenScale()
            local TextW = Items["Text"].Instance.TextBounds.X / (Scale > 0 and Scale or 1)
            local Width = math.ceil(TextW + 26)
            local Height = 28
        
            Items["Notification"].Instance.Size = UDim2.new(0, Width, 0, Height)
            Items["Notification"].Instance.BackgroundTransparency = 1
        
            for Index, Value in Items["Notification"].Instance:GetDescendants() do
                if Value == ShadowHolder then
                    continue
                elseif Value == Items["LinerGlow"].Instance then
                    Value.ImageTransparency = 1
                elseif Value:IsA("TextLabel") then
                    Value.TextTransparency = 1
                elseif Value:IsA("Frame") then
                    Value.BackgroundTransparency = 1
                elseif Value:IsA("UIStroke") then
                    Value.Transparency = 1
                end
            end
        
            UpdatePositions()
            FadeNotification(0)
        
            Items["DurationLiner"]:Tween({Size = UDim2.new(0, 0, 0, 2)}, TweenInfo.new(Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out))
        
            task.spawn(function()
                local Tick = tick()
        
                while tick() - Tick < Duration and not Notification.Removing do
                    task.wait(0.05)
                end
        
                if Notification.Removing then return end
                Notification.Removing = true
        
                if not Library then return end 

                for Index, Value in Library.Notifications do
                    if Value == Notification then
                        table.remove(Library.Notifications, Index)
                        break
                    end
                end
        
                Items["Notification"]:Tween({Position = UDim2.new(0, -(Width + Padding + 20), 0, Items["Notification"].Instance.Position.Y.Offset)}, NotifTweenInfo)
                FadeNotification(1)
        
                task.delay(NotifTweenInfo.Time, function()
                    Items["Notification"].Instance:Destroy()
                    UpdatePositions()
                end)
            end)
        
            return Notification
        end
        
        Library.Window = function(Self, Params)
            Params = Params or { }

            local Window = {
                Name = Params.Name or Params.name or "Window",
                Icon = ResolveIcon(Params.Icon or Params.icon),

                IsOpen = true,
                Pages = { },
                Items = { }
            }

            Library.CurrentWindow = Window

            local Items = { } do 
                Library.UIScaleObject = Library:Create("UIScale", {
                    Parent = Library.Holder.Instance,
                    Scale = 1
                })

                Items["Outline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 613, 0, 453),
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                AddCorner(Items["Outline"], CORNER.Window)
                AddStroke(Items["Outline"], "Outline", 1)

                Items["WindowShadow"] = CreateShadow(Items["Outline"].Instance, CORNER.Window, 0)

                Items["Outline"]:MakeDraggable()
                Items["Outline"]:MakeResizeable(Vector2.new(Items["Outline"].Instance.AbsoluteSize.X, Items["Outline"].Instance.AbsoluteSize.Y))
                
                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Outline"].Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    BackgroundTransparency = 1
                })

                Items["TopbarBg"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Size = UDim2.new(1, 0, 0, 32),
                    Position = UDim2.new(0, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    BackgroundTransparency = 0.88,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                AddCorner(Items["TopbarBg"], CORNER.Window)
                AddRightFadeGradient(Items["TopbarBg"], 0.1, 0.55, 1)

                Items["Liner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Size = UDim2.new(1, 0, 0, 2),
                    Position = UDim2.new(0, 0, 0, 32),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                AddRightFadeGradient(Items["Liner"], 0, 0.22, 0.96)
                
                Items["Pages"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 0, 32),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    PaddingRight = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 8)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 34),
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 1, -34),
                    ZIndex = 1,
                    BorderSizePixel = 0
                })

                Items["RightImage"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.new(1, Library.RightImageX, 0, Library.RightImageY),
                    Image = Library.RightImageId,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.new(0, Library.RightImageSize, 0, Library.RightImageSize),
                    ZIndex = 4,
                    ImageTransparency = Library.RightImageEnabled and 0 or 1,
                    Visible = Library.RightImageEnabled
                })

                Window.Items = Items
            end

            local WindowFade = CreateFadeController(Items["Outline"].Instance)

            local function SetBackdrop(Show)
                Library:SetDarkBackdrop(Library.DarkBackdropEnabled)
                Library:SetBlurBackdrop(Library.BlurBackdropEnabled)
            end

            function Window:SetOpen(Bool)
                if Window.IsOpen == Bool then
                    return
                end

                Window.IsOpen = Bool
                SetBackdrop(Bool)

                if Bool then
                    WindowFade:FadeIn(0.24)
                else
                    for _, Value in Library.OpenFrames do 
                        Value:SetOpen(false)
                    end
                    WindowFade:FadeOut(0.18)
                end
            end

            function Window:Center()
                local AbsPos = Items["Outline"].Instance.AbsolutePosition
                Items["Outline"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["Outline"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                    if UserInputService:GetFocusedTextBox() then
                        return
                    end

                    Window:SetOpen(not Window.IsOpen)
                end
            end)

            -- Window Title Icon + Smooth Title Animation
            local BarHeight = 32
            local TitleXOffset = 12
            if Window.Icon then
                Items["TitleIcon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 12, 0, BarHeight / 2),
                    Size = UDim2.new(0, 14, 0, 14),
                    Image = Window.Icon,
                    ImageColor3 = Library.Theme["Accent"],
                    ScaleType = Enum.ScaleType.Fit,
                    ZIndex = 3
                }):AddToTheme({ ImageColor3 = "Accent" })
                TitleXOffset = 32
            end

            local TitleHolder = Library:Create("Frame", {
                Name = "\0",
                Parent = Items["Background"].Instance,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, TitleXOffset, 0, 0),
                Size = UDim2.new(0, #Window.Name * 7 + 12, 0, BarHeight),
                BorderSizePixel = 0,
                ZIndex = 3,
                ClipsDescendants = false
            })

            local Width = 7
            local BaseYScale = 0.5
            local WaveHeightScale = 2.6 / BarHeight
            local WaveSpeed = 2.0
            local WaveSpacing = 0.42
            local WavePhase = 0
            local RainbowPhase = 0
            local SmoothDt = 1 / 60
            local FollowSpeed = 14
            local WasRainbow = false

            -- ตัวแปรสำหรับ type delete
            local TypeTimer = 0
            local TypeCount = #Window.Name
            local TypeState = "wait_full" -- typing / wait_full / deleting / wait_empty
            local TypeSpeed = 0.09
            local DeleteSpeed = 0.06
            local WaitFullTime = 1.4
            local WaitEmptyTime = 0.35

            local Letters = { }

            for Index = 1, #Window.Name do 
                local Letter = Window.Name:sub(Index, Index)

                local NewLetter = Library:Create("TextLabel", {
                    Name = "\0",
                    Size = UDim2.new(0, Width, 0, 14),
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, (Index - 1) * Width, BaseYScale, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = Letter,
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    ZIndex = 3,
                    Parent = TitleHolder.Instance
                }):AddToTheme({TextColor3 = 'Accent'})

                Letters[Index] = {
                    Inst = NewLetter.Instance,
                    X = (Index - 1) * Width,
                    CurrentY = BaseYScale
                }
            end

            Library:Connect(RunService.RenderStepped, function(dt)
                if not Window.IsOpen then return end

                local ClampedDt = math.min(dt, 0.05)
                SmoothDt += (ClampedDt - SmoothDt) * 0.15
                local Alpha = 1 - math.exp(-FollowSpeed * ClampedDt)

                local AnimOn = Library.TitleAnimationEnabled
                local Mode = Library.TitleAnimationMode or "default"

                if AnimOn and Mode == "default" then
                    WavePhase += SmoothDt * WaveSpeed
                elseif AnimOn and Mode == "type delete" then
                    TypeTimer += ClampedDt
                    if TypeState == "typing" then
                        if TypeTimer >= TypeSpeed then
                            TypeTimer = 0
                            TypeCount += 1
                            if TypeCount >= #Letters then
                                TypeCount = #Letters
                                TypeState = "wait_full"
                            end
                        end
                    elseif TypeState == "wait_full" then
                        if TypeTimer >= WaitFullTime then
                            TypeTimer = 0
                            TypeState = "deleting"
                        end
                    elseif TypeState == "deleting" then
                        if TypeTimer >= DeleteSpeed then
                            TypeTimer = 0
                            TypeCount -= 1
                            if TypeCount <= 0 then
                                TypeCount = 0
                                TypeState = "wait_empty"
                            end
                        end
                    elseif TypeState == "wait_empty" then
                        if TypeTimer >= WaitEmptyTime then
                            TypeTimer = 0
                            TypeState = "typing"
                        end
                    end
                end

                local RainbowOn = Library.TitleRainbowPastel
                if RainbowOn then
                    RainbowPhase += SmoothDt * 0.35
                end

                for Index = 1, #Letters do 
                    local Data = Letters[Index]
                    local TargetY = BaseYScale

                    if AnimOn and Mode == "default" then
                        TargetY = BaseYScale + (math.sin(WavePhase - (Index * WaveSpacing)) * WaveHeightScale)
                        Data.Inst.TextTransparency = 0
                    elseif AnimOn and Mode == "type delete" then
                        Data.Inst.TextTransparency = (Index <= TypeCount) and 0 or 1
                    else
                        Data.Inst.TextTransparency = 0
                    end

                    Data.CurrentY += (TargetY - Data.CurrentY) * Alpha
                    Data.Inst.Position = UDim2.new(0, Data.X, Data.CurrentY, 0)

                    if RainbowOn then
                        local Hue = (RainbowPhase - (Index * 0.065)) % 1
                        Data.Inst.TextColor3 = Color3.fromHSV(Hue, 0.38, 1)
                    elseif WasRainbow then
                        Data.Inst.TextColor3 = Library.Theme["Accent"]
                    end
                end

                if Items["TitleIcon"] then
                    if RainbowOn then
                        local Hue = RainbowPhase % 1
                        Items["TitleIcon"].Instance.ImageColor3 = Color3.fromHSV(Hue, 0.38, 1)
                    elseif WasRainbow then
                        Items["TitleIcon"].Instance.ImageColor3 = Library.Theme["Accent"]
                    end
                end

                WasRainbow = RainbowOn
            end)

            -- Mobile Toggle UI (ซ้ายบน - ขึ้นเฉพาะมือถือ)
            if IsMobile then
                local MobileToggle = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Library.NotifHolder.Instance,
                    Position = UDim2.new(0, 10, 0, GuiInset + 10),
                    Size = UDim2.new(0, 74, 0, 28),
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({ BackgroundColor3 = "Background" })
                AddCorner(MobileToggle, CORNER.Popup)
                AddStroke(MobileToggle, "Outline", 1)

                CreateShadow(MobileToggle.Instance, CORNER.Popup, 0, 1, 5)

                local MobileLiner = Library:Create("Frame", {
                    Parent = MobileToggle.Instance,
                    Size = UDim2.new(1, -12, 0, 2),
                    Position = UDim2.new(0, 6, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({ BackgroundColor3 = "Accent" })
                AddCorner(MobileLiner, CORNER.Tiny)
                AddRightFadeGradient(MobileLiner, 0, 0.25, 0.92)

                local MobileLabel = Library:Create("TextLabel", {
                    Parent = MobileToggle.Instance,
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextColor3 = Library.Theme["Accent"],
                    Text = "menu",
                    Size = UDim2.new(1, 0, 1, -2),
                    Position = UDim2.new(0, 0, 0, 2),
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                }):AddToTheme({ TextColor3 = "Accent" })

                local MDragging = false
                local MMoved = false
                local MDragStart, MStartPos

                MobileToggle:Connect("InputBegan", function(Input)
                    if Library.IsSliding then return end
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        MDragging = true
                        MMoved = false
                        MDragStart = Input.Position
                        MStartPos = MobileToggle.Instance.Position
                    end
                end)

                Library:Connect(UserInputService.InputChanged, function(Input)
                    if MDragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
                        local Delta = Input.Position - MDragStart
                        if Delta.Magnitude > 5 then
                            MMoved = true
                            local Screen = Library.NotifHolder.Instance.AbsoluteSize
                            local NewX = math.clamp(MStartPos.X.Offset + Delta.X, 4, Screen.X - 78)
                            local NewY = math.clamp(MStartPos.Y.Offset + Delta.Y, 4, Screen.Y - 32)
                            MobileToggle:Tween(
                                { Position = UDim2.new(0, NewX, 0, NewY) },
                                TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                            )
                        end
                    end
                end)

                Library:Connect(UserInputService.InputEnded, function(Input)
                    if MDragging and (Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch) then
                        MDragging = false
                        if not MMoved then
                            Window:SetOpen(not Window.IsOpen)
                            MobileLabel:Tween(
                                { TextColor3 = Window.IsOpen and Library.Theme["Accent"] or Library.Theme["Inactive Text"] },
                                TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                            )
                            MobileLiner:Tween(
                                { BackgroundTransparency = Window.IsOpen and 0 or 0.65 },
                                TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                            )
                        end
                    end
                end)

                Window.MobileToggle = MobileToggle
            end

            Window:Center()
            return setmetatable(Window, Library)
        end

        local PageInfo = TweenInfo.new(Library.TabAnimation.Time, Enum.EasingStyle[Library.TabAnimation.Style], Enum.EasingDirection[Library.TabAnimation.Direction])

        Library.Page = function(Self, Params)
            Params = Params or { }

            local Page = {
                Name = Params.Name or Params.name or "Page",
                Icon = ResolveIcon(Params.Icon or Params.icon),

                Window = Self,
                ColumnsData = { },
                Items = { },
                Active = false,
                Debounce = false
            }

            local Items = { } do 
                Items["Inactive"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Page.Window.Items["Pages"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = Page.Icon and "" or Page.Name,
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 0, 0, 20),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                if Page.Icon then
                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["Icon"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Inactive"].Instance,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 12, 0, 12),
                        Image = Page.Icon,
                        ImageColor3 = Library.Theme["Inactive Text"],
                        ScaleType = Enum.ScaleType.Fit,
                        LayoutOrder = 1,
                        ZIndex = 3
                    }):AddToTheme({ ImageColor3 = "Inactive Text" })

                    Items["TabText"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Parent = Items["Inactive"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Page.Name,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 2,
                        ZIndex = 3,
                        AutomaticSize = Enum.AutomaticSize.XY
                    }):AddToTheme({ TextColor3 = "Inactive Text" })
                end
                
                Items["Page"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.UnusedHolder.Instance,
                    BackgroundTransparency = 1,
                    Visible = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalFlex = Enum.UIFlexAlignment.Fill
                })
                
                Items["LeftColumn"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    ScrollBarImageColor3 = Library.Theme["Outline"],
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    ScrollBarImageTransparency = 0.6,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 100, 0, 100),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0)
                }):AddToTheme({ScrollBarImageColor3 = 'Outline'})
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["LeftColumn"].Instance,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["LeftColumn"].Instance,
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 4),
                    PaddingLeft = UDim.new(0, 12)
                })                

                Items["RightColumn"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    ScrollBarImageColor3 = Library.Theme["Outline"],
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    ScrollBarImageTransparency = 0.6,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 100, 0, 100),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0)
                }):AddToTheme({ScrollBarImageColor3 = 'Outline'})
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["RightColumn"].Instance,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["RightColumn"].Instance,
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 4)
                })

                Page.ColumnsData[1] = Items["LeftColumn"]
                Page.ColumnsData[2] = Items["RightColumn"]

                Page.Items = Items
            end

            local function SetTabColor(ThemeKey, Info)
                if Page.Icon then
                    Items["TabText"]:ChangeItemTheme({ TextColor3 = ThemeKey })
                    Items["TabText"]:Tween({ TextColor3 = Library.Theme[ThemeKey] }, Info)
                    Items["Icon"]:ChangeItemTheme({ ImageColor3 = ThemeKey })
                    Items["Icon"]:Tween({ ImageColor3 = Library.Theme[ThemeKey] }, Info)
                else
                    Items["Inactive"]:ChangeItemTheme({ TextColor3 = ThemeKey })
                    Items["Inactive"]:Tween({ TextColor3 = Library.Theme[ThemeKey] }, Info)
                end
            end

            Items["Inactive"]:OnHover(function()
                if Page.Active then return end 
                if Page.Icon then
                    Items["TabText"]:Tween({ TextColor3 = Library.Theme.Text }, HoverInInfo)
                    Items["Icon"]:Tween({ ImageColor3 = Library.Theme.Text }, HoverInInfo)
                else
                    Items["Inactive"]:Tween({ TextColor3 = Library.Theme.Text }, HoverInInfo)
                end
            end, function()
                if Page.Active then return end 
                if Page.Icon then
                    Items["TabText"]:Tween({ TextColor3 = Library.Theme["Inactive Text"] }, HoverOutInfo)
                    Items["Icon"]:Tween({ ImageColor3 = Library.Theme["Inactive Text"] }, HoverOutInfo)
                else
                    Items["Inactive"]:Tween({ TextColor3 = Library.Theme["Inactive Text"] }, HoverOutInfo)
                end
            end)

            function Page:Turn()
                local Old = Page.Window.Current 

                if Old == Page then return end
                if Page.Debounce then return end
                if Old and Old.Debounce then return end

                Page.Debounce = true 
                
                if Old then 
                    if Old.Icon then
                        Old.Items["TabText"]:ChangeItemTheme({ TextColor3 = "Inactive Text" })
                        Old.Items["TabText"]:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
                        Old.Items["Icon"]:ChangeItemTheme({ ImageColor3 = "Inactive Text" })
                        Old.Items["Icon"]:Tween({ ImageColor3 = Library.Theme["Inactive Text"] })
                    else
                        Old.Items["Inactive"]:ChangeItemTheme({ TextColor3 = "Inactive Text" })
                        Old.Items["Inactive"]:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
                    end
                    Old.Items["Page"]:Tween({ Position = UDim2.new(-0.06, 0, 0, 0) }, PageInfo)
                    Old.Items["Page"].Instance.Visible = false
                    Old.Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                    Old.Active = false
                end

                Items["Page"].Instance.Position = UDim2.new(0.06, 0, 0, 0)
                Items["Page"].Instance.Parent = Page.Window.Items["Content"].Instance
                Items["Page"].Instance.Visible = true

                SetTabColor("Accent")

                Items["Page"]:Tween({ Position = UDim2.new(0, 0, 0, 0) }, PageInfo)

                task.delay(0.12, function()
                    Page.Debounce = false
                end)

                Page.Window.Current = Page
                Page.Active = true
            end

            Items["Inactive"]:Connect("MouseButton1Down", function()
                if Library.IsSliding then return end
                Page:Turn()
            end)

            if #Page.Window.Pages == 0 then 
                Page:Turn()
            end

            table.insert(Page.Window.Pages, Page)
            return setmetatable(Page, Library)
        end

        Library.Section = function(Self, Params)
            Params = Params or { } 

            local Section = {
                Name = Params.Name or Params.name or "Section",
                Side = Params.Side or Params.side or 1,
                Icon = ResolveIcon(Params.Icon or Params.icon),

                Window = Self.Window,
                Page = Self,
                Items = { },
            }

            local Items = { } do 
                Items["Section"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Section.Page.ColumnsData[Section.Side].Instance,
                    Size = UDim2.new(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                AddCorner(Items["Section"], CORNER.Section)
                AddStroke(Items["Section"], "Outline", 1, 0.25)

                Items["Header"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Section"].Instance,
                    Size = UDim2.new(1, 0, 0, 22),
                    Position = UDim2.new(0, 0, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.9,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                AddCorner(Items["Header"], CORNER.Section)
                AddRightFadeGradient(Items["Header"], 0.1, 0.6, 1)

                Items["HeaderLine"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Section"].Instance,
                    Size = UDim2.new(1, -16, 0, 1),
                    Position = UDim2.new(0, 8, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                AddRightFadeGradient(Items["HeaderLine"], 0.2, 0.55, 1)

                local TextXOffset = 10
                if Section.Icon then
                    Items["Icon"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Section"].Instance,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 9, 0, 11),
                        Size = UDim2.new(0, 12, 0, 12),
                        Image = Section.Icon,
                        ImageColor3 = Library.Theme["Accent"],
                        ScaleType = Enum.ScaleType.Fit
                    }):AddToTheme({ ImageColor3 = "Accent" })
                    TextXOffset = 26
                end
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Section"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Section.Name,
                    Position = UDim2.new(0, TextXOffset, 0, 0),
                    Size = UDim2.new(1, -(TextXOffset + 10), 0, 22),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Section"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 9, 0, 29),
                    Size = UDim2.new(1, -18, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    Padding = UDim.new(0, 9),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Section"].Instance,
                    PaddingBottom = UDim.new(0, 10)
                })                

                Section.Items = Items
            end 

            function Section:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            return setmetatable(Section, Library)
        end

        Library.Toggle = function(Self, Params)
            Params = Params or { }

            local Toggle = {
                Name = Params.Name or Params.name or "Toggle",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or false,
                Risky = Params.Risky or Params.risky or false,
                Callback = Params.Callback or Params.callback or function() end,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = false,
                ColorpickerCount = 0,
                MaxColorpickers = 3,
                Items = { }
            }

            local Parent = Params.Parent or Toggle.Section.Items["Content"]
            local FadeInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

            local Items = { } do 
                Items["Toggle"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 14),
                    BorderSizePixel = 0
                })
                
                Items["Outline"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Toggle"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(0, 11, 0, 11),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Library.Theme["Border"]
                }):AddToTheme({BackgroundColor3 = 'Border'})
                AddCorner(Items["Outline"], CORNER.Toggle)

                Items["Glow"] = CreateGlow(
                    Items["Outline"].Instance,
                    Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Accent"],
                    false,
                    16,
                    1,
                    GLOW_TRANSPARENCY,
                    true
                )
                Items["Glow"]:AddToTheme({ ImageColor3 = Toggle.Risky and "Risky" or "Accent" })
                Library:RegisterGlow(Items["Glow"], function()
                    return Toggle.Value
                end, GLOW_TRANSPARENCY)
                
                Items["Inline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Outline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                AddCorner(Items["Inline"], CORNER.Tiny)
                
                Items["Indicator"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Inline"].Instance,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BorderSizePixel = 0,
                    ZIndex = 4,
                    BackgroundColor3 = Library.Theme["Element 2"]
                }):AddToTheme({BackgroundColor3 = 'Element 2'})
                AddCorner(Items["Indicator"], CORNER.Tiny)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Indicator"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163))
                    }
                })

                Items["AccentFill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Outline"].Instance,
                    Position = UDim2.new(0, 2, 0, 2),
                    Size = UDim2.new(1, -4, 1, -4),
                    BorderSizePixel = 0,
                    ZIndex = 5,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = Toggle.Risky and 'Risky' or 'Accent'})
                AddCorner(Items["AccentFill"], CORNER.Toggle)

                Items["GlowRing"] = AddStroke(Items["AccentFill"], Toggle.Risky and "Risky" or "Accent", 1, 1)

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["AccentFill"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(178, 178, 188))
                    }
                })

                Items["TextHolder"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 18, 0.5, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["TextHolder"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Items["Text"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["TextHolder"].Instance,
                    LayoutOrder = 1,
                    TextColor3 = Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Text"],
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = Toggle.Risky and 'Risky' or 'Text'})
                Items["Text"].Instance.Text = Toggle.Name

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Text"].Instance,
                    PaddingBottom = UDim.new(0, 1)
                })

                Items["Colorpickers"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["TextHolder"].Instance,
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Colorpickers"].Instance,
                    PaddingLeft = UDim.new(0, 4)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Colorpickers"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Items["SubElements"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                
            
                Toggle.Items = Items
            end

            local function OnHoverEnter()
                if Toggle.Value then return end 
                Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, HoverInInfo)
                Items["Text"]:Tween({TextColor3 = Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Text"]}, HoverInInfo)
            end

            local function OnHoverLeave()
                if Toggle.Value then return end 
                Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Element 2"]}, HoverOutInfo)
                Items["Text"]:Tween({TextColor3 = Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Inactive Text"]}, HoverOutInfo)
            end

            Items["Outline"]:OnHover(OnHoverEnter, OnHoverLeave)
            Items["Text"]:OnHover(OnHoverEnter, OnHoverLeave)

            local function ApplyVisual(Obj, Props, Instant)
                if Instant then
                    for Prop, Val in Props do
                        Obj.Instance[Prop] = Val
                    end
                else
                    Obj:Tween(Props, FadeInfo)
                end
            end

            local function RefreshToggleVisual(Instant)
                local Bool = Toggle.Value
                local GlowOn = Library.GlowEnabled

                if Bool then
                    ApplyVisual(Items["Outline"], {BackgroundTransparency = 1}, Instant)
                    ApplyVisual(Items["Inline"], {BackgroundTransparency = 1}, Instant)
                    ApplyVisual(Items["Indicator"], {BackgroundTransparency = 1}, Instant)
                    ApplyVisual(Items["AccentFill"], {
                        BackgroundTransparency = 0,
                        Position = UDim2.new(0, 0, 0, 0),
                        Size = UDim2.new(1, 0, 1, 0)
                    }, Instant)
                    ApplyVisual(Items["GlowRing"], {Transparency = GlowOn and 0.38 or 1}, Instant)
                    ApplyVisual(Items["Glow"], {ImageTransparency = GlowOn and GLOW_TRANSPARENCY or 1}, Instant)
                    Items["Text"]:ChangeItemTheme({TextColor3 = Toggle.Risky and 'Risky' or 'Text'})
                    ApplyVisual(Items["Text"], {TextColor3 = Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Text"]}, Instant)
                else
                    ApplyVisual(Items["Outline"], {BackgroundTransparency = 0}, Instant)
                    ApplyVisual(Items["Inline"], {BackgroundTransparency = 0}, Instant)
                    ApplyVisual(Items["Indicator"], {BackgroundTransparency = 0, BackgroundColor3 = Library.Theme["Element 2"]}, Instant)
                    ApplyVisual(Items["AccentFill"], {
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 2, 0, 2),
                        Size = UDim2.new(1, -4, 1, -4)
                    }, Instant)
                    ApplyVisual(Items["GlowRing"], {Transparency = 1}, Instant)
                    ApplyVisual(Items["Glow"], {ImageTransparency = 1}, Instant)
                    Items["Text"]:ChangeItemTheme({TextColor3 = Toggle.Risky and 'Risky' or 'Inactive Text'})
                    ApplyVisual(Items["Text"], {TextColor3 = Toggle.Risky and Library.Theme["Risky"] or Library.Theme["Inactive Text"]}, Instant)
                end
            end

            table.insert(Library.ToggleUpdaters, function()
                RefreshToggleVisual(false)
            end)

            function Toggle:Set(Bool, Instant)
                Toggle.Value = Bool 
                RefreshToggleVisual(Instant)

                Flags[Toggle.Flag] = Bool
                Library:SafeCall(Toggle.Callback, Bool)
            end

            function Toggle:SetVisibility(Bool)
                Items["Toggle"].Instance.Visible = Bool 
            end

            function Toggle:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Toggle:Colorpicker(Data)
                if Toggle.ColorpickerCount >= Toggle.MaxColorpickers then
                    warn("[Library] Toggle '" .. tostring(Toggle.Name) .. "' รองรับ Colorpicker สูงสุด " .. tostring(Toggle.MaxColorpickers) .. " อัน")
                    return nil
                end

                Toggle.ColorpickerCount += 1
                Data = Data or { }

                local Colorpicker = {
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or (Toggle.Name .. "_" .. Toggle.ColorpickerCount)),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or 0,

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local NewColorpicker = Library:CreateColorpicker({
                    Parent = Items["Colorpickers"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Toggle:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Name = Data.Name or Data.name or Toggle.Name,
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                    Default = Data.Default or Data.default or nil,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle",

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Name = Keybind.Name,
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            function Toggle:Settings(Data)
                Data = Data or { }

                local Settings = {
                    Name = Data.Name or Data.name or (Toggle.Name .. " Settings"),
                    Width = Data.Width or Data.width or 220,
                    IsOpen = false,
                    ChildPopups = { },
                    Items = { },

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local SettingsZIndex = Library.ZIndexOrder.SettingsWindow
                local SItems = { } do
                    SItems["Button"] = Library:Create("ImageButton", {
                        Name = "\0",
                        Parent = Items["SubElements"].Instance,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Image = "rbxthumb://type=Asset&id=73566939569493&w=420&h=420",
                        ImageColor3 = Library.Theme["Inactive Text"],
                        ScaleType = Enum.ScaleType.Fit,
                        Size = UDim2.new(0, 12, 0, 12),
                        LayoutOrder = 99
                    }):AddToTheme({ ImageColor3 = "Inactive Text" })

                    SItems["Window"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Library.Holder.Instance,
                        Visible = false,
                        Active = true,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Position = UDim2.new(0, 0, 0, 0),
                        Size = UDim2.new(0, Settings.Width, 0, 0),
                        BorderSizePixel = 0,
                        ZIndex = SettingsZIndex,
                        AutomaticSize = Enum.AutomaticSize.None,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({ BackgroundColor3 = "Background" })
                    AddCorner(SItems["Window"], CORNER.Popup)
                    AddStroke(SItems["Window"], "Outline", 1)

                    SItems["Shadow"] = CreateShadow(SItems["Window"].Instance, CORNER.Popup, SettingsZIndex - 1)

                    SItems["Liner"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = SItems["Window"].Instance,
                        Size = UDim2.new(1, -12, 0, 2),
                        Position = UDim2.new(0, 6, 0, 0),
                        ZIndex = SettingsZIndex + 1,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({ BackgroundColor3 = "Accent" })
                    AddCorner(SItems["Liner"], CORNER.Tiny)
                    AddRightFadeGradient(SItems["Liner"], 0, 0.25, 0.94)

                    SItems["Inline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = SItems["Window"].Instance,
                        Position = UDim2.new(0, 6, 0, 8),
                        Size = UDim2.new(1, -12, 0, 0),
                        BorderSizePixel = 0,
                        ZIndex = SettingsZIndex,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({ BackgroundColor3 = "Inline" })
                    AddCorner(SItems["Inline"], CORNER.Section)
                    AddStroke(SItems["Inline"], "Outline", 1, 0.4)

                    local function SyncSettingsSize()
                        local Scale = Library:GetScreenScale()
                        local H = math.ceil(SItems["Inline"].Instance.AbsoluteSize.Y / (Scale > 0 and Scale or 1)) + 14
                        SItems["Window"].Instance.Size = UDim2.new(0, Settings.Width, 0, H)
                    end
                    Library:Connect(SItems["Inline"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncSettingsSize)
                    task.defer(SyncSettingsSize)

                    SItems["Content"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = SItems["Inline"].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        BorderSizePixel = 0,
                        ZIndex = SettingsZIndex + 1,
                        AutomaticSize = Enum.AutomaticSize.Y
                    })

                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = SItems["Content"].Instance,
                        PaddingTop = UDim.new(0, 8),
                        PaddingBottom = UDim.new(0, 8),
                        PaddingRight = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 8)
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = SItems["Content"].Instance,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Settings.Items = SItems
                end

                local SettingsFade = CreateFadeController(SItems["Window"].Instance)
                local SettingsProxy = {
                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    IsSettings = Settings,
                    Items = { Content = SItems["Content"] }
                }

                local function ElevateZIndex(RootObj, BaseZ)
                    for _, Obj in RootObj:GetDescendants() do
                        if Obj:IsA("GuiObject") and Obj.ZIndex < BaseZ then
                            Obj.ZIndex = BaseZ + Obj.ZIndex
                        end
                    end
                end

                local function UpdateSettingsIcon(ThemeKey)
                    SItems["Button"]:ChangeItemTheme({ ImageColor3 = ThemeKey })
                    SItems["Button"]:Tween({ ImageColor3 = Library.Theme[ThemeKey] }, FadeInfo)
                end

                SItems["Button"]:OnHover(function()
                    if Settings.IsOpen then return end
                    SItems["Button"]:Tween({ ImageColor3 = Library.Theme["Text"] }, HoverInInfo)
                end, function()
                    if Settings.IsOpen then return end
                    SItems["Button"]:Tween({ ImageColor3 = Library.Theme["Inactive Text"] }, HoverOutInfo)
                end)

                function Settings:SetOpen(Bool)
                    if Settings.IsOpen == Bool then
                        return
                    end

                    Settings.IsOpen = Bool

                    if Bool then
                        for _, Value in Library.OpenFrames do
                            if Value ~= Settings then
                                Value:SetOpen(false)
                            end
                        end

                        SettingsFade:SyncGlow(Library.GlowEnabled)
                        SItems["Window"].Instance.Position = Library:PopupPosition(SItems["Button"].Instance, SItems["Window"].Instance, 6)
                        SettingsFade:FadeIn(0.22)
                        UpdateSettingsIcon("Accent")

                        Library.OpenFrames[Settings] = Settings
                    else
                        for _, Child in Settings.ChildPopups do
                            if Child and Child.IsOpen then
                                Child:SetOpen(false)
                            end
                        end

                        SettingsFade:FadeOut(0.16)
                        UpdateSettingsIcon("Inactive Text")

                        if Library.OpenFrames[Settings] then
                            Library.OpenFrames[Settings] = nil
                        end
                    end
                end

                function Settings:Toggle(Params)
                    Params = Params or { }
                    Params.Parent = SItems["Content"]
                    local NewToggle = Library.Toggle(SettingsProxy, Params)
                    if NewToggle and NewToggle.Items and NewToggle.Items["Toggle"] then
                        ElevateZIndex(NewToggle.Items["Toggle"].Instance, SettingsZIndex + 1)
                    end
                    return NewToggle
                end

                function Settings:Slider(Params)
                    Params = Params or { }
                    Params.Parent = SItems["Content"]
                    local NewSlider = Library.Slider(SettingsProxy, Params)
                    if NewSlider and NewSlider.Items and NewSlider.Items["Slider"] then
                        ElevateZIndex(NewSlider.Items["Slider"].Instance, SettingsZIndex + 1)
                    end
                    return NewSlider
                end

                function Settings:Textbox(Params)
                    Params = Params or { }
                    Params.Parent = SItems["Content"]
                    local NewTextbox = Library.Textbox(SettingsProxy, Params)
                    if NewTextbox and NewTextbox.Items and NewTextbox.Items["Textbox"] then
                        ElevateZIndex(NewTextbox.Items["Textbox"].Instance, SettingsZIndex + 1)
                    end
                    return NewTextbox
                end

                function Settings:Colorpicker(Params)
                    Params = Params or { }
                    local RowLabel = Library.Label(SettingsProxy, {
                        Name = Params.Name or Params.name or "Color",
                        Parent = SItems["Content"]
                    })
                    local NewCP = RowLabel:Colorpicker({
                        Name = Params.Name or Params.name,
                        Flag = Params.Flag or Params.flag or (Toggle.Name .. "_" .. (Params.Name or Params.name or "Color")),
                        Default = Params.Default or Params.default or Color3.fromRGB(255, 255, 255),
                        Alpha = Params.Alpha or Params.alpha or 0,
                        Callback = Params.Callback or Params.callback or function() end
                    })
                    if RowLabel and RowLabel.Items and RowLabel.Items["Label"] then
                        ElevateZIndex(RowLabel.Items["Label"].Instance, SettingsZIndex + 1)
                    end
                    if NewCP then
                        table.insert(Settings.ChildPopups, NewCP)
                    end
                    return NewCP
                end

                function Settings:Keybind(Params)
                    Params = Params or { }
                    local RowLabel = Library.Label(SettingsProxy, {
                        Name = Params.Name or Params.name or "Keybind",
                        Parent = SItems["Content"]
                    })
                    local NewKB = RowLabel:Keybind({
                        Name = Params.Name or Params.name or (Toggle.Name .. " Keybind"),
                        Flag = Params.Flag or Params.flag or (Toggle.Name .. "_" .. (Params.Name or Params.name or "Keybind")),
                        Default = Params.Default or Params.default or nil,
                        Mode = Params.Mode or Params.mode or "Toggle",
                        Callback = Params.Callback or Params.callback or function() end
                    })
                    if RowLabel and RowLabel.Items and RowLabel.Items["Label"] then
                        ElevateZIndex(RowLabel.Items["Label"].Instance, SettingsZIndex + 1)
                    end
                    if NewKB then
                        table.insert(Settings.ChildPopups, NewKB)
                    end
                    return NewKB
                end

                function Settings:Dropdown(Params)
                    Params = Params or { }
                    Params.Parent = SItems["Content"]
                    local NewDropdown = Library.Dropdown(SettingsProxy, Params)
                    if NewDropdown and NewDropdown.Items and NewDropdown.Items["Dropdown"] then
                        ElevateZIndex(NewDropdown.Items["Dropdown"].Instance, SettingsZIndex + 1)
                    end
                    if NewDropdown then
                        table.insert(Settings.ChildPopups, NewDropdown)
                    end
                    return NewDropdown
                end

                SItems["Button"]:Connect("MouseButton1Down", function()
                    if Library.IsSliding then return end
                    Settings:SetOpen(not Settings.IsOpen)
                end)

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        if not Settings.IsOpen or Library.IsSliding then return end

                        if SItems["Window"]:IsMouseOverFrame(Input.Position) or SItems["Button"]:IsMouseOverFrame(Input.Position) then
                            return
                        end

                        for _, Child in Settings.ChildPopups do
                            if Child and Child.IsOpen then
                                if Child.Items["ColorpickerWindow"] and Child.Items["ColorpickerWindow"]:IsMouseOverFrame(Input.Position) then
                                    return
                                end
                                if Child.Items["KeybindWindow"] and Child.Items["KeybindWindow"]:IsMouseOverFrame(Input.Position) then
                                    return
                                end
                                if Child.Items["OptionHolder"] and Child.Items["OptionHolder"]:IsMouseOverFrame(Input.Position) then
                                    return
                                end
                            end
                        end

                        Settings:SetOpen(false)
                    end
                end)

                return setmetatable(Settings, Library)
            end

            local function OnToggleClick()
                if Library.IsSliding then
                    return
                end
                Toggle:Set(not Toggle.Value)
            end

            Items["Outline"]:Connect("MouseButton1Down", OnToggleClick)
            Items["Text"]:Connect("MouseButton1Down", OnToggleClick)

            Toggle:Set(Toggle.Default, true)

            SetFlags[Toggle.Flag] = function(Value)
                Toggle:Set(Value)
            end

            return setmetatable(Toggle, Library)
        end

        Library.Button = function(Self, Params)
            Params = Params or { }

            local Button = {
                Name = Params.Name or Params.name or "Button",
                Icon = ResolveIcon(Params.Icon or Params.icon),
                Risky = Params.Risky or Params.risky or false,
                Callback = Params.Callback or Params.callback or function() end,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,
                Items = { },

                Confirming = false,
                ConfirmToken = 0
            }

            local Parent = Params.Parent or Button.Section.Items["Content"]

            local Items = { } do 
                Items["Button"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1
                })
                
                Items["RealButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Button"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({BackgroundColor3 = 'Element'})
                AddCorner(Items["RealButton"], CORNER.Element)
                Items["Stroke"] = AddStroke(Items["RealButton"], "Outline", 1)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["RealButton"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 220))
                    }
                })

                if Button.Icon then
                    Items["ContentWrap"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["RealButton"].Instance,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(0, 0, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        ZIndex = 2
                    })

                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = Items["ContentWrap"].Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        Padding = UDim.new(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Items["Icon"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["ContentWrap"].Instance,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 12, 0, 12),
                        Image = Button.Icon,
                        ImageColor3 = Button.Risky and Library.Theme["Risky"] or Library.Theme["Text"],
                        ScaleType = Enum.ScaleType.Fit,
                        LayoutOrder = 1,
                        ZIndex = 2
                    }):AddToTheme({ ImageColor3 = Button.Risky and 'Risky' or 'Text' })

                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Parent = Items["ContentWrap"].Instance,
                        TextColor3 = Button.Risky and Library.Theme["Risky"] or Library.Theme["Text"],
                        Text = Button.Name,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 2,
                        ZIndex = 2
                    }):AddToTheme({TextColor3 = Button.Risky and 'Risky' or 'Text'})
                else
                    Items["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Parent = Items["RealButton"].Instance,
                        TextColor3 = Button.Risky and Library.Theme["Risky"] or Library.Theme["Text"],
                        Text = Button.Name,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 2
                    }):AddToTheme({TextColor3 = Button.Risky and 'Risky' or 'Text'})
                end
                
                Items["Accent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RealButton"].Instance,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Button.Risky and Library.Theme["Risky"] or Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = Button.Risky and 'Risky' or 'Accent'})
                AddCorner(Items["Accent"], CORNER.Element)

                Button.Items = Items
            end

            Items["RealButton"]:OnHover(function()
                Items["RealButton"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, HoverInInfo)
                Items["Stroke"]:Tween({Color = Button.Risky and Library.Theme["Risky"] or Library.Theme["Accent"]}, HoverInInfo)
            end, function()
                Items["RealButton"]:Tween({BackgroundColor3 = Library.Theme.Element}, HoverOutInfo)
                Items["Stroke"]:Tween({Color = Library.Theme["Outline"]}, HoverOutInfo)
            end)

            local TextFadeToken = 0
            local TextFadeTween = nil
            local RiskyFadeInfo = TweenInfo.new(0.14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

            local function SetRiskyTextSmooth(NewText)
                local Label = Items["Text"].Instance
                if not Label or not Label.Parent then return end
                if Label.Text == NewText then return end

                TextFadeToken += 1
                local MyToken = TextFadeToken

                if TextFadeTween then
                    TextFadeTween:Cancel()
                    TextFadeTween = nil
                end

                TextFadeTween = TweenService:Create(Label, RiskyFadeInfo, { TextTransparency = 1 })
                TextFadeTween:Play()
                TextFadeTween.Completed:Once(function()
                    if TextFadeToken ~= MyToken or not Label or not Label.Parent then return end
                    Label.Text = NewText
                    TextFadeTween = TweenService:Create(Label, RiskyFadeInfo, { TextTransparency = 0 })
                    TextFadeTween:Play()
                end)
            end

            local function ExecutePress()
                pcall(function()
                    Library:SafeCall(Button.Callback)

                    Items["Accent"]:Tween({BackgroundTransparency = 0.25, Size = UDim2.new(1, 0, 1, 0)})
                    task.wait(Library.Animation.Time - 0.1)
                    Items["Accent"]:Tween({BackgroundTransparency = 1, Size = UDim2.new(0, 0, 1, 0)})
                end)
            end

            function Button:Press()
                if Button.Risky then
                    if not Button.Confirming then
                        Button.Confirming = true
                        Button.ConfirmToken += 1
                        local MyToken = Button.ConfirmToken

                        task.spawn(function()
                            for Remaining = 3, 1, -1 do
                                if not Button.Confirming or Button.ConfirmToken ~= MyToken or not Items["Text"].Instance or not Items["Text"].Instance.Parent then
                                    return
                                end
                                SetRiskyTextSmooth(string.format("are you sure (%ds left)", Remaining))
                                task.wait(1)
                            end

                            if Button.ConfirmToken == MyToken then
                                Button.Confirming = false
                                if Items["Text"].Instance and Items["Text"].Instance.Parent then
                                    SetRiskyTextSmooth(Button.Name)
                                end
                            end
                        end)
                        return
                    else
                        Button.Confirming = false
                        Button.ConfirmToken += 1
                        SetRiskyTextSmooth(Button.Name)
                    end
                end

                ExecutePress()
            end

            function Button:SetVisibility(Bool)
                Items["Button"].Instance.Visible = Bool
            end

            function Button:SetText(Text)
                Button.Name = tostring(Text)
                if not Button.Confirming then
                    SetRiskyTextSmooth(Button.Name)
                end
            end

            Items["RealButton"]:Connect("MouseButton1Down", function()
                if Library.IsSliding then return end
                Button:Press()
            end)

            return setmetatable(Button, Library)
        end

        Library.Slider = function(Self, Params)
            Params = Params or { }

            local Slider = {
                Name = Params.Name or Params.name or "Slider",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or 0,
                Min = Params.Min or Params.min or 0,
                Max = Params.Max or Params.max or 100,
                Callback = Params.Callback or Params.callback or function() end,
                Decimals = Params.Decimals or Params.decimals or 1,
                Suffix = Params.Suffix or Params.suffix or "",

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = 0,
                Sliding = false,
                Items = { }
            }

            local Parent = Params.Parent or Slider.Section.Items["Content"]

            local Items = { } do 
                Items["Slider"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 30),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Slider.Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["RealSliderOutline"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 9),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Border"]
                }):AddToTheme({BackgroundColor3 = 'Border'})
                AddCorner(Items["RealSliderOutline"], CORNER.Slider)
                
                Items["RealSlider"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["RealSliderOutline"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    Position = UDim2.new(0, 1, 0, 1),
                    Size = UDim2.new(1, -2, 1, -2),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element 2"]
                }):AddToTheme({BackgroundColor3 = 'Element 2'})
                AddCorner(Items["RealSlider"], CORNER.Tiny)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163))
                    }
                })
                
                Items["AccentHolder"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })
                
                Items["Accent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["AccentHolder"].Instance,
                    Size = UDim2.new(0.5, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                AddCorner(Items["Accent"], CORNER.Tiny)

                Items["Glow"] = CreateGlow(Items["Accent"].Instance, Library.Theme["Accent"], true, 14, 1, GLOW_TRANSPARENCY)
                Library:RegisterGlow(Items["Glow"], nil, GLOW_TRANSPARENCY)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Accent"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163))
                    }
                })
                
                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "2.5",
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, 1, 0, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Inactive Text'})                

                Slider.Items = Items 
            end

            Items["RealSlider"]:OnHover(function()
                Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, HoverInInfo)
            end, function()
                Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme["Element 2"]}, HoverOutInfo)
            end)

            local TargetPercent = 0
            local DisplayPercent = 0
            local LerpSpeed = 16
            local AccentInst = Items["Accent"].Instance

            Library:Connect(RunService.RenderStepped, function(dt)
                local Diff = TargetPercent - DisplayPercent
                if math.abs(Diff) > 0.0005 then
                    local Alpha = 1 - math.exp(-LerpSpeed * dt)
                    DisplayPercent += Diff * Alpha
                    AccentInst.Size = UDim2.new(math.clamp(DisplayPercent, 0, 1), 0, 1, 0)
                elseif DisplayPercent ~= TargetPercent then
                    DisplayPercent = TargetPercent
                    AccentInst.Size = UDim2.new(TargetPercent, 0, 1, 0)
                end
            end)

            function Slider:Set(Value, Instant)
                Slider.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Decimals)
                TargetPercent = math.clamp((Slider.Value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1)

                if Instant then
                    DisplayPercent = TargetPercent
                    AccentInst.Size = UDim2.new(TargetPercent, 0, 1, 0)
                end

                Items["Value"].Instance.Text = string.format("%s%s", Slider.Value, Slider.Suffix)

                Flags[Slider.Flag] = Slider.Value
                Library:SafeCall(Slider.Callback, Slider.Value)
            end

            function Slider:SetVisibility(Bool)
                Items["Slider"].Instance.Visible = Bool
            end

            function Slider:GetSize(Input)
                local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                local Value = ((Slider.Max - Slider.Min) * SizeX) + Slider.Min

                return Value
            end

            function Slider:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            local ActiveInput = nil
            local ParentScroll = nil

            local function EndSlider()
                if not Slider.Sliding then return end
                Items["Value"]:Tween({TextColor3 = Library.Theme["Inactive Text"]}, SliderInfo)
                Slider.Sliding = false
                ActiveInput = nil

                if ParentScroll then
                    ParentScroll.ScrollingEnabled = true
                    ParentScroll = nil
                end

                task.defer(function()
                    Library.IsSliding = false
                end)
            end

            local function BeginSlider(Input)
                if Library.IsSliding then
                    return
                end

                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    ActiveInput = Input
                    Library.IsSliding = true
                    Slider.Sliding = true

                    ParentScroll = FindParentScrollingFrame(Items["Slider"].Instance)
                    if ParentScroll then
                        ParentScroll.ScrollingEnabled = false
                    end

                    Items["Value"]:Tween({TextColor3 = Library.Theme.Text}, SliderInfo)
                    Slider:Set(Slider:GetSize(Input))
                end
            end

            Items["RealSlider"]:Connect("InputBegan", BeginSlider)
            Items["RealSliderOutline"]:Connect("InputBegan", BeginSlider)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if not Slider.Sliding or not ActiveInput then
                    return
                end

                if Input.UserInputType == Enum.UserInputType.Touch then
                    if Input == ActiveInput then
                        Slider:Set(Slider:GetSize(Input))
                    end
                elseif Input.UserInputType == Enum.UserInputType.MouseMovement then
                    Slider:Set(Slider:GetSize(Input))
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Input == ActiveInput or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        EndSlider()
                    end
                end
            end)

            Slider:Set(Slider.Default, true)

            SetFlags[Slider.Flag] = function(Value)
                Slider:Set(Value)
            end

            return setmetatable(Slider, Library)
        end

        Library.Dropdown = function(Self, Params)
            Params = Params or { }

            local Dropdown = {
                Name = Params.Name or Params.name or "Dropdown",
                OptionItems = Params.Items or Params.items or { },
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or (Params.Multi and { } or ""),
                Callback = Params.Callback or Params.callback or function() end,
                Multi = Params.Multi or Params.multi or false,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = Params.Multi and { } or nil,
                Options = { },
                IsOpen = false,
                Items = { }
            }

            local Parent = Params.Parent or Dropdown.Section.Items["Content"]
            local OptionZIndex = not Params.Parent and Library.ZIndexOrder.OptionHolder or (Library.ZIndexOrder.OptionHolder + 3)
            local MaxDropdownHeight = (7 * 16) + (6 * 6) + 16 -- 164px (~7 รายการก่อนเริ่มเลื่อน)

            local Items = { } do 
                Items["Dropdown"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 42),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Dropdown"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Dropdown.Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["RealDropdownOutline"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Dropdown"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1
                })
                
                Items["RealDropdown"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["RealDropdownOutline"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({BackgroundColor3 = 'Element'})
                AddCorner(Items["RealDropdown"], CORNER.Element)
                Items["Stroke"] = AddStroke(Items["RealDropdown"], "Outline", 1)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 220))
                    }
                })
                
                Items["Icon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    ImageColor3 = Library.Theme["Accent"],
                    AnchorPoint = Vector2.new(1, 0.5),
                    Image = "rbxassetid://98057726606591",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -4, 0.5, 0),
                    Size = UDim2.new(0, 16, 0, 16),
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Accent'})
                
                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["RealDropdown"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "none",
                    Size = UDim2.new(1, -28, 0, 0),
                    Position = UDim2.new(0, 8, 0.5, 0),
                    AnchorPoint = Vector2.new(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    AutomaticSize = Enum.AutomaticSize.Y
                }):AddToTheme({TextColor3 = 'Text'})          
                
                Items["OptionHolder"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    Visible = false,
                    Active = true,
                    ClipsDescendants = true,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 200, 0, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = OptionZIndex,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                AddCorner(Items["OptionHolder"], CORNER.Popup)
                AddStroke(Items["OptionHolder"], "Outline", 1)

                Items["OptionScroll"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    Position = UDim2.new(0, 0, 0, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
                    ScrollBarThickness = 0,
                    ScrollBarImageTransparency = 1,
                    ZIndex = OptionZIndex
                })

                Items["ScrollTrack"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -6, 0, 8),
                    Size = UDim2.new(0, IsMobile and 4 or 3, 1, -16),
                    BackgroundColor3 = Library.Theme["Element"],
                    BackgroundTransparency = 0.65,
                    BorderSizePixel = 0,
                    ClipsDescendants = false,
                    Visible = false,
                    ZIndex = OptionZIndex + 1
                }):AddToTheme({ BackgroundColor3 = "Element" })
                AddCorner(Items["ScrollTrack"], CORNER.Tiny)

                Items["ScrollThumb"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ScrollTrack"].Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 0.4, 0),
                    BackgroundColor3 = Library.Theme["Accent"],
                    BorderSizePixel = 0,
                    ClipsDescendants = false,
                    ZIndex = OptionZIndex + 3
                }):AddToTheme({ BackgroundColor3 = "Accent" })
                AddCorner(Items["ScrollThumb"], CORNER.Tiny)

                Items["ScrollThumbGlow"] = CreateGlow(
                    Items["ScrollThumb"].Instance,
                    Library.Theme["Accent"],
                    true,
                    14,
                    OptionZIndex + 1,
                    0.32,
                    true
                )
                Library:RegisterGlow(Items["ScrollThumbGlow"], function()
                    return Dropdown.IsOpen and Items["ScrollTrack"].Instance.Visible
                end, 0.32)

                Items["ScrollThumbCoreGlow"] = CreateGlow(
                    Items["ScrollThumb"].Instance,
                    Library.Theme["Accent"],
                    true,
                    5,
                    OptionZIndex + 2,
                    0.18,
                    true
                )
                Library:RegisterGlow(Items["ScrollThumbCoreGlow"], function()
                    return Dropdown.IsOpen and Items["ScrollTrack"].Instance.Visible
                end, 0.18)

                local function SyncScrollGlow(ShouldShow)
                    local ShowGlow = ShouldShow and Dropdown.IsOpen and Library.GlowEnabled
                    if Items["ScrollThumbGlow"] and Items["ScrollThumbGlow"].Instance then
                        Items["ScrollThumbGlow"].Instance.ImageTransparency = ShowGlow and 0.32 or 1
                    end
                    if Items["ScrollThumbCoreGlow"] and Items["ScrollThumbCoreGlow"].Instance then
                        Items["ScrollThumbCoreGlow"].Instance.ImageTransparency = ShowGlow and 0.18 or 1
                    end
                end

                local function GetVisibleOptionsCount()
                    local Count = 0
                    for _, Opt in Dropdown.Options do
                        if Opt.Button and Opt.Button.Instance and Opt.Button.Instance.Visible then
                            Count += 1
                        end
                    end
                    return Count
                end

                local function UpdateDropdownScrollbar()
                    local Scroll = Items["OptionScroll"].Instance
                    local Count = GetVisibleOptionsCount()
                    local FullHeight = Count > 0 and ((Count * 16) + ((Count - 1) * 6) + 16) or 0
                    local NeedsScroll = FullHeight > (MaxDropdownHeight + 2)

                    if NeedsScroll and Dropdown.IsOpen then
                        Items["ScrollTrack"].Instance.Visible = true
                        local Ratio = math.clamp(MaxDropdownHeight / FullHeight, 0.16, 1)
                        local Overflow = math.max(Scroll.AbsoluteCanvasSize.Y - Scroll.AbsoluteWindowSize.Y, 1)
                        local Pos = math.clamp(Scroll.CanvasPosition.Y / Overflow, 0, 1)
                        Items["ScrollThumb"].Instance.Size = UDim2.new(1, 0, Ratio, 0)
                        Items["ScrollThumb"].Instance.Position = UDim2.new(0, 0, Pos * (1 - Ratio), 0)
                        SyncScrollGlow(true)
                    else
                        Items["ScrollTrack"].Instance.Visible = false
                        SyncScrollGlow(false)
                    end
                end

                Dropdown._UpdateScrollbar = UpdateDropdownScrollbar
                Dropdown._SyncScrollGlow = SyncScrollGlow

                local ActiveScrollInput = nil
                Items["OptionScroll"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                        ActiveScrollInput = Input
                        Library.IsScrollingDropdown = true
                    end
                end)

                Library:Connect(UserInputService.InputEnded, function(Input)
                    if ActiveScrollInput and (Input == ActiveScrollInput or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                        ActiveScrollInput = nil
                        task.defer(function()
                            Library.IsScrollingDropdown = false
                        end)
                    end
                end)

                local ScrollResetToken = 0
                Library:Connect(Items["OptionScroll"].Instance:GetPropertyChangedSignal("CanvasPosition"), function()
                    UpdateDropdownScrollbar()
                    if not ActiveScrollInput then
                        Library.IsScrollingDropdown = true
                        ScrollResetToken += 1
                        local MyToken = ScrollResetToken
                        task.delay(0.15, function()
                            if ScrollResetToken == MyToken and not ActiveScrollInput then
                                Library.IsScrollingDropdown = false
                            end
                        end)
                    end
                end)

                Library:Connect(Items["OptionScroll"].Instance:GetPropertyChangedSignal("AbsoluteCanvasSize"), UpdateDropdownScrollbar)
                Library:Connect(Items["OptionScroll"].Instance:GetPropertyChangedSignal("AbsoluteWindowSize"), UpdateDropdownScrollbar)
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["OptionScroll"].Instance,
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8),
                    PaddingLeft = UDim.new(0, 8)
                })

                Items["OptionLayout"] = Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["OptionScroll"].Instance,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Dropdown.Items = Items 
            end

            Items["RealDropdown"]:OnHover(function()
                Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, HoverInInfo)
                Items["Stroke"]:Tween({Color = Library.Theme["Accent"]}, HoverInInfo)
            end, function()
                Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme.Element}, HoverOutInfo)
                if not Dropdown.IsOpen then
                    Items["Stroke"]:Tween({Color = Library.Theme["Outline"]}, HoverOutInfo)
                end
            end)

            function Dropdown:Set(Value)
                if Dropdown.Multi then 
                    if type(Value) ~= "table" then 
                        return
                    end

                    for _, Opt in Dropdown.Options do
                        Opt.IsSelected = false
                        Opt:ToggleState("Inactive")
                    end

                    local NewList = { }
                    for _, Val in Value do
                        local OptionData = Dropdown.Options[Val]
                        if OptionData then
                            OptionData.IsSelected = true 
                            OptionData:ToggleState("Active")
                            table.insert(NewList, Val)
                        end
                    end

                    Dropdown.Value = NewList
                    Flags[Dropdown.Flag] = NewList
                    Items["Value"].Instance.Text = FormatMultiDropdown(NewList)
                else
                    if not Dropdown.Options[Value] then
                        return
                    end

                    local OptionData = Dropdown.Options[Value]
                    Dropdown.Value = Value

                    for _, Opt in Dropdown.Options do
                        if Opt ~= OptionData then
                            Opt.IsSelected = false 
                            Opt:ToggleState("Inactive")
                        else
                            Opt.IsSelected = true 
                            Opt:ToggleState("Active")
                        end
                    end

                    Flags[Dropdown.Flag] = Value
                    Items["Value"].Instance.Text = tostring(Value)
                end

                Library:SafeCall(Dropdown.Callback, Dropdown.Value)
            end

            local OpenToken = 0
            local ActiveDropTween = nil
            local OptionHolder = Items["OptionHolder"].Instance
            local RealDropdown = Items["RealDropdown"].Instance
            local IsSettings = Dropdown.Section and Dropdown.Section.IsSettings

            local function GetDropdownTargetHeight()
                local Count = 0
                for _, Opt in Dropdown.Options do
                    if Opt.Button and Opt.Button.Instance and Opt.Button.Instance.Visible then
                        Count += 1
                    end
                end
                if Count > 0 then
                    local FullHeight = (Count * 16) + ((Count - 1) * 6) + 16
                    return math.min(FullHeight, MaxDropdownHeight)
                end
                return 20
            end

            function Dropdown:SetOpen(Bool)
                if Dropdown.IsOpen == Bool then
                    return
                end

                Dropdown.IsOpen = Bool
                OpenToken += 1
                local MyToken = OpenToken

                if ActiveDropTween then
                    ActiveDropTween:Cancel()
                    ActiveDropTween = nil
                end

                Items["Icon"]:Tween({ Rotation = Bool and 180 or 0 }, Bool and DropOpenInfo or DropCloseInfo)
                Items["Stroke"]:Tween({ Color = Bool and Library.Theme["Accent"] or Library.Theme["Outline"] }, Bool and DropOpenInfo or DropCloseInfo)

                local Scale = Library:GetScreenScale()
                local TargetWidth = RealDropdown.AbsoluteSize.X / Scale
                local TargetHeight = GetDropdownTargetHeight()

                if Bool then
                    for _, Value in Library.OpenFrames do
                        if Value ~= Dropdown and Value ~= IsSettings and not Params.Parent then
                            Value:SetOpen(false)
                        end
                    end

                    if not OptionHolder.Visible then
                        OptionHolder.Position = Library:PopupPosition(RealDropdown, OptionHolder, 2)
                        OptionHolder.Size = UDim2.new(0, TargetWidth, 0, 0)
                        OptionHolder.Visible = true
                    end

                    Dropdown._UpdateScrollbar()

                    ActiveDropTween = Items["OptionHolder"]:Tween({
                        Size = UDim2.new(0, TargetWidth, 0, TargetHeight),
                        Position = Library:PopupPosition(RealDropdown, OptionHolder, 6)
                    }, DropOpenInfo)

                    Library.OpenFrames[Dropdown] = Dropdown
                else
                    Items["ScrollTrack"].Instance.Visible = false
                    Dropdown._SyncScrollGlow(false)

                    ActiveDropTween = Items["OptionHolder"]:Tween({
                        Size = UDim2.new(0, TargetWidth, 0, 0),
                        Position = Library:PopupPosition(RealDropdown, OptionHolder, 2)
                    }, DropCloseInfo)

                    if Library.OpenFrames[Dropdown] then
                        Library.OpenFrames[Dropdown] = nil
                    end

                    ActiveDropTween.Completed:Once(function()
                        if OpenToken == MyToken and not Dropdown.IsOpen then
                            OptionHolder.Visible = false
                        end
                    end)
                end
            end

            function Dropdown:Add(Value)
                local OptionButton = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["OptionScroll"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = Value,
                    AutoButtonColor = false,
                    Active = true,
                    Size = UDim2.new(1, -4, 0, 16),
                    BackgroundColor3 = Library.Theme["Accent"],
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = OptionZIndex
                }):AddToTheme({TextColor3 = 'Inactive Text', BackgroundColor3 = 'Accent'})
                AddCorner(OptionButton, CORNER.Element)

                local OptPadding = Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = OptionButton.Instance,
                    PaddingLeft = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 4)
                })

                local OptionData = {
                    Button = OptionButton,
                    Name = Value,
                    IsSelected = false
                }

                OptionButton:OnHover(function()
                    if OptionData.IsSelected then
                        return
                    end
                    OptionButton:Tween({
                        TextColor3 = Library.Theme.Text,
                        BackgroundTransparency = 1
                    }, HoverInInfo)
                    OptPadding:Tween({PaddingLeft = UDim.new(0, 8)}, HoverInInfo)
                end, function()
                    if OptionData.IsSelected then
                        return
                    end
                    OptionButton:Tween({
                        TextColor3 = Library.Theme["Inactive Text"],
                        BackgroundTransparency = 1
                    }, HoverOutInfo)
                    OptPadding:Tween({PaddingLeft = UDim.new(0, 4)}, HoverOutInfo)
                end)
                
                function OptionData:ToggleState(State)
                    if State == "Active" then
                        OptionButton:ChangeItemTheme({TextColor3 = "Accent", BackgroundColor3 = "Accent"})
                        OptionButton:Tween({TextColor3 = Library.Theme.Accent, BackgroundTransparency = 1}, HoverInInfo)
                    else
                        OptionButton:ChangeItemTheme({TextColor3 = "Inactive Text", BackgroundColor3 = "Accent"})
                        OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"], BackgroundTransparency = 1}, HoverOutInfo)
                    end
                end

                function OptionData:Set()
                    if Dropdown.Multi then 
                        if type(Dropdown.Value) ~= "table" then
                            Dropdown.Value = { }
                        end

                        OptionData.IsSelected = not OptionData.IsSelected
                        local Index = table.find(Dropdown.Value, OptionData.Name)

                        if OptionData.IsSelected then
                            if not Index then
                                table.insert(Dropdown.Value, OptionData.Name)
                            end
                            OptionData:ToggleState("Active")
                        else
                            if Index then
                                table.remove(Dropdown.Value, Index)
                            end
                            OptionData:ToggleState("Inactive")
                        end

                        Flags[Dropdown.Flag] = Dropdown.Value
                        Items["Value"].Instance.Text = FormatMultiDropdown(Dropdown.Value)
                    else
                        OptionData.IsSelected = true
                        Dropdown.Value = OptionData.Name
                        Flags[Dropdown.Flag] = OptionData.Name

                        for _, Opt in Dropdown.Options do 
                            if Opt ~= OptionData then
                                Opt.IsSelected = false 
                                Opt:ToggleState("Inactive")
                            else
                                Opt.IsSelected = true
                                Opt:ToggleState("Active")
                            end
                        end

                        Items["Value"].Instance.Text = OptionData.Name
                        Dropdown:SetOpen(false)
                    end

                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end

                if IsMobile then
                    local TouchStartPos = nil
                    OptionData.Button:Connect("InputBegan", function(Input)
                        if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                            TouchStartPos = Input.Position
                        end
                    end)
                    OptionData.Button:Connect("InputEnded", function(Input)
                        if TouchStartPos and (Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1) then
                            local Moved = (Input.Position - TouchStartPos).Magnitude
                            TouchStartPos = nil
                            if Moved < 10 and not Library.IsSliding then
                                OptionData:Set()
                            end
                        end
                    end)
                else
                    OptionData.Button:Connect("MouseButton1Down", function()
                        if Library.IsSliding then return end
                        OptionData:Set()
                    end)
                end

                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button.Instance:Destroy()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                local ToRemove = { }
                for Name in Dropdown.Options do
                    table.insert(ToRemove, Name)
                end
                for _, Name in ToRemove do
                    Dropdown:Remove(Name)
                end

                for _, Value in List do
                    Dropdown:Add(Value)
                end

                if Dropdown.Multi then
                    local Valid = { }
                    if type(Dropdown.Value) == "table" then
                        for _, Val in Dropdown.Value do
                            if Dropdown.Options[Val] then
                                table.insert(Valid, Val)
                                Dropdown.Options[Val].IsSelected = true
                                Dropdown.Options[Val]:ToggleState("Active")
                            end
                        end
                    end
                    Dropdown.Value = Valid
                    Flags[Dropdown.Flag] = Valid
                    Items["Value"].Instance.Text = FormatMultiDropdown(Valid)
                else
                    if Dropdown.Value and Dropdown.Options[Dropdown.Value] then
                        Dropdown.Options[Dropdown.Value].IsSelected = true
                        Dropdown.Options[Dropdown.Value]:ToggleState("Active")
                        Items["Value"].Instance.Text = tostring(Dropdown.Value)
                    else
                        Dropdown.Value = nil
                        Flags[Dropdown.Flag] = nil
                        Items["Value"].Instance.Text = "none"
                    end
                end

                Dropdown._UpdateScrollbar()
            end

            function Dropdown:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Dropdown:SetVisibility(Bool)
                Items["Dropdown"].Instance.Visible = Bool 
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Dropdown.IsOpen then
                        if not Items["OptionHolder"]:IsMouseOverFrame(Input.Position) and not Items["RealDropdown"]:IsMouseOverFrame(Input.Position) then
                            Dropdown:SetOpen(false)
                        end
                    end
                end
            end)

            Items["RealDropdown"]:Connect("MouseButton1Down", function()
                if Library.IsSliding then return end
                Dropdown:SetOpen(not Dropdown.IsOpen)
            end)

            for Index, Value in Dropdown.OptionItems do 
                Dropdown:Add(Value)
            end

            Dropdown:Set(Dropdown.Default)

            SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            return setmetatable(Dropdown, Library)
        end

        Library.MultiDropdown = function(Self, Params)
            Params = Params or { }
            Params.Multi = true
            return Library.Dropdown(Self, Params)
        end

        Library.List = function(Self, Params)
            Params = Params or { }

            local List = {
                OptionItems = Params.Items or Params.items or { },
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or (Params.Multi and { } or ""),
                Callback = Params.Callback or Params.callback or function() end,
                Multi = Params.Multi or Params.multi or false,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = Params.Multi and { } or nil,
                Options = { },
                Items = { }
            }

            local Parent = Params.Parent or List.Section.Items["Content"]

            local Items = { } do 
                Items["List"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 200),
                    BorderSizePixel = 0
                })
                
                Items["SearchBackground"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["List"].Instance,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 0, 22),
                    Position = UDim2.new(0, 0, 0, 0),
                    Selectable = true,
                    Active = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({BackgroundColor3 = 'Element'})
                AddCorner(Items["SearchBackground"], CORNER.Element)
                AddStroke(Items["SearchBackground"], "Outline", 1)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["SearchBackground"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 220))
                    }
                })
                
                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["SearchBackground"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Search..",
                    Size = UDim2.new(1, -14, 0, 0),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Position = UDim2.new(0, 7, 0.5, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ClearTextOnFocus = false,
                    AutomaticSize = Enum.AutomaticSize.Y
                }):AddToTheme({TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text'})
                
                Items["ListBackground"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["List"].Instance,
                    Position = UDim2.new(0, 0, 0, 28),
                    Size = UDim2.new(1, 0, 1, -28),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({BackgroundColor3 = 'Element'})
                AddCorner(Items["ListBackground"], CORNER.Section)
                AddStroke(Items["ListBackground"], "Outline", 1)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["ListBackground"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 220))
                    }
                })
                
                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["ListBackground"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    MidImage = "rbxassetid://81680855285439",
                    ScrollBarThickness = 2,
                    Size = UDim2.new(1, -16, 1, -16),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 8),
                    BottomImage = "rbxassetid://81680855285439",
                    TopImage = "rbxassetid://81680855285439"
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingBottom = UDim.new(0, 8)
                })                

                List.Items = Items 
            end

            function List:Set(Value)
                if List.Multi then
                    if type(Value) ~= "table" then
                        return
                    end

                    for _, Opt in List.Options do
                        Opt.IsSelected = false
                        Opt:ToggleState("Inactive")
                    end

                    local NewList = { }
                    for _, Val in Value do
                        local OptionData = List.Options[Val]
                        if OptionData then
                            OptionData.IsSelected = true
                            OptionData:ToggleState("Active")
                            table.insert(NewList, Val)
                        end
                    end

                    List.Value = NewList
                    Flags[List.Flag] = NewList
                else
                    if not Value or not List.Options[Value] then
                        for _, Opt in List.Options do
                            Opt.IsSelected = false
                            Opt:ToggleState("Inactive")
                        end
                        List.Value = nil
                        Flags[List.Flag] = nil
                        Library:SafeCall(List.Callback, nil)
                        return
                    end

                    local OptionData = List.Options[Value]
                    List.Value = Value

                    for _, Opt in List.Options do
                        if Opt ~= OptionData then
                            Opt.IsSelected = false
                            Opt:ToggleState("Inactive")
                        else
                            Opt.IsSelected = true
                            Opt:ToggleState("Active")
                        end
                    end

                    Flags[List.Flag] = Value
                end

                Library:SafeCall(List.Callback, List.Value)
            end

            function List:Add(Value)
                local OptionButton = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    Parent = Items["Holder"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = Value,
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 0, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                local OptionData = {
                    Button = OptionButton,
                    Name = Value,
                    IsSelected = false
                }

                OptionButton:OnHover(function()
                    if OptionData.IsSelected then return end 
                    OptionButton:Tween({TextColor3 = Library.Theme.Text}, HoverInInfo)
                end, function()
                    if OptionData.IsSelected then return end 
                    OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]}, HoverOutInfo)
                end)
                
                function OptionData:ToggleState(State)
                    if State == "Active" then
                        OptionButton:ChangeItemTheme({TextColor3 = "Accent"})
                        OptionButton:Tween({TextColor3 = Library.Theme.Accent}, HoverInInfo)
                    else
                        OptionButton:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]}, HoverOutInfo)
                    end
                end

                function OptionData:Set()
                    OptionData.IsSelected = not OptionData.IsSelected

                    if List.Multi then 
                        if type(List.Value) ~= "table" then
                            List.Value = { }
                        end

                        local Index = table.find(List.Value, OptionData.Name)

                        if OptionData.IsSelected then
                            if not Index then
                                table.insert(List.Value, OptionData.Name)
                            end
                            OptionData:ToggleState("Active")
                        else
                            if Index then
                                table.remove(List.Value, Index)
                            end
                            OptionData:ToggleState("Inactive")
                        end

                        Flags[List.Flag] = List.Value
                    else
                        if OptionData.IsSelected then 
                            List.Value = OptionData.Name
                            Flags[List.Flag] = OptionData.Name

                            OptionData.IsSelected = true
                            OptionData:ToggleState("Active")

                            for _, Opt in List.Options do 
                                if Opt ~= OptionData then
                                    Opt.IsSelected = false 
                                    Opt:ToggleState("Inactive")
                                end
                            end
                        else
                            List.Value = nil
                            Flags[List.Flag] = nil

                            OptionData.IsSelected = false
                            OptionData:ToggleState("Inactive")
                        end
                    end

                    Library:SafeCall(List.Callback, List.Value)
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    if Library.IsSliding then return end
                    OptionData:Set()
                end)

                List.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function List:Remove(Option)
                if List.Options[Option] then
                    List.Options[Option].Button.Instance:Destroy()
                    List.Options[Option] = nil
                end
            end

            function List:Refresh(NewList)
                local PreviousValue = List.Value

                local ToRemove = { }
                for Name in List.Options do
                    table.insert(ToRemove, Name)
                end
                for _, Name in ToRemove do
                    List:Remove(Name)
                end

                for _, Value in NewList do
                    List:Add(Value)
                end

                local Query = string.lower(Items["Input"].Instance.Text or "")
                if Query ~= "" then
                    for _, Opt in List.Options do
                        Opt.Button.Instance.Visible = string.find(string.lower(Opt.Name), Query, 1, true) ~= nil
                    end
                end

                if List.Multi then
                    local Valid = { }
                    if type(PreviousValue) == "table" then
                        for _, Name in PreviousValue do
                            if List.Options[Name] then
                                table.insert(Valid, Name)
                            end
                        end
                    end
                    List:Set(Valid)
                else
                    if PreviousValue and List.Options[PreviousValue] then
                        List:Set(PreviousValue)
                    else
                        List:Set(nil)
                    end
                end
            end

            function List:SetVisibility(Bool)
                Items["List"].Instance.Visible = Bool 
            end

            for Index, Value in List.OptionItems do 
                List:Add(Value)
            end

            Items["Input"]:Connect("Changed", function(Property)
                if Property == "Text" then
                    local Query = string.lower(Items["Input"].Instance.Text)
                    for Index, Value in List.Options do
                        Value.Button.Instance.Visible = string.find(string.lower(Value.Name), Query, 1, true) ~= nil
                    end
                end
            end)

            List:Set(List.Default)

            SetFlags[List.Flag] = function(Value)
                List:Set(Value)
            end

            return setmetatable(List, Library)
        end

        Library.Label = function(Self, Params)
            Params = Params or { }

            local Label = {
                Name = Params.Name or Params.name or "Label",

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Items = { }
            }

            local Parent = Params.Parent or Label.Section.Items["Content"]

            local Items = { } do 
                Items["Label"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 14),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Label"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Label.Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["SubElements"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Label"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                

                Label.Items = Items 
            end

            function Label:SetVisibility(Bool)
                Items["Label"].Instance.Visible = Bool 
            end

            function Label:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Label:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or 0,

                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,
                }

                local NewColorpicker = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Label:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Name = Data.Name or Data.name or Label.Name,
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                    Default = Data.Default or Data.default or nil,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle",

                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Name = Keybind.Name,
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            Label:SetText(Label.Name)
            return setmetatable(Label, Library)
        end

        Library.Textbox = function(Self, Params)
            Params = Params or { }

            local Textbox = {
                Name = Params.Name or Params.name or "Textbox",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Finished = Params.Finished or Params.finished or false,
                Placeholder = Params.Placeholder or Params.placeholder or "",
                Numeric = Params.Numeric or Params.numeric or false,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,
                Value = "",

                Items = { },
            }

            local Parent = Params.Parent or Textbox.Section.Items["Content"]

            local Items = { } do 
                Items["Textbox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 42),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Textbox"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Textbox.Name,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Textbox"].Instance,
                    ClipsDescendants = true,
                    AnchorPoint = Vector2.new(0, 1),
                    Size = UDim2.new(1, 0, 0, 22),
                    Position = UDim2.new(0, 0, 1, 0),
                    Selectable = true,
                    Active = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Element"]
                }):AddToTheme({BackgroundColor3 = 'Element'})
                AddCorner(Items["Background"], CORNER.Element)
                Items["Stroke"] = AddStroke(Items["Background"], "Outline", 1)
                
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(210, 210, 220))
                    }
                })
                
                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Items["Background"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = Textbox.Placeholder,
                    Size = UDim2.new(1, -14, 0, 0),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Position = UDim2.new(0, 7, 0.5, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    CursorPosition = -1,
                    ClearTextOnFocus = false,
                    AutomaticSize = Enum.AutomaticSize.Y
                }):AddToTheme({TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text'})                

                Textbox.Items = Items
            end

            Items["Background"]:OnHover(function()
                Items["Background"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, HoverInInfo)
                Items["Stroke"]:Tween({Color = Library.Theme["Accent"]}, HoverInInfo)
            end, function()
                Items["Background"]:Tween({BackgroundColor3 = Library.Theme.Element}, HoverOutInfo)
                Items["Stroke"]:Tween({Color = Library.Theme["Outline"]}, HoverOutInfo)
            end)

            function Textbox:SetVisibility(Bool)
                Items["Textbox"].Instance.Visible = Bool
            end

            function Textbox:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Textbox:Set(Value)
                if Textbox.Numeric and string.len(tostring(Value)) > 0 and not tonumber(Value) then
                    Value = Textbox.Value
                end

                Textbox.Value = Value
                Items["Input"].Instance.Text = Value
                Flags[Textbox.Flag] = Value

                Library:SafeCall(Textbox.Callback, Value)
            end

            if Textbox.Finished then 
                Items["Input"]:Connect("FocusLost", function(Bool)
                    if Bool then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end)
            else
                Items["Input"]:Connect("Changed", function(Property)
                    if Property == "Text" then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end)
            end

            Textbox:Set(Textbox.Default)

            SetFlags[Textbox.Flag] = function(Value)
                Textbox:Set(Value)
            end
            
            return setmetatable(Textbox, Library)
        end

        Library.Init = function(Self)
            local SettingsPage = Self:Page({Name = "settings", Icon = "settings"}) do 
                local ThemingSection = SettingsPage:Section({Name = "Theming", Side = 2, Icon = "palette"}) do
                    for Index, Value in Library.Theme do 
                        ThemingSection:Label({Name = Index}):Colorpicker({
                            Name = Index,
                            Flag = Index.."Theming",
                            Default = Value,
                            Callback = function(Value)
                                Library.Theme[Index] = Value
                                Library:ChangeTheme(Index, Value)
                            end
                        })
                    end

                    local ThemeSelected 
                    local ThemeName
                    local ThemesFolder = Library.Directory .. Library.Folders.Themes .. "/"

                    local ThemesDropdown = ThemingSection:Dropdown({
                        Name = "Themes",
                        Flag = "Themes",
                        Default = "",
                        Items = { },
                        Callback = function(Value)
                            ThemeSelected = Value
                            if Value and Value ~= "" and isfile(ThemesFolder .. Value .. ".json") then
                                local Success, Error = Library:LoadTheme(readfile(ThemesFolder .. Value .. ".json"))
                                if not Success and Error then
                                    Library:Notification("Failed to load theme " .. Value .. ": " .. tostring(Error), 3, Color3.fromRGB(255, 0, 0))
                                end
                            end
                        end
                    })

                    ThemingSection:Textbox({
                        Placeholder = "Theme name",
                        Flag = "ThemeName",
                        Default = "",
                        Callback = function(Value)
                            ThemeName = Value
                        end
                    })

                    ThemingSection:Button({
                        Name = "Save",
                        Icon = "save",
                        Callback = function()
                            if ThemeName and ThemeName ~= "" then 
                                if isfile(ThemesFolder .. ThemeName .. ".json") then 
                                    Library:Notification("Saved theme "..ThemeName, 3, Library.Theme.Accent)
                                    writefile(ThemesFolder .. ThemeName .. ".json", Library:GetTheme())
                                    return
                                end

                                writefile(ThemesFolder .. ThemeName .. ".json", Library:GetTheme())
                                Library:GetThemesList(ThemesDropdown)
                                Library:Notification("Created theme "..ThemeName, 3, Library.Theme.Accent)
                            end
                        end
                    })

                    ThemingSection:Button({
                        Name = "Load",
                        Icon = "download",
                        Callback = function()
                            if ThemeSelected and ThemeSelected ~= "" then 
                                if not isfile(ThemesFolder .. ThemeSelected .. ".json") then
                                    Library:Notification("Theme does not exist", 3, Color3.fromRGB(255, 0, 0))
                                    return
                                end

                                local Success, Error = Library:LoadTheme(readfile(ThemesFolder .. ThemeSelected .. ".json"))

                                if Success then 
                                    Library:Notification("Loaded theme "..ThemeSelected .. " succesfully", 3, Library.Theme.Accent)
                                else
                                    Library:Notification("Failed to load theme "..ThemeSelected .. " report this to the devs: "..tostring(Error), 3, Color3.fromRGB(255, 0, 0))
                                end
                            end
                        end
                    })

                    ThemingSection:Button({
                        Name = "Delete",
                        Icon = "trash-2",
                        Callback = function()
                            if ThemeSelected and ThemeSelected ~= "" then 
                                if not isfile(ThemesFolder .. ThemeSelected .. ".json") then
                                    Library:Notification("Theme does not exist", 3, Color3.fromRGB(255, 0, 0))
                                    return
                                end

                                delfile(ThemesFolder .. ThemeSelected .. ".json")
                                Library:GetThemesList(ThemesDropdown)
                                Library:Notification("Deleted theme "..ThemeSelected, 3, Library.Theme.Accent)
                            end
                        end
                    })

                    Library:GetThemesList(ThemesDropdown)
                end
                
                local MenuSection = SettingsPage:Section({Name = "Menu", Side = 2, Icon = "sliders-horizontal"}) do
                    MenuSection:Button({Name = "Exit", Icon = "log-out", Risky = true, Callback = function()
                        Library:Exit()
                    end})

                    MenuSection:Label({ Name = "Menu Keybind" }):Keybind({
                        Name = "Menu Keybind",
                        Flag = "MenuKeybind",
                        Default = Library.MenuKeybind,
                        Mode = "Toggle",
                        Callback = function(Value)
                            Library.MenuKeybind = Library.Flags["MenuKeybind"].Key
                        end
                    })

                    MenuSection:Toggle({
                        Name = "Glow",
                        Flag = "MenuGlow",
                        Default = true,
                        Callback = function(Value)
                            Library:SetGlow(Value)
                        end
                    })

                    local TitleAnimToggle = MenuSection:Toggle({
                        Name = "Title Animation",
                        Flag = "MenuTitleAnimation",
                        Default = true,
                        Callback = function(Value)
                            Library:SetTitleAnimation(Value)
                        end
                    })

                    local TitleAnimSettings = TitleAnimToggle:Settings({
                        Name = "Title Animation Settings",
                        Width = 220
                    })

                    TitleAnimSettings:Toggle({
                        Name = "rainbow pastel",
                        Flag = "MenuTitleRainbowPastel",
                        Default = false,
                        Callback = function(Value)
                            Library:SetTitleRainbowPastel(Value)
                        end
                    })

                    TitleAnimSettings:Dropdown({
                        Name = "animation",
                        Flag = "MenuTitleAnimationMode",
                        Items = { "default", "type delete" },
                        Default = "default",
                        Callback = function(Value)
                            Library:SetTitleAnimationMode(Value)
                        end
                    })

                    MenuSection:Toggle({
                        Name = "Background Dark",
                        Flag = "MenuDarkBackdrop",
                        Default = true,
                        Callback = function(Value)
                            Library:SetDarkBackdrop(Value)
                        end
                    })

                    MenuSection:Toggle({
                        Name = "Background Blur",
                        Flag = "MenuBlurBackdrop",
                        Default = true,
                        Callback = function(Value)
                            Library:SetBlurBackdrop(Value)
                        end
                    })

                    local RightImageToggle = MenuSection:Toggle({
                        Name = "Right Image",
                        Flag = "MenuRightImage",
                        Default = true,
                        Callback = function(Value)
                            Library:SetRightImage(Value)
                        end
                    })

                    local RightImageSettings = RightImageToggle:Settings({
                        Name = "Right Image Settings",
                        Width = 220
                    })

                    RightImageSettings:Textbox({
                        Name = "Custom Image",
                        Flag = "MenuRightImageId",
                        Default = Library.RightImageId,
                        Placeholder = "rbxassetid://...",
                        Finished = true,
                        Callback = function(Value)
                            Library:SetRightImageId(Value)
                        end
                    })

                    RightImageSettings:Slider({
                        Name = "Image X Position",
                        Flag = "MenuRightImageX",
                        Min = -300,
                        Max = 300,
                        Default = Library.RightImageX,
                        Decimals = 1,
                        Suffix = "px",
                        Callback = function(Value)
                            Library:SetRightImagePosition(Value, nil)
                        end
                    })

                    RightImageSettings:Slider({
                        Name = "Image Y Position",
                        Flag = "MenuRightImageY",
                        Min = -300,
                        Max = 300,
                        Default = Library.RightImageY,
                        Decimals = 1,
                        Suffix = "px",
                        Callback = function(Value)
                            Library:SetRightImagePosition(nil, Value)
                        end
                    })

                    RightImageSettings:Slider({
                        Name = "Image Size",
                        Flag = "MenuRightImageSize",
                        Min = 40,
                        Max = 350,
                        Default = Library.RightImageSize,
                        Decimals = 1,
                        Suffix = "px",
                        Callback = function(Value)
                            Library:SetRightImageSize(Value)
                        end
                    })

                    MenuSection:Dropdown({
                        Name = "Font",
                        Flag = "MenuFont",
                        Items = { "Default", "Smallest Pixel 7", "Inter SemiBold", "Inter Medium", "Inter Bold" },
                        Default = "Inter Bold",
                        Callback = function(Value)
                            Library:SetFont(Value)
                        end
                    })

                    MenuSection:Slider({
                        Name = "Font Size",
                        Flag = "MenuFontSize",
                        Min = 7,
                        Max = 16,
                        Default = Library.FontSize,
                        Decimals = 1,
                        Suffix = "px",
                        Callback = function(Value)
                            Library:SetFontSize(Value)
                        end
                    })

                    MenuSection:Slider({
                        Name = "UI Scale",
                        Flag = "MenuScale",
                        Min = 0.5,
                        Max = 1.5,
                        Default = 1,
                        Decimals = 0.05,
                        Suffix = "x",
                        Callback = function(Value)
                            Library:SetScale(Value)
                        end
                    })

                    if Library.Watermark then
                        MenuSection:Toggle({
                            Name = "Watermark",
                            Flag = "MenuWatermark",
                            Default = true,
                            Callback = function(Value)
                                Library.Watermark:SetVisibility(Value)
                            end
                        })
                    end

                    if Library.KeybindList then
                        MenuSection:Toggle({
                            Name = "Keybind List",
                            Flag = "MenuKeybindList",
                            Default = true,
                            Callback = function(Value)
                                Library.KeybindList:SetVisibility(Value)
                            end
                        })
                    end
                end

                local ConfigsSection = SettingsPage:Section({Name = "Configs", Side = 1, Icon = "folder-cog"}) do
                    local ConfigSelected 
                    local ConfigName

                    local ConfigsList = ConfigsSection:List({
                        Name = "Configs",
                        Flag = "ConfigsList",
                        Default = "",
                        Items = { },
                        Callback = function(Value)
                            ConfigSelected = Value
                        end
                    })

                    ConfigsSection:Textbox({
                        Placeholder = "Config name",
                        Flag = "ConfigName",
                        Default = "",
                        Callback = function(Value)
                            ConfigName = Value
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Create",
                        Risky= true,
                        Icon = "plus",
                        Callback = function()
                            if ConfigName and ConfigName ~= "" then 
                                if isfile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigName .. ".json") then 
                                    Library:Notification("Config already exists", 3, Color3.fromRGB(255, 0, 0))
                                    return
                                end

                                writefile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigName .. ".json", Library:GetConfig())
                                Library:GetConfigsList(ConfigsList)
                                Library:Notification("Created config "..ConfigName, 3, Library.Theme.Accent)
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Load",
                        Risky= true,
                        Icon = "download",
                        Callback = function()
                            if ConfigSelected and ConfigSelected ~= "" then 
                                if not isfile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigSelected .. ".json") then
                                    Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                                    return
                                end

                                local Success, Error = Library:LoadConfig(readfile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigSelected .. ".json"))

                                if Success then 
                                    Library:Notification("Loaded config "..ConfigSelected .. " succesfully", 3, Library.Theme.Accent)
                                else
                                    Library:Notification("Failed to load config "..ConfigSelected .. " report this to the devs: "..tostring(Error), 3, Color3.fromRGB(255, 0, 0))
                                end
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Save",
                        Risky= true,
                        Icon = "save",
                        Callback = function()
                            if ConfigSelected and ConfigSelected ~= "" then 
                                if not isfile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigSelected .. ".json") then
                                    Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                                    return
                                end

                                writefile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigSelected .. ".json", Library:GetConfig())
                                Library:Notification("Saved config "..ConfigSelected, 3, Library.Theme.Accent)
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Delete",
                        Risky= true,
                        Icon = "trash-2",
                        Callback = function()
                            if ConfigSelected and ConfigSelected ~= "" then 
                                if not isfile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigSelected .. ".json") then
                                    Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                                    return
                                end

                                delfile(Library.Directory .. Library.Folders.Configs .. "/" .. ConfigSelected .. ".json")
                                Library:GetConfigsList(ConfigsList)
                                Library:Notification("Deleted config "..ConfigSelected, 3, Library.Theme.Accent)
                            end
                        end
                    })

                    ConfigsSection:Button({
                        Name = "Refresh",
                        Icon = "refresh-cw",
                        Callback = function()
                            Library:GetConfigsList(ConfigsList)
                            Library:Notification("Refreshed configs", 3, Library.Theme.Accent)
                        end
                    })

                    Library:GetConfigsList(ConfigsList)
                end
            end
        end
    end
end

getgenv().Library = Library
return Library
