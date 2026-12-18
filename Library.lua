--[[
    Code is not as clean as it could be but it works
    
    Made by samet
    This is a FREE ui release made by me (samet) on May 30 to celebrate my birthday, If anyone is selling this they are scammers.
    The design credits for the ui goes to eskolzz. It was brought to life in luau by me.

    MY ONLY ACCOUNT IS: c1bg4

    If you want to commission a ui:
    https://discord.gg/ASjjYNnPkP

    Please give credit if used or modified.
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
local CoreGui = cloneref(game:GetService("CoreGui"))

gethui = gethui or function() return CoreGui end

local LocalPlayer = Players.LocalPlayer
local IsMobile = UserInputService.TouchEnabled or false
local GuiInset = GuiService:GetGuiInset().Y
local Mouse = cloneref(LocalPlayer:GetMouse())

local Library = {
    Flags = { },
    MenuKeybind = tostring(Enum.KeyCode.X), -- has to be a string

    Directory = "juanitaaaaaaa",
    Folders = {
        Assets = "/Assets",
        Configs = "/Configs",
        Themes = "/Themes"
    },

    FontSize = 9.5,
    FontName = "Smallest Pixel",
    UIScaleValue = IsMobile and 0.7 or 1.0,

    Animation = {
        Time = 0.3,
        Style = "Quint",
        Direction = "Out"
    },

    TabAnimation = {
        Time = 1,
        Style = "Exponential",
        Direction = "Out"
    },

    ColorpickerAnimation = {
        Time = 0.55,
        Style = "Exponential",
        Direction = "Out"
    },

    NotifAnimation = {
        Time = 0.85,
        Style = "Exponential",
        Direction = "Out"
    },

    ZIndexOrder = {
        ["OptionHolder"] = 4,
        ["KeybindWindow"] = 4, -- burp
        ["ColorpickerWindow"] = 6
    },

    -- Ignore below
    Threads = { },
    Connections = { },
    SetFlags = { },
    FontObjects = { },
    Fonts = { },

    ThemingStuff = { },
    ThemeMap = { },

    OpenFrames = { },

    Holder = nil,
    UnusedHolder = nil,
    UIScale = nil,
    MainFrame = nil,
    ToggleUI = nil,

    Font = nil,

    Notifications = { },
    KeyList = nil,

    Theme = nil,
} do
    Library.__index = Library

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
            ["Border"] = Color3.fromRGB(3, 3, 3),
            ["Outline"] = Color3.fromRGB(51, 51, 51),
            ["Background"] = Color3.fromRGB(12, 12, 12),
            ["Inline"] = Color3.fromRGB(19, 19, 19),
            ["Accent"] = Color3.fromRGB(176, 176, 209),
            ["Text"] = Color3.fromRGB(208, 207, 227),
            ["Inactive Text"] = Color3.fromRGB(134, 134, 134),
            ["Element"] = Color3.fromRGB(39, 39, 39),
            ["Element 2"] = Color3.fromRGB(56, 56, 56),
            ["Hovered Element"] = Color3.fromRGB(61, 61, 61)
        }
    }

    Library.Theme = Themes.Preset

    -- Custom Fonts (Smallest Pixel 9.5 default + Default/TahomaXP)
    local CustomFont = { } do
        function CustomFont:New(Name, Weight, Style, Data)
            local assetPath = `{Library.Directory .. Library.Folders.Assets}/{Data.Id}`
            local jsonPath = `{Library.Directory .. Library.Folders.Assets}/{Name}.font`

            local ok, result = pcall(function()
                if not isfile(assetPath) then
                    local raw = game:HttpGet(Data.Url, true)
                    if raw and #raw > 0 then
                        writefile(assetPath, raw)
                    end
                end

                local fontData = {
                    name = Name,
                    faces = {
                        {
                            name = Name,
                            weight = Weight,
                            style = Style,
                            assetId = getcustomasset(assetPath)
                        }
                    }
                }

                writefile(jsonPath, HttpService:JSONEncode(fontData))
                return Font.new(getcustomasset(jsonPath))
            end)

            if ok and result then
                return result
            end

            return Font.fromEnum(Enum.Font.Code)
        end

        Library.Fonts["Smallest Pixel"] = CustomFont:New("SmallestPixel7", 400, "Regular", {
            Id = "Smallest_Pixel_7.ttf",
            Url = "https://raw.githubusercontent.com/viera1337/primordial/main/Smallest_Pixel_7.ttf"
        })

        Library.Fonts["Default"] = CustomFont:New("TahomaXP", 400, "Regular", {
            Id = "windows-xp-tahoma.ttf",
            Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/fonts/windows-xp-tahoma.ttf"
        })

        Library.Font = Library.Fonts["Smallest Pixel"]
    end

    Library.SetFont = function(Self, FontKey)
        local TargetFont = Library.Fonts[FontKey]
        if not TargetFont then
            return
        end

        Library.FontName = FontKey
        Library.Font = TargetFont

        for i = #Library.FontObjects, 1, -1 do
            local Obj = Library.FontObjects[i]
            if Obj and Obj.Parent then
                pcall(function()
                    Obj.FontFace = TargetFont
                end)
            else
                table.remove(Library.FontObjects, i)
            end
        end
    end

    Library.SetScale = function(Self, Scale)
        Scale = math.clamp(tonumber(Scale) or 1, 0.35, 2.0)
        Library.UIScaleValue = Scale

        if Library.UIScale then
            Library.UIScale.Scale = Scale
        end
    end

    Library.Exit = function(Self)
        for _, Connection in Library.Connections do
            pcall(function()
                Connection:Disconnect()
            end)
        end

        for _, Thread in Library.Threads do
            pcall(function()
                coroutine.close(Thread)
            end)
        end

        if Self.ToggleUI then
            pcall(function()
                Self.ToggleUI.Instance:Destroy()
            end)
        end

        if Self.Holder then
            Self.Holder.Instance:Destroy()
        end

        if Self.UnusedHolder then
            Self.UnusedHolder.Instance:Destroy()
        end

        for _, Value in Library.Notifications do
            if Value.Items and Value.Items.Notification then
                Value.Items.Notification.Instance:Destroy()
            end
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

        local HasFontFace = false

        for Index, Property in Properties do
            if Index == "FontFace" then
                HasFontFace = true
                Data.Instance[Index] = Library.Font
                continue
            end

            if Index == "TextSize" then
                Data.Instance[Index] = Library.FontSize
                continue
            end

            if Index == "Name" then
                Data.Instance[Index] = "\0"
                continue
            end

            if Class == "TextButton" then
                if Index == "AutoButtonColor" then
                    Data.Instance[Index] = false
                    continue
                end

                if Index == "Text" then
                    Data.Instance[Index] = ""
                    continue
                end
            end

            Data.Instance[Index] = Property
        end

        if HasFontFace or Data.Instance:IsA("TextLabel") or Data.Instance:IsA("TextButton") or Data.Instance:IsA("TextBox") then
            table.insert(Library.FontObjects, Data.Instance)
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
        NewTween:Play()

        return NewTween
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
        Object[Property] = Visibility and 1 or OldTransparency

        local NewTween = Library:Tween({[Property] = Visibility and OldTransparency or 1}, nil, Object)

        Library:Connect(NewTween.Completed, function()
            if not Visibility then
                task.wait()
                Object[Property] = OldTransparency
            end
        end)

        return NewTween
    end

    Library.FadeDescendants = function(Self, Visibility, Callback)
        if Visibility then
            Self.Instance.Visible = true
        end

        local NewTween

        local Children = Self.Instance:GetDescendants()
        table.insert(Children, Self.Instance)

        for _, Child in Children do
            local TransparencyProperty = Library:GetTweenProperty(Child)

            if not TransparencyProperty then
                continue
            end

            if type(TransparencyProperty) == "table" then
                for _, Property in TransparencyProperty do
                    NewTween = Library:Fade(Property, Visibility, Child)
                end
            else
                NewTween = Library:Fade(TransparencyProperty, Visibility, Child)
            end
        end

        Library:Connect(NewTween.Completed, function()
            if Callback and type(Callback) == "function" then
                Callback()
            end

            Self.Instance.Visible = Visibility
        end)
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

            NewX = math.clamp(NewX, 0, math.max(0, ScreenSize.X - GuiSize.X))
            NewY = math.clamp(NewY, 0, math.max(0, ScreenSize.Y - GuiSize.Y))

            Self:Tween({Position = UDim2.new(0, NewX, 0, NewY)}, TweenInfo.new(0.65, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
        end

        local InputChanged

        Self:Connect("InputBegan", function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                Dragging = true
                DragStart = Input.Position
                StartPosition = Gui.Position

                if InputChanged then
                    return
                end

                InputChanged = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End then
                        Dragging = false
                        InputChanged:Disconnect()
                        InputChanged = nil
                    end
                end)
            end
        end)

        Library:Connect(UserInputService.InputChanged, function(Input)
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

        local EdgeThickness = 2

        local MakeEdge = function(Name, Position, Size)
            local Button = Library:Create("TextButton", {
                Name = "\0",
                Size = Size,
                Position = Position,
                BackgroundColor3 = Color3.fromRGB(166, 147, 243),
                BackgroundTransparency = 1,
                Text = "",
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Parent = Gui,
            }):AddToTheme({BackgroundColor3 = "Accent"})

            return Button
        end

        local Edges = {
            {
                Button = MakeEdge("Left", UDim2.new(0, 0, 0, 0), UDim2.new(0, EdgeThickness, 1, 0)),
                Side = "L"
            },
            {
                Button = MakeEdge("Right", UDim2.new(1, -EdgeThickness, 0, 0), UDim2.new(0, EdgeThickness, 1, 0)),
                Side = "R"
            },
            {
                Button = MakeEdge("Top", UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, EdgeThickness)),
                Side = "T"
            },
            {
                Button = MakeEdge("Bottom", UDim2.new(0, 0, 1, -EdgeThickness), UDim2.new(1, 0, 0, EdgeThickness)),
                Side = "B"
            },
        }

        local BeginResizing = function(Side)
            Resizing = true
            CurrentSide = Side

            StartMouse = UserInputService:GetMouseLocation()

            StartPosition = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset)
            StartSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset)

            for _, Value in Edges do
                Value.Button.Instance.BackgroundTransparency = (Value.Side == Side) and 0 or 1
            end
        end

        local EndResizing = function()
            Resizing = false
            CurrentSide = nil

            for _, Value in Edges do
                Value.Button.Instance.BackgroundTransparency = 1
            end
        end

        for _, Value in Edges do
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

            Self:Tween({Position = UDim2.fromOffset(x, y)}, TweenInfo.new(0.65, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
            Self:Tween({Size = UDim2.fromOffset(w, h)}, TweenInfo.new(0.65, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
        end)
    end

    Library.IsMouseOverFrame = function(Self)
        if not Self.Instance then
            return
        end

        local Object = Self.Instance
        local MousePosition = Vector2.new(Mouse.X, Mouse.Y)

        return MousePosition.X >= Object.AbsolutePosition.X and MousePosition.X <= Object.AbsolutePosition.X + Object.AbsoluteSize.X
        and MousePosition.Y >= Object.AbsolutePosition.Y and MousePosition.Y <= Object.AbsolutePosition.Y + Object.AbsoluteSize.Y
    end

    Library.SafeCall = function(Self, Function, ...)
        local Arguments = { ... }
        local Success, Result = pcall(Function, table.unpack(Arguments))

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
            warn("Failed to get config:\n" .. Result)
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
        local ReturnList = { }
        local List = listfiles(Library.Directory .. Library.Folders.Configs)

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
                Object[Property] = Library.Theme[Value] or Value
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
    end

    Library.ChangeTheme = function(Self, Theme, Color)
        Library.Theme[Theme] = Color

        for _, Item in Library.ThemingStuff do
            for Property, Value in Item.Properties do
                if type(Value) == "string" and Value == Theme then
                    Item.Item[Property] = Color
                elseif type(Value) == "function" then
                    Item.Item[Property] = Value()
                end
            end
        end
    end

    Library.OnHover = function(Self, OnHoverEnter, OnHoverLeave)
        local Object = Self.Instance

        if not Object then
            return
        end

        Library:Connect(Object.MouseEnter, OnHoverEnter)
        Library:Connect(Object.MouseLeave, OnHoverLeave)
    end

    Library.GetScreenScale = function(Self)
        local Scale = 1

        for _, Obj in Library.Holder.Instance:GetDescendants() do
            if Obj:IsA("UIScale") then
                Scale *= Obj.Scale
            end
        end

        return Scale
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
                if type(Value) == "table" and Value.Color and Value.Flag:find("Theming") then
                    Config[Index] = {Color = "#" .. Value.HexValue, Alpha = Value.Alpha}
                end
            end
        end)

        if not Success then
            warn("Failed to get theme:\n" .. Result)
            return
        end

        return HttpService:JSONEncode(Config)
    end

    Library.LoadTheme = function(Self, Config)
        local Decoded = HttpService:JSONDecode(Config)

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Decoded do
                local SetFunction = Library.SetFlags[Index]

                if not SetFunction then
                    continue
                end

                if type(Value) == "table" and Value.Color then
                    SetFunction(Value.Color, Value.Alpha)
                end
            end
        end)

        return Success, Result
    end

    Library.GetThemesList = function(Self, Element)
        local ReturnList = { }
        local List = listfiles(Library.Directory .. Library.Folders.Themes)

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

    Library.Holder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library.UIScale = Instance.new("UIScale")
    Library.UIScale.Scale = Library.UIScaleValue
    Library.UIScale.Parent = Library.Holder.Instance

    Library.NotifHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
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

    -- Preset themes
    Library:Thread(function()
        writefile(Library.Directory .. Library.Folders.Themes .. "/Sky.json", '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#93eeff","Alpha":0},"BackgroundTheming":{"Color":"#141718","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"keybindModeDropdown":"Toggle","keybind2ModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#444949","Alpha":0},"keybind2ShowInKeybindsList":true,"target":"Head","OutlineTheming":{"Color":"#292d2e","Alpha":0},"keybind3ShowInKeybindsList":true,"InlineTheming":{"Color":"#1f2324","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#2e3131","Alpha":0},"Element 2Theming":{"Color":"#454a4b","Alpha":0},"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"ThemeName":"Sky","BorderTheming":{"Color":"#1a1d1d","Alpha":0},"AutoParry":false,"ConfigName":"","keybindShowInKeybindsList":true,"Inactive TextTheming":{"Color":"#868686","Alpha":0},"walkspeed":16,"TextTheming":{"Color":"#ffffff","Alpha":0},"MenuKeybindShowInKeybindsList":true,"textbox":"default"}')
        writefile(Library.Directory .. Library.Folders.Themes .. "/Magma.json", '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#e92b1a","Alpha":0},"BackgroundTheming":{"Color":"#221c1c","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"keybindModeDropdown":"Toggle","keybind2ModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#362a2a","Alpha":0},"keybind2ShowInKeybindsList":true,"target":"Head","OutlineTheming":{"Color":"#291d1d","Alpha":0},"keybind3ShowInKeybindsList":true,"InlineTheming":{"Color":"#1f1717","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#292121","Alpha":0},"Element 2Theming":{"Color":"#363131","Alpha":0},"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"ThemeName":"Magma","BorderTheming":{"Color":"#000000","Alpha":0},"AutoParry":true,"ConfigName":"","keybindShowInKeybindsList":true,"Inactive TextTheming":{"Color":"#867979","Alpha":0},"walkspeed":16,"TextTheming":{"Color":"#d0cfe3","Alpha":0},"MenuKeybindShowInKeybindsList":true,"textbox":"default"}')
        writefile(Library.Directory .. Library.Folders.Themes .. "/Sand.json", '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#ffe593","Alpha":0},"BackgroundTheming":{"Color":"#2d2e25","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"keybindModeDropdown":"Toggle","keybind2ModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#47473b","Alpha":0},"keybind2ShowInKeybindsList":true,"target":"Head","OutlineTheming":{"Color":"#585344","Alpha":0},"keybind3ShowInKeybindsList":true,"InlineTheming":{"Color":"#3f4137","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#36362c","Alpha":0},"Element 2Theming":{"Color":"#414133","Alpha":0},"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"ThemeName":"Sand","BorderTheming":{"Color":"#141403","Alpha":0},"AutoParry":false,"ConfigName":"","keybindShowInKeybindsList":true,"Inactive TextTheming":{"Color":"#888784","Alpha":0},"walkspeed":16,"TextTheming":{"Color":"#d0cfe3","Alpha":0},"MenuKeybindShowInKeybindsList":true,"textbox":"default"}')
        writefile(Library.Directory .. Library.Folders.Themes .. "/Navy.json", '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#0066ff","Alpha":0},"BackgroundTheming":{"Color":"#1c1e24","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"Watermark":true,"keybind2ModeDropdown":"Toggle","keybindModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#282b31","Alpha":0},"keybind2ShowInKeybindsList":true,"ThemeName":"Navy","InlineTheming":{"Color":"#202229","Alpha":0},"textbox":"default","OutlineTheming":{"Color":"#252a36","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"BorderTheming":{"Color":"#030303","Alpha":0},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#1d202b","Alpha":0},"Keybind list":true,"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"AutoParry":true,"keybind3ShowInKeybindsList":true,"Element 2Theming":{"Color":"#3e414b","Alpha":0},"keybindShowInKeybindsList":true,"ConfigName":"","Inactive TextTheming":{"Color":"#65697e","Alpha":0},"walkspeed":34,"TextTheming":{"Color":"#a5a4bb","Alpha":0},"MenuKeybindShowInKeybindsList":true,"target":"Head"}')
    end)

    -- Mobile Toggle UI using MainFrame styling
    Library.CreateMobileToggle = function(Self, TargetWindow)
        if Self.ToggleUI then
            return Self.ToggleUI
        end

        local Root = Self.MainFrame or Library.Holder.Instance

        local Outline = Library:Create("Frame", {
            Name = "\0",
            Parent = Root,
            Position = UDim2.new(0, 10, 0, GuiInset + 72),
            Size = UDim2.new(0, 88, 0, 32),
            BorderSizePixel = 0,
            ZIndex = 20,
            BackgroundColor3 = Library.Theme["Border"]
        }):AddToTheme({BackgroundColor3 = "Border"})

        Outline:MakeDraggable()

        local Inline = Library:Create("Frame", {
            Name = "\0",
            Parent = Outline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            ZIndex = 21,
            BackgroundColor3 = Library.Theme["Outline"]
        }):AddToTheme({BackgroundColor3 = "Outline"})

        local Background = Library:Create("Frame", {
            Name = "\0",
            Parent = Inline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            ZIndex = 22,
            BackgroundColor3 = Library.Theme["Background"]
        }):AddToTheme({BackgroundColor3 = "Background"})

        local Liner = Library:Create("Frame", {
            Name = "\0",
            Parent = Background.Instance,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 0, 2),
            BorderSizePixel = 0,
            ZIndex = 24,
            BackgroundColor3 = Library.Theme["Accent"]
        }):AddToTheme({BackgroundColor3 = "Accent"})

        Library:Create("ImageLabel", {
            Name = "\0",
            Parent = Liner.Instance,
            ImageColor3 = Library.Theme["Accent"],
            ScaleType = Enum.ScaleType.Slice,
            ImageTransparency = 0.8,
            Size = UDim2.new(1, 14, 1, 14),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Image = "http://www.roblox.com/asset/?id=18245826428",
            BackgroundTransparency = 1,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BorderSizePixel = 0,
            ZIndex = 23,
            SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79))
        }):AddToTheme({ImageColor3 = "Accent"})

        local Button = Library:Create("TextButton", {
            Name = "\0",
            Parent = Background.Instance,
            FontFace = Library.Font,
            TextSize = Library.FontSize,
            Text = "toggle ui",
            TextColor3 = Library.Theme["Text"],
            BackgroundColor3 = Library.Theme["Inline"],
            Size = UDim2.new(1, -6, 1, -8),
            Position = UDim2.new(0, 3, 0, 5),
            BorderSizePixel = 0,
            AutoButtonColor = false,
            ZIndex = 25
        }):AddToTheme({BackgroundColor3 = "Inline", TextColor3 = "Text"})

        Button:OnHover(function()
            Button:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
        end, function()
            Button:Tween({BackgroundColor3 = Library.Theme["Inline"]})
        end)

        Button:Connect("MouseButton1Down", function()
            if TargetWindow and TargetWindow.SetOpen then
                TargetWindow:SetOpen(not TargetWindow.IsOpen)
            end
        end)

        Self.ToggleUI = Outline
        return Outline
    end

    do
        local ColorpickerInfo = TweenInfo.new(Library.ColorpickerAnimation.Time, Enum.EasingStyle[Library.ColorpickerAnimation.Style], Enum.EasingDirection[Library.ColorpickerAnimation.Direction])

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

            local Items = { } do
                Items["ColorpickerButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 23, 0, 9),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83)
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163))
                    }
                })

                Items["ColorpickerWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    Visible = false,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 1049, 0, 216),
                    Size = UDim2.new(0, 240, 0, 190),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({Color = 'Border'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({Color = 'Outline'})

                Items["CurrentColor"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 10, 1, -10),
                    Size = UDim2.new(1, -20, 0, 10),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83)
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["CurrentColor"].Instance,
                    Rotation = 90,
                    Color = ColorSequence.new{
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163))
                    }
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CurrentColor"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({Color = 'Outline'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["CurrentColor"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({Color = 'Border'})

                Items["Alpha"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -10, 0, 10),
                    Size = UDim2.new(0, 15, 1, -40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83)
                })

                Items["Fill"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Fill"].Instance,
                    Rotation = -90,
                    Transparency = NumberSequence.new{
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    }
                })

                Items["AlphaDragger"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["AlphaDragger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({Color = 'Border'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({Color = 'Border'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Alpha"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({Color = 'Outline'})

                Items["Hue"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -35, 0, 10),
                    Size = UDim2.new(0, 15, 1, -40),
                    BorderSizePixel = 0
                })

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
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["HueDragger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({Color = 'Border'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({Color = 'Border'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Hue"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({Color = 'Outline'})

                Items["Palette"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ColorpickerWindow"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 10, 0, 10),
                    Size = UDim2.new(1, -70, 1, -40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(255, 57, 83)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"],
                    BorderOffset = UDim.new(0, 1)
                }):AddToTheme({Color = 'Border'})

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Palette"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Outline"]
                }):AddToTheme({Color = 'Outline'})

                Items["Saturation"] = Library:Create("Frame", {
                    Name = "\0",
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    Parent = Items["Palette"].Instance,
                    Size = UDim2.new(1, 1, 1, 0),
                    BorderSizePixel = 0
                })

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
                    Size = UDim2.new(1, 1, 1, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                })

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
                    Size = UDim2.new(0, 1, 0, 1),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel = 0
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["PaletteDragger"].Instance,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                    LineJoinMode = Enum.LineJoinMode.Miter,
                    Color = Library.Theme["Border"]
                }):AddToTheme({Color = 'Border'})

                Colorpicker.Items = Items
            end

            function Colorpicker:SetVisibility(Bool)
                Items["ColorpickerButton"].Instance.Visible = Bool
            end

            function Colorpicker:Update(IsFromAlpha)
                local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                Colorpicker.Color = Color3.fromHSV(Hue, Saturation, Value)
                Colorpicker.HexValue = Colorpicker.Color:ToHex()

                Items["ColorpickerButton"]:Tween({BackgroundColor3 = Colorpicker.Color})
                Items["Palette"]:Tween({BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)})

                Flags[Colorpicker.Flag] = {
                    Alpha = Colorpicker.Alpha,
                    Color = Colorpicker.Color,
                    HexValue = Colorpicker.HexValue,
                    Flag = Colorpicker.Flag,
                    Transparency = 1 - Colorpicker.Alpha
                }

                Items["CurrentColor"]:Tween({BackgroundColor3 = Colorpicker.Color})

                if not IsFromAlpha then
                    Items["Alpha"]:Tween({BackgroundColor3 = Colorpicker.Color})
                end

                if Data.Callback then
                    Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                end
            end

            local Debounce = false
            local ColorpickerWindow = Items["ColorpickerWindow"].Instance
            local ColorpickerButton = Items["ColorpickerButton"].Instance
            local IsSettings = Data.Section and Data.Section.IsSettings

            function Colorpicker:SetOpen(Bool)
                if Debounce then return end
                Colorpicker.IsOpen = Bool
                Debounce = true

                if Colorpicker.IsOpen then
                    ColorpickerWindow.Position = Library:PopupPosition(ColorpickerButton, ColorpickerWindow, 0)
                    ColorpickerWindow.Visible = true
                    Items["ColorpickerWindow"]:Tween({Position = Library:PopupPosition(ColorpickerButton, ColorpickerWindow, 10)})
                    Items["ColorpickerWindow"]:FadeDescendants(true, function() Debounce = false end)

                    for _, Value in Library.OpenFrames do
                        if Value ~= IsSettings then Value:SetOpen(false) end
                    end
                    Library.OpenFrames[Colorpicker] = Colorpicker
                else
                    Items["ColorpickerWindow"]:Tween({Position = Library:PopupPosition(ColorpickerButton, ColorpickerWindow, -10)})
                    Items["ColorpickerWindow"]:FadeDescendants(false, function() Debounce = false end)
                    Library.OpenFrames[Colorpicker] = nil
                end

                local Descendants = ColorpickerWindow:GetDescendants()
                table.insert(Descendants, ColorpickerWindow)
                for _, Value in Descendants do
                    if Value.ClassName:find("UI") then continue end
                    Value.ZIndex = Colorpicker.IsOpen and (IsSettings and Library.ZIndexOrder.ColorpickerWindow + 4 or Library.ZIndexOrder.ColorpickerWindow) or 1
                end
            end

            Items["ColorpickerWindow"]:VisibleCheck()

            local SlidingPalette, PaletteChanged = false
            function Colorpicker:SlidePalette(Input)
                if not Input or not SlidingPalette then return end
                local ValueX = math.clamp(1 - (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local ValueY = math.clamp(1 - (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)
                Colorpicker.Saturation, Colorpicker.Value = ValueX, ValueY
                local SlideX = math.clamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local SlideY = math.clamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)
                Items["PaletteDragger"]:Tween({Position = UDim2.new(SlideX, 0, SlideY, 0)}, ColorpickerInfo)
                Colorpicker:Update()
            end

            local SlidingHue, HueChanged = false
            function Colorpicker:SlideHue(Input)
                if not Input or not SlidingHue then return end
                local ValueY = math.clamp((Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y, 0, 1)
                Colorpicker.Hue = ValueY
                Items["HueDragger"]:Tween({Position = UDim2.new(0, 0, math.clamp(ValueY, 0, 0.99), 0)}, ColorpickerInfo)
                Colorpicker:Update()
            end

            local SlidingAlpha, AlphaChanged = false
            function Colorpicker:SlideAlpha(Input)
                if not Input or not SlidingAlpha then return end
                local ValueY = math.clamp((Input.Position.Y - Items["Alpha"].Instance.AbsolutePosition.Y) / Items["Alpha"].Instance.AbsoluteSize.Y, 0, 1)
                Colorpicker.Alpha = ValueY
                Items["AlphaDragger"]:Tween({Position = UDim2.new(0, 0, math.clamp(ValueY, 0, 0.99), 0)}, ColorpickerInfo)
                Colorpicker:Update(true)
            end

            function Colorpicker:Set(Color, Alpha)
                if type(Color) == "table" then Color = Color3.fromRGB(Color[1], Color[2], Color[3])
                elseif type(Color) == "string" then Color = Color3.fromHex(Color) end
                Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                Colorpicker.Alpha = Alpha or 0
                Items["PaletteDragger"]:Tween({Position = UDim2.new(math.clamp(1 - Colorpicker.Saturation, 0, 0.99), 0, math.clamp(1 - Colorpicker.Value, 0, 0.99), 0)}, ColorpickerInfo)
                Items["HueDragger"]:Tween({Position = UDim2.new(0, 0, math.clamp(Colorpicker.Hue, 0, 0.99), 0)}, ColorpickerInfo)
                Items["AlphaDragger"]:Tween({Position = UDim2.new(0, 0, math.clamp(Colorpicker.Alpha, 0, 0.99), 0)}, ColorpickerInfo)
                Colorpicker:Update()
            end

            Items["ColorpickerButton"]:Connect("MouseButton1Down", function() Colorpicker:SetOpen(not Colorpicker.IsOpen) end)
            Items["Palette"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingPalette = true; Colorpicker:SlidePalette(Input)
                    if PaletteChanged then return end
                    PaletteChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then SlidingPalette = false; PaletteChanged:Disconnect(); PaletteChanged = nil end
                    end)
                end
            end)
            Items["Hue"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingHue = true; Colorpicker:SlideHue(Input)
                    if HueChanged then return end
                    HueChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then SlidingHue = false; HueChanged:Disconnect(); HueChanged = nil end
                    end)
                end
            end)
            Items["Alpha"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingAlpha = true; Colorpicker:SlideAlpha(Input)
                    if AlphaChanged then return end
                    AlphaChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then SlidingAlpha = false; AlphaChanged:Disconnect(); AlphaChanged = nil end
                    end)
                end
            end)
            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if SlidingPalette then Colorpicker:SlidePalette(Input) end
                    if SlidingHue then Colorpicker:SlideHue(Input) end
                    if SlidingAlpha then Colorpicker:SlideAlpha(Input) end
                end
            end)
            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Colorpicker.IsOpen and not Items["ColorpickerWindow"]:IsMouseOverFrame() then Colorpicker:SetOpen(false) end
                end
            end)

            if Data.Default then Colorpicker:Set(Data.Default, Data.Alpha) end
            SetFlags[Colorpicker.Flag] = function(Value, Alpha) Colorpicker:Set(Value, Alpha) end
            return Colorpicker, Items
        end

        Library.CreateKeybind = function(Self, Data)
            local Keybind = { Flag = Data.Flag, IsOpen = false, Key = "", Mode = "", Value = "", Toggled = false, Picking = false, Items = { } }
            local Items = { } do
                Items["KeyButtonOutline"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Data.Parent.Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Size = UDim2.new(0, 0, 0, 13), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["KeyButtonOutline"].Instance, PaddingTop = UDim.new(0, 1), PaddingBottom = UDim.new(0, 1), PaddingRight = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1) })
                Items["KeyButton"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["KeyButtonOutline"].Instance, TextColor3 = Library.Theme["Text"], Text = "none", AutoButtonColor = false, Size = UDim2.new(1, 0, 1, 0), BorderSizePixel = 0, TextXAlignment = Enum.TextXAlignment.Left, AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Library.Theme["Element 2"] }):AddToTheme({BackgroundColor3 = 'Element 2', TextColor3 = 'Text'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["KeyButton"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["KeyButton"].Instance, PaddingBottom = UDim.new(0, 2), PaddingRight = UDim.new(0, 5), PaddingLeft = UDim.new(0, 6) })
                Items["KeybindWindow"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Library.Holder.Instance, Visible = false, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Size = UDim2.new(0, 200, 0, 50), Position = UDim2.new(0.5749104022979736, 0, 0.8196721076965332, 0), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Library.Theme["Background"] }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["KeybindWindow"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = 'Border'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["KeybindWindow"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["KeybindWindow"].Instance, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8) })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["KeybindWindow"].Instance, Padding = UDim.new(0, 8) })
                Keybind.Items = Items
            end

            Items["KeyButton"]:OnHover(function() Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}) end, function() Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme.Element}) end)

            local Debounce = false
            local KeybindWindow = Items["KeybindWindow"].Instance
            local KeyButton = Items["KeyButton"].Instance
            local IsSettings = Data.Section and Data.Section.IsSettings

            function Keybind:SetOpen(Bool)
                if Debounce then return end
                Keybind.IsOpen = Bool; Debounce = true
                if Keybind.IsOpen then
                    KeybindWindow.Visible = true
                    KeybindWindow.Position = Library:PopupPosition(KeyButton, KeybindWindow, 0)
                    Items["KeybindWindow"]:Tween({Position = Library:PopupPosition(KeyButton, KeybindWindow, 10)})
                    Items["KeybindWindow"]:FadeDescendants(true, function() Debounce = false end)
                    for _, Value in Library.OpenFrames do if Value ~= IsSettings then Value:SetOpen(false) end end
                    Library.OpenFrames[Keybind] = Keybind
                else
                    Items["KeybindWindow"]:Tween({Position = Library:PopupPosition(KeyButton, KeybindWindow, -10)})
                    Items["KeybindWindow"]:FadeDescendants(false, function() Debounce = false end)
                    Library.OpenFrames[Keybind] = nil
                end
                local Descendants = KeybindWindow:GetDescendants()
                table.insert(Descendants, KeybindWindow)
                for _, Value in Descendants do
                    if Value.ClassName:find("UI") then continue end
                    Value.ZIndex = Keybind.IsOpen and (IsSettings and Library.ZIndexOrder.KeybindWindow or Library.ZIndexOrder.KeybindWindow + 1) or 1
                end
            end

            Items["KeybindWindow"]:VisibleCheck()

            function Keybind:SetMode()
                Flags[Keybind.Flag] = { Mode = Keybind.Mode, Key = Keybind.Key, Toggled = Keybind.Toggled }
                if Data.Callback then Library:SafeCall(Data.Callback, Keybind.Toggled) end
            end

            local KeybindObject = (Library.KeyList and Data.Name ~= "Menu Keybind") and Library.KeyList:Add("", "", "") or nil
            local Update = function()
                if KeybindObject then
                    KeybindObject:Set(Data.Name, Keybind.Mode, Keybind.Value)
                    KeybindObject:SetStatus(Keybind.Toggled)
                end
            end

            local ModeDropdown = Library:Dropdown({
                Name = "Mode", Flag = Keybind.Flag .. "ModeDropdown", Parent = Items["KeybindWindow"],
                Items = { "Toggle", "Hold", "Always" }, Default = "Toggle",
                Callback = function(Value)
                    Keybind.Mode = Value; Keybind:SetMode()
                    if Value == "Always" then Keybind:Press(true) end
                    Update()
                end
            })

            Library:Toggle({
                Name = "Show in keybinds list", Flag = Keybind.Flag .. "ShowInKeybindsList", Parent = Items["KeybindWindow"], Default = true,
                Callback = function(Value) if KeybindObject then KeybindObject:SetVis(Value); Update() end end
            })

            function Keybind:Press(Bool)
                if Keybind.Mode == "Toggle" then Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.Mode == "Hold" then Keybind.Toggled = Bool
                elseif Keybind.Mode == "Always" then Keybind.Toggled = true end
                Flags[Keybind.Flag] = { Mode = Keybind.Mode, Key = Keybind.Key, Toggled = Keybind.Toggled }
                if Data.Callback then Library:SafeCall(Data.Callback, Keybind.Toggled) end
                Update()
            end

            function Keybind:Set(Key)
                if string.find(tostring(Key), "Enum") then
                    Keybind.Key = tostring(Key)
                    local Clean = Key.Name == "Backspace" and "none" or Key.Name
                    local KeyString = Keys[Keybind.Key] or string.gsub(Clean, "Enum.", "") or "none"
                    local TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "none"
                    Keybind.Value = TextToDisplay; Items["KeyButton"].Instance.Text = TextToDisplay:lower()
                    Keybind:SetMode(); Update()
                elseif type(Key) == "table" then
                    local RealKey = Key.Key == "Backspace" and "none" or Key.Key
                    Keybind.Key = tostring(Key.Key); Keybind.Mode = Key.Mode or "Toggle"
                    local KeyString = Keys[Keybind.Key] or string.gsub(tostring(RealKey), "Enum.", "") or RealKey
                    local TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "")
                    Keybind.Value = TextToDisplay; Items["KeyButton"].Instance.Text = TextToDisplay:lower()
                    Keybind:SetMode(); Update()
                elseif table.find({"Toggle", "Hold", "Always"}, Key) then
                    Keybind.Mode = Key; Keybind:SetMode(); Update()
                end
                Keybind.Picking = false
            end

            Items["KeyButton"]:Connect("MouseButton1Click", function()
                Keybind.Picking = true; Items["KeyButton"].Instance.Text = ". . ."
                local InputBegan
                InputBegan = UserInputService.InputBegan:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.Keyboard then Keybind:Set(Input.KeyCode)
                    else Keybind:Set(Input.UserInputType) end
                    InputBegan:Disconnect(); InputBegan = nil
                end)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input, GPE)
                if Keybind.Value == "none" then return end
                if not GPE and (tostring(Input.KeyCode) == Keybind.Key or tostring(Input.UserInputType) == Keybind.Key) then
                    if Keybind.Mode == "Toggle" then Keybind:Press() else Keybind:Press(true) end
                end
                if Input.UserInputType == Enum.UserInputType.MouseButton1 and Keybind.IsOpen then
                    if not Items["KeybindWindow"]:IsMouseOverFrame() and not ModeDropdown.Items.OptionHolder:IsMouseOverFrame() then
                        Keybind:SetOpen(false)
                    end
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input, GPE)
                if GPE or Keybind.Value == "None" then return end
                if tostring(Input.KeyCode) == Keybind.Key or tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.Mode == "Hold" then Keybind:Press(false) elseif Keybind.Mode == "Always" then Keybind:Press(true) end
                end
            end)

            Items["KeyButton"]:Connect("MouseButton2Down", function() Keybind:SetOpen(not Keybind.IsOpen) end)
            if Data.Default then Keybind:Set({ Mode = Data.Mode or "Toggle", Key = Data.Default }) end
            SetFlags[Keybind.Flag] = function(Value) Keybind:Set(Value) end
            return Keybind, Items
        end

        Library.Watermark = function(Self, Params)
            Params = Params or { }
            local Watermark = { Name = Params.Name or Params.name or "Watermark", Items = { } }
            local Items = { } do
                Items["Watermark"] = Library:Create("Frame", { Name = "\0", Parent = Library.Holder.Instance, AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 10, 0, GuiInset + 10), Size = UDim2.new(0, 0, 0, 53), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Library.Theme["Background"] }):AddToTheme({BackgroundColor3 = 'Background'})
                Items["Watermark"]:MakeDraggable()
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Watermark"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = 'Border'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Watermark"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Watermark"].Instance, PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10) })
                Items["Liner"] = Library:Create("Frame", { Name = "\0", Parent = Items["Watermark"].Instance, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 1, 0, 0), Size = UDim2.new(1, 2, 0, 2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Accent"] }):AddToTheme({BackgroundColor3 = 'Accent'})
                Items["Glow"] = Library:Create("ImageLabel", { Name = "\0", Parent = Items["Liner"].Instance, ImageColor3 = Library.Theme["Accent"], ScaleType = Enum.ScaleType.Slice, ImageTransparency = 0.800000011920929, Size = UDim2.new(1, 25, 1, 25), AnchorPoint = Vector2.new(0.5, 0.5), Image = "http://www.roblox.com/asset/?id=18245826428", BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 0), BorderSizePixel = 0, SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)) }):AddToTheme({ImageColor3 = 'Accent'})
                Items["Inline"] = Library:Create("Frame", { Name = "\0", Parent = Items["Watermark"].Instance, Size = UDim2.new(0, 0, 0, 25), Position = UDim2.new(0, 0, 0, 6), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Library.Theme["Inline"] }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Inline"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = 'Outline'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Inline"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = 'Border'})
                Items["Holder"] = Library:Create("Frame", { Name = "\0", Parent = Items["Inline"].Instance, BackgroundTransparency = 1, Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["Holder"].Instance, VerticalAlignment = Enum.VerticalAlignment.Center, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Holder"].Instance, PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8) })
                Items["Title"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Holder"].Instance, TextColor3 = Library.Theme["Accent"], Text = Watermark.Name, BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Accent'})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Title"].Instance, PaddingBottom = UDim.new(0, 2) })
                Watermark.Items = Items
            end

            function Watermark:SetVisibility(Bool) Items["Watermark"].Instance.Visible = Bool end
            function Watermark:SetText(Text) Items["Title"].Instance.Text = tostring(Text) end
            function Watermark:Add(Text)
                Library:Create("Frame", { Name = "\0", Parent = Items["Holder"].Instance, Size = UDim2.new(0, 1, 1, -10), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                local NewItem = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Holder"].Instance, TextColor3 = Library.Theme["Text"], Text = Text, BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Text'})
                function NewItem:SetText(T) NewItem.Instance.Text = tostring(T) end
                function NewItem:SetVisibility(B) NewItem.Instance.Visible = B end
                return NewItem
            end

            Self.Watermark = Watermark
            return setmetatable(Watermark, Library)
        end

        local KeybindTweenInfo = TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

        Library.KeybindList = function(Self)
            local KeybindList = { Items = {}, Keys = {} }
            local Items = {} do
                Items["KeybindList"] = Library:Create("Frame", { Name = "\0", Parent = Library.Holder.Instance, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0), Size = UDim2.new(0, 34, 0, 53), ClipsDescendants = true, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Background"] }):AddToTheme({BackgroundColor3 = "Background"})
                Items["KeybindList"]:MakeDraggable()
                Library:Create("UIStroke", { Parent = Items["KeybindList"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = "Border"})
                Library:Create("UIStroke", { Parent = Items["KeybindList"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = "Outline"})
                Library:Create("UIPadding", { Parent = Items["KeybindList"].Instance, PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12), PaddingRight = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10) })
                Items["Liner"] = Library:Create("Frame", { Parent = Items["KeybindList"].Instance, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 1, 0, 0), Size = UDim2.new(1, 2, 0, 2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Accent"] }):AddToTheme({BackgroundColor3 = "Accent"})
                Items["Glow"] = Library:Create("ImageLabel", { Parent = Items["Liner"].Instance, ImageColor3 = Library.Theme["Accent"], ScaleType = Enum.ScaleType.Slice, ImageTransparency = 0.8, Size = UDim2.new(1, 25, 1, 25), AnchorPoint = Vector2.new(0.5, 0.5), Image = "http://www.roblox.com/asset/?id=18245826428", BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 0), BorderSizePixel = 0, SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)) }):AddToTheme({ImageColor3 = "Accent"})
                Items["Inline"] = Library:Create("Frame", { Parent = Items["KeybindList"].Instance, Size = UDim2.new(0, 8, 0, 25), Position = UDim2.new(0, 0, 0, 6), ClipsDescendants = true, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Inline"] }):AddToTheme({BackgroundColor3 = "Inline"})
                Library:Create("UIStroke", { Parent = Items["Inline"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = "Outline"})
                Library:Create("UIStroke", { Parent = Items["Inline"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = "Border"})
                Items["Content"] = Library:Create("Frame", { Parent = Items["Inline"].Instance, BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(0, 0, 0, 25), BorderSizePixel = 0 })
            end

            Library.KeyList = KeybindList
            Self.KeybindList = KeybindList

            function KeybindList:SetVisibility(Bool) Items["KeybindList"].Instance.Visible = Bool end

            function KeybindList:UpdateSize()
                local Width, Y, Count = 0, 6, 0
                for _, Value in KeybindList.Keys do
                    if Value.Showing then
                        local RowHeight = 14
                        Value.Object.Instance.Visible = true
                        Width = math.max(Width, Value.Object.Instance.TextBounds.X)
                        Value.Object:Tween({Position = UDim2.new(0, 8, 0, Y), Size = UDim2.new(0, Value.Object.Instance.TextBounds.X, 0, RowHeight), TextTransparency = 0}, KeybindTweenInfo)
                        Y += RowHeight + 4; Count += 1
                    end
                end
                local TargetHeight = Count > 0 and math.max(25, Y + 5) or 25
                Items["Content"].Instance.Size = UDim2.new(0, Width, 0, TargetHeight)
                Items["Inline"]:Tween({Size = UDim2.new(0, Width + 14, 0, TargetHeight)}, KeybindTweenInfo)
                Items["KeybindList"]:Tween({Size = UDim2.new(0, Width + 34, 0, TargetHeight + 28)}, KeybindTweenInfo)
                Items["KeybindList"].Instance.Visible = (Count > 0)
            end

            function KeybindList:Add(Name, Mode, Key)
                local NewKeyText = Library:Create("TextLabel", { Parent = Items["Content"].Instance, FontFace = Library.Font, TextSize = Library.FontSize, TextColor3 = Library.Theme["Text"], Text = Name .. " - " .. Mode .. " [" .. Key .. "]", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(0, 0, 0, 14), Position = UDim2.new(0, -8, 0, 6), TextTransparency = 1, Visible = false, TextYAlignment = Enum.TextYAlignment.Center, TextXAlignment = Enum.TextXAlignment.Left }):AddToTheme({TextColor3 = "Text"})
                local CanShow = true
                local NewKey = { Object = NewKeyText, Showing = false }
                table.insert(KeybindList.Keys, NewKey)
                function NewKey:SetVis(Bool) CanShow = Bool; if not Bool then NewKey:SetStatus(false) end end
                function NewKey:Set(N, M, K) NewKey.Object.Instance.Text = N .. " - " .. M .. " [" .. K .. "]"; KeybindList:UpdateSize() end
                function NewKey:SetStatus(Bool)
                    Bool = Bool and CanShow
                    if NewKey.Showing == Bool then return end
                    NewKey.Showing = Bool
                    if Bool then
                        NewKeyText.Instance.Visible = true
                        NewKeyText.Instance.TextTransparency = 1
                        KeybindList:UpdateSize()
                    else
                        NewKeyText:Tween({TextTransparency = 1}, KeybindTweenInfo)
                        KeybindList:UpdateSize()
                        task.delay(KeybindTweenInfo.Time, function() if not NewKey.Showing then NewKeyText.Instance.Visible = false end end)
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
            local Notification = { Duration = Duration, Removing = false, Items = {} }
            local Padding, Spacing = 8, 8

            local function UpdatePositions()
                local Y = GuiInset + Padding + 5
                for _, Value in Library.Notifications do
                    local Height = Value.Items["Notification"].Instance.AbsoluteSize.Y
                    Value.Items["Notification"]:Tween({Position = UDim2.new(0, Padding, 0, Y)}, NotifTweenInfo)
                    Y += Height + Spacing
                end
            end

            local Items = {} do
                Items["Notification"] = Library:Create("Frame", { Name = "\0", Parent = Library.NotifHolder.Instance, Size = UDim2.new(0, 0, 0, 25), AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, -260, 0, GuiInset + Padding + 5), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Library.Theme["Inline"] }):AddToTheme({BackgroundColor3 = "Inline"})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Notification"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = "Border"})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Notification"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = "Outline"})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Notification"].Instance, PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8) })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Notification"].Instance, TextColor3 = Library.Theme["Accent"], Text = Name, AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1, Position = UDim2.new(0, 3, 0.5, -1), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = "Text"})
                Items["Liner"] = Library:Create("Frame", { Name = "\0", Parent = Items["Notification"].Instance, Position = UDim2.new(0, -8, 0, 0), Size = UDim2.new(0, 1, 1, 0), BorderSizePixel = 0, BackgroundColor3 = Color })
                Items["DurationLiner"] = Library:Create("Frame", { Name = "\0", Parent = Items["Notification"].Instance, Position = UDim2.new(0, -8, 0, 0), Size = UDim2.new(1, 16, 0, 1), BorderSizePixel = 0, BackgroundColor3 = Color })
                Notification.Items = Items
            end

            local FadeNotification = function(Transparency)
                Items["Notification"]:Tween({BackgroundTransparency = Transparency}, NotifTweenInfo)
                for _, Value in Items["Notification"].Instance:GetDescendants() do
                    if Value:IsA("TextLabel") then Library:Tween({TextTransparency = Transparency}, NotifTweenInfo, Value)
                    elseif Value:IsA("Frame") then Library:Tween({BackgroundTransparency = Transparency}, NotifTweenInfo, Value)
                    elseif Value:IsA("UIStroke") then Library:Tween({Transparency = Transparency}, NotifTweenInfo, Value) end
                end
            end

            table.insert(Library.Notifications, 1, Notification)
            task.wait()

            local Width = Items["Notification"].Instance.AbsoluteSize.X
            local Height = Items["Notification"].Instance.AbsoluteSize.Y
            Items["Notification"].Instance.Size = UDim2.new(0, Width, 0, Height)
            Items["Notification"].Instance.AutomaticSize = Enum.AutomaticSize.None
            Items["Notification"].Instance.BackgroundTransparency = 1

            for _, Value in Items["Notification"].Instance:GetDescendants() do
                if Value:IsA("TextLabel") then Value.TextTransparency = 1
                elseif Value:IsA("Frame") then Value.BackgroundTransparency = 1
                elseif Value:IsA("UIStroke") then Value.Transparency = 1 end
            end

            UpdatePositions()
            FadeNotification(0)
            Items["DurationLiner"]:Tween({Size = UDim2.new(0, 0, 0, 1)}, TweenInfo.new(Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out))

            task.spawn(function()
                local Tick = tick()
                while tick() - Tick < Duration and not Notification.Removing do task.wait(0.05) end
                if Notification.Removing or not Library then return end
                Notification.Removing = true
                for i, v in Library.Notifications do if v == Notification then table.remove(Library.Notifications, i); break end end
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
            local Window = { Name = Params.Name or Params.name or "Window", IsOpen = true, Pages = { }, Items = { } }

            local Items = { } do
                Items["Outline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 613, 0, 453),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Border"]
                }):AddToTheme({BackgroundColor3 = 'Border'})

                Library.MainFrame = Items["Outline"].Instance

                Items["Outline"]:MakeDraggable()
                Items["Outline"]:MakeResizeable(Vector2.new(Items["Outline"].Instance.AbsoluteSize.X, Items["Outline"].Instance.AbsoluteSize.Y))

                Items["Outline2"] = Library:Create("Frame", { Name = "\0", Parent = Items["Outline"].Instance, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                Items["Background"] = Library:Create("Frame", { Name = "\0", Parent = Items["Outline2"].Instance, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Background"] }):AddToTheme({BackgroundColor3 = 'Background'})
                Items["Liner"] = Library:Create("Frame", { Name = "\0", Parent = Items["Background"].Instance, Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 0, 30), ZIndex = 2, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Accent"] }):AddToTheme({BackgroundColor3 = 'Accent'})
                Items["Glow"] = Library:Create("ImageLabel", { Name = "\0", Parent = Items["Liner"].Instance, ImageColor3 = Library.Theme["Accent"], ScaleType = Enum.ScaleType.Slice, ImageTransparency = 0.800000011920929, Size = UDim2.new(1, 8, 1, 8), AnchorPoint = Vector2.new(0.5, 0.5), Image = "http://www.roblox.com/asset/?id=18245826428", BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 0), BorderSizePixel = 0, SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)) }):AddToTheme({ImageColor3 = 'Accent'})
                Items["Pages"] = Library:Create("Frame", { Name = "\0", Parent = Items["Background"].Instance, AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 0, 0, 30), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Pages"].Instance, PaddingBottom = UDim.new(0, 4), PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8) })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["Pages"].Instance, VerticalAlignment = Enum.VerticalAlignment.Center, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
                Items["Content"] = Library:Create("Frame", { Name = "\0", Parent = Items["Background"].Instance, BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 30), ClipsDescendants = true, Size = UDim2.new(1, 0, 1, -30), BorderSizePixel = 0 })

                Window.Items = Items
            end

            local Debounce = false
            function Window:SetOpen(Bool)
                if Debounce then return end
                for _, Value in Window.Pages do if Value.Debounce then return end end
                Debounce = true
                Window.IsOpen = Bool
                Items["Outline"]:FadeDescendants(Bool, function() Debounce = false end)
                for _, Value in Library.OpenFrames do Value:SetOpen(false) end
            end

            function Window:Center()
                local AbsPos = Items["Outline"].Instance.AbsolutePosition
                Items["Outline"].Instance.AnchorPoint = Vector2.new(0, 0)
                task.wait()
                Items["Outline"].Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                    if UserInputService:GetFocusedTextBox() then return end
                    Window:SetOpen(not Window.IsOpen)
                end
            end)

            local OffsetX, OffsetY, Width = 8, 12, 7
            local WaveHeight, WaveSpeed, WaveSpacing = 4, 2.5, 0.25
            local Letters = { }

            for Index = 1, #Window.Name do
                local Letter = Window.Name:sub(Index, Index)
                local NewLetter = Library:Create("TextLabel", {
                    Name = "\0", Size = UDim2.new(0, Width, 0, 0),
                    Position = UDim2.new(0, OffsetX + ((Index - 1) * Width), 0, OffsetY),
                    BackgroundTransparency = 1, BorderSizePixel = 0, Text = Letter,
                    FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Background"].Instance
                }):AddToTheme({TextColor3 = 'Accent'})

                Letters[Index] = { LetterInstance = NewLetter, X = OffsetX + ((Index - 1) * Width), Y = OffsetY }
            end

            Library:Connect(RunService.RenderStepped, function()
                local Tick = tick()
                for Index, Value in Letters do
                    local oy = math.sin((Tick * WaveSpeed) - (Index * WaveSpacing)) * WaveHeight
                    Value.LetterInstance.Instance.Position = UDim2.new(0, Value.X, 0, Value.Y + oy)
                end
            end)

            Window:Center()
            Library:CreateMobileToggle(Window)
            return setmetatable(Window, Library)
        end

        local PageInfo = TweenInfo.new(Library.TabAnimation.Time, Enum.EasingStyle[Library.TabAnimation.Style], Enum.EasingDirection[Library.TabAnimation.Direction])

        Library.Page = function(Self, Params)
            Params = Params or { }
            local Page = { Name = Params.Name or Params.name or "Page", Window = Self, ColumnsData = { }, Items = { }, Active = false, Debounce = false }
            local Items = { } do
                Items["Inactive"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Page.Window.Items["Pages"].Instance, TextColor3 = Library.Theme["Inactive Text"], Text = Page.Name, AutoButtonColor = false, Size = UDim2.new(0, 0, 0, 20), BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X }):AddToTheme({TextColor3 = 'Inactive Text'})
                Items["Page"] = Library:Create("Frame", { Name = "\0", Parent = Library.UnusedHolder.Instance, BackgroundTransparency = 1, Visible = false, Size = UDim2.new(1, 0, 1, 0), BorderSizePixel = 0 })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["Page"].Instance, FillDirection = Enum.FillDirection.Horizontal, HorizontalFlex = Enum.UIFlexAlignment.Fill, Padding = UDim.new(0, 11), SortOrder = Enum.SortOrder.LayoutOrder, VerticalFlex = Enum.UIFlexAlignment.Fill })
                Items["LeftColumn"] = Library:Create("ScrollingFrame", { Name = "\0", Parent = Items["Page"].Instance, ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0), Active = true, AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 0, BackgroundTransparency = 1, Size = UDim2.new(0, 100, 0, 100), BorderSizePixel = 0, CanvasSize = UDim2.new(0, 0, 0, 0) })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["LeftColumn"].Instance, Padding = UDim.new(0, 15), SortOrder = Enum.SortOrder.LayoutOrder })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["LeftColumn"].Instance, PaddingTop = UDim.new(0, 19), PaddingBottom = UDim.new(0, 15), PaddingRight = UDim.new(0, 2), PaddingLeft = UDim.new(0, 10) })
                Items["RightColumn"] = Library:Create("ScrollingFrame", { Name = "\0", Parent = Items["Page"].Instance, ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0), Active = true, AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 0, BackgroundTransparency = 1, Size = UDim2.new(0, 100, 0, 100), BorderSizePixel = 0, CanvasSize = UDim2.new(0, 0, 0, 0) })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["RightColumn"].Instance, Padding = UDim.new(0, 15), SortOrder = Enum.SortOrder.LayoutOrder })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["RightColumn"].Instance, PaddingTop = UDim.new(0, 19), PaddingBottom = UDim.new(0, 15), PaddingRight = UDim.new(0, 10), PaddingLeft = UDim.new(0, 2) })
                Page.ColumnsData[1] = Items["LeftColumn"]; Page.ColumnsData[2] = Items["RightColumn"]; Page.Items = Items
            end

            Items["Inactive"]:OnHover(function()
                if Page.Active then return end
                Items["Inactive"]:Tween({TextColor3 = Library.Theme.Text})
            end, function()
                if Page.Active then return end
                Items["Inactive"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
            end)

            function Page:Turn()
                local Old = Page.Window.Current
                if Old == Page or Page.Debounce or (Old and Old.Debounce) then return end
                Page.Debounce = true
                if Old then
                    Old.Items["Page"].Instance.Position = UDim2.new(0, 0, 0, 0)
                    Old.Items["Inactive"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                    Old.Items["Inactive"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                    Old.Items["Page"]:Tween({Position = UDim2.new(-1, 0, 0, 0)}, PageInfo)
                    Old.Items["Page"]:FadeDescendants(false, function() Old.Items["Page"].Instance.Parent = Library.UnusedHolder.Instance end)
                    Old.Active = false
                end
                Items["Page"].Instance.Position = UDim2.new(1, 0, 0, 0)
                Items["Page"].Instance.Parent = Page.Window.Items["Content"].Instance
                Items["Page"].Instance.Visible = true
                Items["Page"]:FadeDescendants(true, function() Page.Debounce = false end)
                Items["Inactive"]:ChangeItemTheme({TextColor3 = "Accent"})
                Items["Inactive"]:Tween({TextColor3 = Library.Theme["Accent"]})
                Items["Page"]:Tween({Position = UDim2.new(0, 0, 0, 0)}, PageInfo)
                Page.Window.Current = Page; Page.Active = true
            end

            Items["Inactive"]:Connect("MouseButton1Down", function() Page:Turn() end)
            if #Page.Window.Pages == 0 then Page:Turn() end
            table.insert(Page.Window.Pages, Page)
            return setmetatable(Page, Library)
        end

        Library.Section = function(Self, Params)
            Params = Params or { }
            local Section = { Name = Params.Name or Params.name or "Section", Side = Params.Side or Params.side or 1, Window = Self.Window, Page = Self, Items = { } }
            local Items = { } do
                Items["Section"] = Library:Create("Frame", { Name = "\0", Parent = Section.Page.ColumnsData[Section.Side].Instance, Size = UDim2.new(1, 0, 0, 0), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Library.Theme["Inline"] }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Section"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = 'Outline'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["Section"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = 'Border'})
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Section"].Instance, TextColor3 = Library.Theme["Text"], Text = Section.Name, Position = UDim2.new(0, 9, 0, -2), Size = UDim2.new(0, 0, 0, 1), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Library.Theme["Background"] }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Text"].Instance, PaddingRight = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4) })
                Items["Content"] = Library:Create("Frame", { Name = "\0", Parent = Items["Section"].Instance, BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 10), Size = UDim2.new(1, -16, 0, 0), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["Content"].Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Section"].Instance, PaddingBottom = UDim.new(0, 8) })
                Section.Items = Items
            end
            function Section:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end
            return setmetatable(Section, Library)
        end

        Library.Toggle = function(Self, Params)
            Params = Params or { }
            local Toggle = { Name = Params.Name or Params.name or "Toggle", Flag = Params.Flag or Params.flag or (Params.Name or Params.name), Default = Params.Default or Params.default or false, Callback = Params.Callback or Params.callback or function() end, Window = Self.Window, Page = Self.Page, Section = Self, Value = false, Items = { } }
            local Parent = Params.Parent or Toggle.Section.Items["Content"]
            local Items = { } do
                Items["Toggle"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Parent.Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 12), BorderSizePixel = 0 })
                Items["Outline"] = Library:Create("Frame", { Name = "\0", Parent = Items["Toggle"].Instance, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(0, 9, 0, 9), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["Indicator"] = Library:Create("Frame", { Name = "\0", Parent = Items["Outline"].Instance, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element 2"] }):AddToTheme({BackgroundColor3 = 'Element 2'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["Indicator"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Toggle"].Instance, TextColor3 = Library.Theme["Text"], Text = Toggle.Name, Position = UDim2.new(0, 18, 0, -1), BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Text'})
                Items["SubElements"] = Library:Create("Frame", { Name = "\0", Parent = Items["Toggle"].Instance, AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["SubElements"].Instance, VerticalAlignment = Enum.VerticalAlignment.Center, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
                Toggle.Items = Items
            end

            Items["Toggle"]:OnHover(function() if not Toggle.Value then Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}) end end, function() if not Toggle.Value then Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Element 2"]}) end end)

            function Toggle:Set(Bool)
                Toggle.Value = Bool
                if Bool then
                    Items["Indicator"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                    Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme.Accent})
                else
                    Items["Indicator"]:ChangeItemTheme({BackgroundColor3 = "Element 2"})
                    Items["Indicator"]:Tween({BackgroundColor3 = Library.Theme["Element 2"]})
                end
                Flags[Toggle.Flag] = Bool
                Library:SafeCall(Toggle.Callback, Bool)
            end

            function Toggle:SetVisibility(Bool) Items["Toggle"].Instance.Visible = Bool end
            function Toggle:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end

            function Toggle:Colorpicker(Data)
                Data = Data or { }
                return (Library:CreateColorpicker({ Parent = Items["SubElements"], Page = Toggle.Page, Section = Toggle.Section, Flag = Data.Flag or Data.flag or Toggle.Name, Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255), Callback = Data.Callback or Data.callback or function() end, Alpha = Data.Alpha or Data.alpha or 0 }))
            end

            function Toggle:Keybind(Data)
                Data = Data or { }
                return (Library:CreateKeybind({ Parent = Items["SubElements"], Name = Data.Name or Data.name or Toggle.Name, Page = Toggle.Page, Section = Toggle.Section, Flag = Data.Flag or Data.flag or Toggle.Name, Default = Data.Default or Data.default, Mode = Data.Mode or Data.mode or "Toggle", Callback = Data.Callback or Data.callback or function() end }))
            end

            Items["Toggle"]:Connect("MouseButton1Down", function() Toggle:Set(not Toggle.Value) end)
            Toggle:Set(Toggle.Default)
            SetFlags[Toggle.Flag] = function(Value) Toggle:Set(Value) end
            return setmetatable(Toggle, Library)
        end

        Library.Button = function(Self, Params)
            Params = Params or { }
            local Button = { Name = Params.Name or Params.name or "Button", Callback = Params.Callback or Params.callback or function() end, Window = Self.Window, Page = Self.Page, Section = Self, Items = { } }
            local Parent = Params.Parent or Button.Section.Items["Content"]
            local Items = { } do
                Items["Button"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Parent.Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 20), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["Inline"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Button"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                Items["RealButton"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Inline"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element"] }):AddToTheme({BackgroundColor3 = 'Element'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["RealButton"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["RealButton"].Instance, TextColor3 = Library.Theme["Text"], Text = Button.Name, AutomaticSize = Enum.AutomaticSize.XY, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, -1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2 }):AddToTheme({TextColor3 = 'Text'})
                Items["Accent"] = Library:Create("Frame", { Name = "\0", Parent = Items["RealButton"].Instance, Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, BackgroundTransparency = 1, BackgroundColor3 = Library.Theme["Accent"] }):AddToTheme({BackgroundColor3 = 'Accent'})
                Button.Items = Items
            end

            Items["RealButton"]:OnHover(function() Items["RealButton"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}) end, function() Items["RealButton"]:Tween({BackgroundColor3 = Library.Theme.Element}) end)

            function Button:Press()
                pcall(function()
                    Library:SafeCall(Button.Callback)
                    Items["Accent"]:Tween({BackgroundTransparency = 0, Size = UDim2.new(1, 0, 1, 0)})
                    task.wait(Library.Animation.Time - 0.1)
                    Items["Accent"]:Tween({BackgroundTransparency = 1, Size = UDim2.new(0, 0, 1, 0)})
                end)
            end

            function Button:SetVisibility(Bool) Items["Button"].Instance.Visible = Bool end
            function Button:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end
            Items["RealButton"]:Connect("MouseButton1Down", function() Button:Press() end)
            return setmetatable(Button, Library)
        end

        Library.Slider = function(Self, Params)
            Params = Params or { }
            local Slider = { Name = Params.Name or Params.name or "Slider", Flag = Params.Flag or Params.flag or (Params.Name or Params.name), Default = Params.Default or Params.default or 0, Min = Params.Min or Params.min or 0, Max = Params.Max or Params.max or 100, Callback = Params.Callback or Params.callback or function() end, Decimals = Params.Decimals or Params.decimals or 1, Suffix = Params.Suffix or Params.suffix or "", Window = Self.Window, Page = Self.Page, Section = Self, Value = 0, Sliding = false, Items = { } }
            local Parent = Params.Parent or Slider.Section.Items["Content"]
            local Items = { } do
                Items["Slider"] = Library:Create("Frame", { Name = "\0", Parent = Parent.Instance, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), BorderSizePixel = 0 })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Slider"].Instance, TextColor3 = Library.Theme["Text"], Text = Slider.Name, BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Text'})
                Items["RealSliderOutline"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Slider"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 9), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["RealSlider"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["RealSliderOutline"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element 2"] }):AddToTheme({BackgroundColor3 = 'Element 2'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["RealSlider"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["AccentHolder"] = Library:Create("Frame", { Name = "\0", Parent = Items["RealSlider"].Instance, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), BorderSizePixel = 0 })
                Items["Accent"] = Library:Create("Frame", { Name = "\0", Parent = Items["AccentHolder"].Instance, Size = UDim2.new(0.5, 0, 1, 0), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Accent"] }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["Accent"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Value"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Slider"].Instance, TextColor3 = Library.Theme["Inactive Text"], Text = "2.5", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 1, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Inactive Text'})
                Slider.Items = Items
            end

            Items["RealSlider"]:OnHover(function() Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}) end, function() Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme.Element}) end)

            function Slider:Set(Value)
                Slider.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Decimals)
                Items["Accent"]:Tween({Size = UDim2.new((Slider.Value - Slider.Min) / math.max(0.0001, (Slider.Max - Slider.Min)), 0, 1, 0)}, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
                Items["Value"].Instance.Text = string.format("%s%s", Slider.Value, Slider.Suffix)
                Flags[Slider.Flag] = Slider.Value
                Library:SafeCall(Slider.Callback, Slider.Value)
            end

            function Slider:SetVisibility(Bool) Items["Slider"].Instance.Visible = Bool end
            function Slider:GetSize(Input)
                local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / math.max(1, Items["RealSlider"].Instance.AbsoluteSize.X)
                return ((Slider.Max - Slider.Min) * SizeX) + Slider.Min
            end
            function Slider:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end

            local InputChanged
            Items["RealSlider"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Items["Value"]:Tween({TextColor3 = Library.Theme.Text})
                    Slider.Sliding = true
                    Slider:Set(Slider:GetSize(Input))
                    if InputChanged then return end
                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Items["Value"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                            Slider.Sliding = false
                            InputChanged:Disconnect(); InputChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Slider.Sliding then Slider:Set(Slider:GetSize(Input)) end
                end
            end)

            Slider:Set(Slider.Default)
            SetFlags[Slider.Flag] = function(Value) Slider:Set(Value) end
            return setmetatable(Slider, Library)
        end

        Library.Dropdown = function(Self, Params)
            Params = Params or { }
            local Dropdown = { Name = Params.Name or Params.name or "Dropdown", OptionItems = Params.Items or Params.items or { }, Flag = Params.Flag or Params.flag or (Params.Name or Params.name), Default = Params.Default or Params.default or "", Callback = Params.Callback or Params.callback or function() end, Multi = Params.Multi or Params.multi or false, Window = Self.Window, Page = Self.Page, Section = Self, Value = { }, Options = { }, IsOpen = false, Items = { } }
            local Parent = Params.Parent or Dropdown.Section.Items["Content"]
            local Items = { } do
                Items["Dropdown"] = Library:Create("Frame", { Name = "\0", Parent = Parent.Instance, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), BorderSizePixel = 0 })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Dropdown"].Instance, TextColor3 = Library.Theme["Text"], Text = Dropdown.Name, BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Text'})
                Items["RealDropdownOutline"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Dropdown"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 20), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["Inline"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["RealDropdownOutline"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                Items["RealDropdown"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Items["Inline"].Instance, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element"] }):AddToTheme({BackgroundColor3 = 'Element'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["RealDropdown"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Icon"] = Library:Create("ImageLabel", { Name = "\0", Parent = Items["RealDropdown"].Instance, ImageColor3 = Library.Theme["Accent"], AnchorPoint = Vector2.new(1, 0.5), Image = "rbxassetid://98057726606591", BackgroundTransparency = 1, Position = UDim2.new(1, -1, 0.5, -1), Size = UDim2.new(0, 16, 0, 16), BorderSizePixel = 0 }):AddToTheme({ImageColor3 = 'Accent'})
                Items["Value"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["RealDropdown"].Instance, TextColor3 = Library.Theme["Text"], Text = "none", Size = UDim2.new(1, -24, 0, 0), Position = UDim2.new(0, 4, 0.5, -1), AnchorPoint = Vector2.new(0, 0.5), BorderSizePixel = 0, BackgroundTransparency = 1, TextTruncate = Enum.TextTruncate.AtEnd, AutomaticSize = Enum.AutomaticSize.Y }):AddToTheme({TextColor3 = 'Text'})
                Items["OptionHolder"] = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, Parent = Library.Holder.Instance, Visible = false, TextColor3 = Color3.fromRGB(0, 0, 0), Text = "", AutoButtonColor = false, Size = UDim2.new(0, 200, 0, 50), Position = UDim2.new(0, 792, 0, 649), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Library.Theme["Background"] }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["OptionHolder"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Border"], BorderOffset = UDim.new(0, 1) }):AddToTheme({Color = 'Border'})
                Library:Create("UIStroke", { Name = "\0", Parent = Items["OptionHolder"].Instance, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Miter, Color = Library.Theme["Outline"] }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", { Name = "\0", Parent = Items["OptionHolder"].Instance, PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8) })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["OptionHolder"].Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
                Dropdown.Items = Items
            end

            Items["RealDropdown"]:OnHover(function() Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}) end, function() Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme.Element}) end)

            function Dropdown:Set(Value)
                if Dropdown.Multi then
                    if type(Value) ~= "table" then return end
                    Dropdown.Value = Value
                    for _, v in Value do
                        local OptionData = Dropdown.Options[v]
                        if OptionData then OptionData.IsSelected = true; OptionData:ToggleState("Active") end
                    end
                    Flags[Dropdown.Flag] = Value
                    Items["Value"].Instance.Text = table.concat(Value, ", ")
                else
                    local OptionData = Dropdown.Options[Value]
                    if not OptionData then return end
                    Dropdown.Value = Value
                    for _, v in Dropdown.Options do
                        local active = (v == OptionData)
                        v.IsSelected = active
                        v:ToggleState(active and "Active" or "Inactive")
                    end
                    Flags[Dropdown.Flag] = Value
                    Items["Value"].Instance.Text = Value
                end
                Library:SafeCall(Dropdown.Callback, Dropdown.Value)
            end

            function Dropdown:Add(Value)
                local OptionButton = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["OptionHolder"].Instance, TextColor3 = Library.Theme["Inactive Text"], Text = Value, AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y }):AddToTheme({TextColor3 = 'Inactive Text'})
                local OptionData = { Button = OptionButton, Name = Value, IsSelected = false }

                OptionButton:OnHover(function() if not OptionData.IsSelected then OptionButton:Tween({TextColor3 = Library.Theme.Text}) end end, function() if not OptionData.IsSelected then OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]}) end end)
                function OptionData:ToggleState(State)
                    if State == "Active" then OptionButton:ChangeItemTheme({TextColor3 = "Accent"}); OptionButton:Tween({TextColor3 = Library.Theme.Accent})
                    else OptionButton:ChangeItemTheme({TextColor3 = "Inactive Text"}); OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]}) end
                end
                function OptionData:Set()
                    Library:Thread(function() Items["Value"]:Tween({TextTransparency = 1}); task.wait(0.1); Items["Value"]:Tween({TextTransparency = 0}) end)
                    OptionData.IsSelected = not OptionData.IsSelected
                    if Dropdown.Multi then
                        local idx = table.find(Dropdown.Value, OptionData.Name)
                        if idx then table.remove(Dropdown.Value, idx) else table.insert(Dropdown.Value, OptionData.Name) end
                        OptionData:ToggleState(idx and "Inactive" or "Active")
                        Flags[Dropdown.Flag] = Dropdown.Value
                        Items["Value"].Instance.Text = #Dropdown.Value > 0 and table.concat(Dropdown.Value, ", ") or "none"
                    else
                        if OptionData.IsSelected then
                            Dropdown.Value = OptionData.Name; Flags[Dropdown.Flag] = OptionData.Name; OptionData:ToggleState("Active")
                            for _, v in Dropdown.Options do if v ~= OptionData then v.IsSelected = false; v:ToggleState("Inactive") end end
                            Items["Value"].Instance.Text = OptionData.Name
                        else
                            Dropdown.Value = nil; Flags[Dropdown.Flag] = nil; OptionData:ToggleState("Inactive"); Items["Value"].Instance.Text = "none"
                        end
                    end
                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end
                OptionData.Button:Connect("MouseButton1Down", function() OptionData:Set() end)
                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function Dropdown:Remove(Option) if Dropdown.Options[Option] then Dropdown.Options[Option].Button.Instance:Destroy(); Dropdown.Options[Option] = nil end end
            function Dropdown:Refresh(List) for _, v in Dropdown.Options do Dropdown:Remove(v.Name) end; for _, v in List do Dropdown:Add(v) end end
            function Dropdown:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end
            function Dropdown:SetVisibility(Bool) Items["Dropdown"].Instance.Visible = Bool end

            local Debounce = false
            local OptionHolder = Items["OptionHolder"].Instance
            local RealDropdown = Items["RealDropdown"].Instance
            local IsSettings = Dropdown.Section and Dropdown.Section.IsSettings

            function Dropdown:SetOpen(Bool)
                if Debounce then return end
                Dropdown.IsOpen = Bool; Debounce = true
                if Dropdown.IsOpen then
                    Items["OptionHolder"].Instance.Visible = true
                    local Scale = Library:GetScreenScale()
                    OptionHolder.Position = Library:PopupPosition(RealDropdown, OptionHolder, 0)
                    OptionHolder.Size = UDim2.new(0, RealDropdown.AbsoluteSize.X / Scale, 0, 0)
                    Items["OptionHolder"]:Tween({Position = Library:PopupPosition(RealDropdown, OptionHolder, 10)})
                    Items["OptionHolder"]:FadeDescendants(true, function() Debounce = false end)
                    for _, Value in Library.OpenFrames do if Value ~= IsSettings and not Params.Parent then Value:SetOpen(false) end end
                    Library.OpenFrames[Dropdown] = Dropdown
                else
                    Items["OptionHolder"]:Tween({Position = Library:PopupPosition(RealDropdown, OptionHolder, -10)})
                    Items["OptionHolder"]:FadeDescendants(false, function() Debounce = false end)
                    Library.OpenFrames[Dropdown] = nil
                end
                local Descendants = OptionHolder:GetDescendants()
                table.insert(Descendants, OptionHolder)
                for _, Value in Descendants do
                    if Value.ClassName:find("UI") then continue end
                    Value.ZIndex = Dropdown.IsOpen and (not Params.Parent and Library.ZIndexOrder.OptionHolder or Library.ZIndexOrder.OptionHolder + 3) or 1
                end
            end

            Items["OptionHolder"]:VisibleCheck()
            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 and Dropdown.IsOpen and not Items["OptionHolder"]:IsMouseOverFrame() then
                    Dropdown:SetOpen(false)
                end
            end)
            Items["RealDropdown"]:Connect("MouseButton1Down", function() Dropdown:SetOpen(not Dropdown.IsOpen) end)
            for _, v in Dropdown.OptionItems do Dropdown:Add(v) end
            Dropdown:Set(Dropdown.Default)
            SetFlags[Dropdown.Flag] = function(Value) Dropdown:Set(Value) end
            return setmetatable(Dropdown, Library)
        end

        Library.List = function(Self, Params)
            Params = Params or { }
            local List = { OptionItems = Params.Items or Params.items or { }, Flag = Params.Flag or Params.flag or (Params.Name or Params.name), Default = Params.Default or Params.default or "", Callback = Params.Callback or Params.callback or function() end, Multi = Params.Multi or Params.multi or false, Window = Self.Window, Page = Self.Page, Section = Self, Value = { }, Options = { }, Items = { } }
            local Parent = Params.Parent or List.Section.Items["Content"]
            local Items = { } do
                Items["List"] = Library:Create("Frame", { Name = "\0", Parent = Parent.Instance, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 200), BorderSizePixel = 0 })
                Items["SearchOutline"] = Library:Create("Frame", { Name = "\0", Parent = Items["List"].Instance, Size = UDim2.new(1, 0, 0, 20), Active = true, Selectable = true, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["SearchInline"] = Library:Create("Frame", { Name = "\0", Parent = Items["SearchOutline"].Instance, Active = true, Position = UDim2.new(0, 1, 0, 1), Selectable = true, Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                Items["SearchBackground"] = Library:Create("Frame", { Name = "\0", Parent = Items["SearchInline"].Instance, ClipsDescendants = true, Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), Selectable = true, Active = true, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element"] }):AddToTheme({BackgroundColor3 = 'Element'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["SearchBackground"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Input"] = Library:Create("TextBox", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["SearchBackground"].Instance, AnchorPoint = Vector2.new(0, 0.5), PlaceholderColor3 = Library.Theme["Inactive Text"], PlaceholderText = "Search..", Size = UDim2.new(1, -8, 0, 0), TextColor3 = Library.Theme["Text"], Text = "", Position = UDim2.new(0, 4, 0.5, -1), BackgroundTransparency = 1, BorderSizePixel = 0, ClearTextOnFocus = false, AutomaticSize = Enum.AutomaticSize.Y }):AddToTheme({TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text'})
                Items["ListOutline"] = Library:Create("Frame", { Name = "\0", Parent = Items["List"].Instance, Position = UDim2.new(0, 0, 0, 25), Size = UDim2.new(1, 0, 1, -25), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["ListInline"] = Library:Create("Frame", { Name = "\0", Parent = Items["ListOutline"].Instance, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                Items["ListBackground"] = Library:Create("Frame", { Name = "\0", Parent = Items["ListInline"].Instance, Position = UDim2.new(0, 1, 0, 1), Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element"] }):AddToTheme({BackgroundColor3 = 'Element'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["ListBackground"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Holder"] = Library:Create("ScrollingFrame", { Name = "\0", Parent = Items["ListBackground"].Instance, Active = true, AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0, CanvasSize = UDim2.new(0, 0, 0, 0), ScrollBarImageColor3 = Library.Theme["Accent"], MidImage = "rbxassetid://81680855285439", ScrollBarThickness = 2, Size = UDim2.new(1, -16, 1, -16), BackgroundTransparency = 1, Position = UDim2.new(0, 8, 0, 8), BottomImage = "rbxassetid://81680855285439", TopImage = "rbxassetid://81680855285439" }):AddToTheme({ScrollBarImageColor3 = 'Accent'})
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["Holder"].Instance, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["Holder"].Instance, PaddingBottom = UDim.new(0, 8) })
                List.Items = Items
            end

            function List:Set(Value)
                if List.Multi then
                    if type(Value) ~= "table" then return end
                    List.Value = Value
                    for _, v in Value do if List.Options[v] then List.Options[v].IsSelected = true; List.Options[v]:ToggleState("Active") end end
                    Flags[List.Flag] = Value
                else
                    local OptionData = List.Options[Value]
                    if not OptionData then return end
                    List.Value = Value
                    for _, v in List.Options do local active = (v == OptionData); v.IsSelected = active; v:ToggleState(active and "Active" or "Inactive") end
                    Flags[List.Flag] = Value
                end
                Library:SafeCall(List.Callback, List.Value)
            end

            function List:Add(Value)
                local OptionButton = Library:Create("TextButton", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Center, Parent = Items["Holder"].Instance, TextColor3 = Library.Theme["Inactive Text"], Text = Value, AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.Y }):AddToTheme({TextColor3 = 'Inactive Text'})
                local OptionData = { Button = OptionButton, Name = Value, IsSelected = false }
                OptionButton:OnHover(function() if not OptionData.IsSelected then OptionButton:Tween({TextColor3 = Library.Theme.Text}) end end, function() if not OptionData.IsSelected then OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]}) end end)
                function OptionData:ToggleState(State)
                    if State == "Active" then OptionButton:ChangeItemTheme({TextColor3 = "Accent"}); OptionButton:Tween({TextColor3 = Library.Theme.Accent})
                    else OptionButton:ChangeItemTheme({TextColor3 = "Inactive Text"}); OptionButton:Tween({TextColor3 = Library.Theme["Inactive Text"]}) end
                end
                function OptionData:Set()
                    OptionData.IsSelected = not OptionData.IsSelected
                    if List.Multi then
                        local idx = table.find(List.Value, OptionData.Name)
                        if idx then table.remove(List.Value, idx) else table.insert(List.Value, OptionData.Name) end
                        OptionData:ToggleState(idx and "Inactive" or "Active"); Flags[List.Flag] = List.Value
                    else
                        if OptionData.IsSelected then
                            List.Value = OptionData.Name; Flags[List.Flag] = OptionData.Name; OptionData:ToggleState("Active")
                            for _, v in List.Options do if v ~= OptionData then v.IsSelected = false; v:ToggleState("Inactive") end end
                        else
                            List.Value = nil; Flags[List.Flag] = nil; OptionData:ToggleState("Inactive")
                        end
                    end
                    Library:SafeCall(List.Callback, List.Value)
                end
                OptionData.Button:Connect("MouseButton1Down", function() OptionData:Set() end)
                List.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function List:Remove(Option) if List.Options[Option] then List.Options[Option].Button.Instance:Destroy(); List.Options[Option] = nil end end
            function List:Refresh(NewList) for _, v in List.Options do List:Remove(v.Name) end; for _, v in NewList do List:Add(v) end end
            function List:SetVisibility(Bool) Items["List"].Instance.Visible = Bool end

            for _, v in List.OptionItems do List:Add(v) end
            Items["Input"]:Connect("Changed", function(Property)
                if Property == "Text" then
                    for _, v in List.Options do
                        v.Button.Instance.Visible = string.find(string.lower(v.Name), string.lower(Items["Input"].Instance.Text)) ~= nil
                    end
                end
            end)

            List:Set(List.Default)
            SetFlags[List.Flag] = function(Value) List:Set(Value) end
            return setmetatable(List, Library)
        end

        Library.Label = function(Self, Params)
            Params = Params or { }
            local Label = { Name = Params.Name or Params.name or "Label", Window = Self.Window, Page = Self.Page, Section = Self, Items = { } }
            local Parent = Params.Parent or Label.Section.Items["Content"]
            local Items = { } do
                Items["Label"] = Library:Create("Frame", { Name = "\0", Parent = Parent.Instance, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 12), BorderSizePixel = 0 })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Label"].Instance, TextColor3 = Library.Theme["Text"], Text = Label.Name, BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Text'})
                Items["SubElements"] = Library:Create("Frame", { Name = "\0", Parent = Items["Label"].Instance, AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.X })
                Library:Create("UIListLayout", { Name = "\0", Parent = Items["SubElements"].Instance, VerticalAlignment = Enum.VerticalAlignment.Center, FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
                Label.Items = Items
            end
            function Label:SetVisibility(Bool) Items["Label"].Instance.Visible = Bool end
            function Label:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end
            function Label:Colorpicker(Data)
                Data = Data or { }
                return (Library:CreateColorpicker({ Parent = Items["SubElements"], Page = Label.Page, Section = Label.Section, Flag = Data.Flag or Data.flag or Label.Name, Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255), Callback = Data.Callback or Data.callback or function() end, Alpha = Data.Alpha or Data.alpha or 0 }))
            end
            function Label:Keybind(Data)
                Data = Data or { }
                return (Library:CreateKeybind({ Parent = Items["SubElements"], Name = Data.Name or Data.name or Label.Name, Page = Label.Page, Section = Label.Section, Flag = Data.Flag or Data.flag or Label.Name, Default = Data.Default or Data.default, Mode = Data.Mode or Data.mode or "Toggle", Callback = Data.Callback or Data.callback or function() end }))
            end
            Label:SetText(Label.Name)
            return setmetatable(Label, Library)
        end

        Library.Textbox = function(Self, Params)
            Params = Params or { }
            local Textbox = { Name = Params.Name or Params.name or "Textbox", Flag = Params.Flag or Params.flag or (Params.Name or Params.name), Default = Params.Default or Params.default or "", Callback = Params.Callback or Params.callback or function() end, Finished = Params.Finished or Params.finished or false, Placeholder = Params.Placeholder or Params.placeholder or "", Numeric = Params.Numeric or Params.numeric or false, Window = Self.Window, Page = Self.Page, Section = Self, Value = "", Items = { } }
            local Parent = Params.Parent or Textbox.Section.Items["Content"]
            local Items = { } do
                Items["Textbox"] = Library:Create("Frame", { Name = "\0", Parent = Parent.Instance, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), BorderSizePixel = 0 })
                Items["Text"] = Library:Create("TextLabel", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Textbox"].Instance, TextColor3 = Library.Theme["Text"], Text = Textbox.Name, BackgroundTransparency = 1, BorderSizePixel = 0, AutomaticSize = Enum.AutomaticSize.XY }):AddToTheme({TextColor3 = 'Text'})
                Items["Outline"] = Library:Create("Frame", { Name = "\0", Parent = Items["Textbox"].Instance, Active = true, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 20), Selectable = true, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Border"] }):AddToTheme({BackgroundColor3 = 'Border'})
                Items["Inline"] = Library:Create("Frame", { Name = "\0", Parent = Items["Outline"].Instance, Active = true, Position = UDim2.new(0, 1, 0, 1), Selectable = true, Size = UDim2.new(1, -2, 1, -2), BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Outline"] }):AddToTheme({BackgroundColor3 = 'Outline'})
                Items["Background"] = Library:Create("Frame", { Name = "\0", Parent = Items["Inline"].Instance, ClipsDescendants = true, Size = UDim2.new(1, -2, 1, -2), Position = UDim2.new(0, 1, 0, 1), Selectable = true, Active = true, BorderSizePixel = 0, BackgroundColor3 = Library.Theme["Element"] }):AddToTheme({BackgroundColor3 = 'Element'})
                Library:Create("UIGradient", { Name = "\0", Parent = Items["Background"].Instance, Rotation = 90, Color = ColorSequence.new{ ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)) } })
                Items["Input"] = Library:Create("TextBox", { Name = "\0", FontFace = Library.Font, TextSize = Library.FontSize, TextXAlignment = Enum.TextXAlignment.Left, Parent = Items["Background"].Instance, AnchorPoint = Vector2.new(0, 0.5), PlaceholderColor3 = Library.Theme["Inactive Text"], PlaceholderText = Textbox.Placeholder, Size = UDim2.new(1, -8, 0, 0), TextColor3 = Library.Theme["Text"], Text = "", Position = UDim2.new(0, 4, 0.5, -1), BorderSizePixel = 0, BackgroundTransparency = 1, CursorPosition = -1, ClearTextOnFocus = false, AutomaticSize = Enum.AutomaticSize.Y }):AddToTheme({TextColor3 = 'Text', PlaceholderColor3 = 'Inactive Text'})
                Textbox.Items = Items
            end

            Items["Background"]:OnHover(function() Items["Background"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}) end, function() Items["Background"]:Tween({BackgroundColor3 = Library.Theme.Element}) end)
            function Textbox:SetVisibility(Bool) Items["Textbox"].Instance.Visible = Bool end
            function Textbox:SetText(Text) Items["Text"].Instance.Text = tostring(Text) end
            function Textbox:Set(Value)
                if Textbox.Numeric and string.len(tostring(Value)) > 0 and not tonumber(Value) then Value = Textbox.Value end
                Textbox.Value = Value; Items["Input"].Instance.Text = Value; Flags[Textbox.Flag] = Value
                Library:SafeCall(Textbox.Callback, Value)
            end

            if Textbox.Finished then
                Items["Input"]:Connect("FocusLost", function(Bool) if Bool then Textbox:Set(Items["Input"].Instance.Text) end end)
            else
                Items["Input"]:Connect("Changed", function(Property) if Property == "Text" then Textbox:Set(Items["Input"].Instance.Text) end end)
            end

            Textbox:Set(Textbox.Default)
            SetFlags[Textbox.Flag] = function(Value) Textbox:Set(Value) end
            return setmetatable(Textbox, Library)
        end

        Library.Init = function(Self)
            local SettingsPage = Self:Page({Name = "settings"}) do
                local ThemingSection = SettingsPage:Section({Name = "Theming", Side = 2}) do
                    for Index, Value in Library.Theme do
                        ThemingSection:Label({Name = Index}):Colorpicker({
                            Name = Index, Flag = Index.."Theming", Default = Value,
                            Callback = function(Value) Library.Theme[Index] = Value; Library:ChangeTheme(Index, Value) end
                        })
                    end

                    local ThemeSelected, ThemeName
                    local ThemesFolder = Library.Directory .. Library.Folders.Themes .. "/"
                    local ThemesDropdown = ThemingSection:Dropdown({ Name = "Themes", Flag = "Themes", Default = "", Items = { }, Callback = function(Value) ThemeSelected = Value end })
                    ThemingSection:Textbox({ Name = "Theme name", Flag = "ThemeName", Default = "", Callback = function(Value) ThemeName = Value end })

                    ThemingSection:Button({ Name = "Save", Callback = function()
                        if ThemeName and ThemeName ~= "" then
                            local Path = ThemesFolder .. ThemeName .. ".json"
                            local Exists = isfile(Path)
                            writefile(Path, Library:GetConfig())
                            if not Exists then Library:GetThemesList(ThemesDropdown) end
                            Library:Notification((Exists and "Saved theme " or "Created theme ") .. ThemeName, 3, Library.Theme.Accent)
                        end
                    end })

                    ThemingSection:Button({ Name = "Load", Callback = function()
                        if ThemeSelected then
                            local Path = ThemesFolder .. ThemeSelected .. ".json"
                            if not isfile(Path) then Library:Notification("Theme does not exist", 3, Color3.fromRGB(255, 0, 0)); return end
                            local Success, Error = Library:LoadConfig(readfile(Path))
                            Library:Notification(Success and ("Loaded theme " .. ThemeSelected .. " succesfully") or ("Failed: " .. tostring(Error)), 3, Success and Library.Theme.Accent or Color3.fromRGB(255, 0, 0))
                        end
                    end })

                    ThemingSection:Button({ Name = "Delete", Callback = function()
                        if ThemeSelected then
                            local Path = ThemesFolder .. ThemeSelected .. ".json"
                            if not isfile(Path) then Library:Notification("Theme does not exist", 3, Color3.fromRGB(255, 0, 0)); return end
                            delfile(Path); Library:GetThemesList(ThemesDropdown)
                            Library:Notification("Deleted theme " .. ThemeSelected, 3, Library.Theme.Accent)
                        end
                    end })

                    Library:GetThemesList(ThemesDropdown)
                end

                local MenuSection = SettingsPage:Section({Name = "Menu", Side = 2}) do
                    MenuSection:Button({Name = "Exit", Callback = function() Library:Exit() end})

                    MenuSection:Label({ Name = "Menu Keybind" }):Keybind({
                        Name = "Menu Keybind", Flag = "MenuKeybind", Default = Library.MenuKeybind, Mode = "Toggle",
                        Callback = function() Library.MenuKeybind = Library.Flags["MenuKeybind"].Key end
                    })

                    MenuSection:Dropdown({
                        Name = "Font",
                        Flag = "UIFont",
                        Items = { "Smallest Pixel", "Default" },
                        Default = Library.FontName,
                        Callback = function(Value)
                            Library:SetFont(Value)
                        end
                    })

                    MenuSection:Slider({
                        Name = "UI Scale",
                        Flag = "UIScale",
                        Min = 0.4,
                        Max = 1.5,
                        Decimals = 0.05,
                        Default = Library.UIScaleValue,
                        Callback = function(Value)
                            Library:SetScale(Value)
                        end
                    })

                    if Self.Watermark then
                        MenuSection:Toggle({ Name = "Watermark", Flag = "Watermark", Default = true, Callback = function(Value) Self.Watermark:SetVisibility(Value) end })
                    end

                    if Self.KeybindList then
                        MenuSection:Toggle({ Name = "Keybind list", Flag = "Keybind list", Default = true, Callback = function(Value) Self.KeybindList:SetVisibility(Value) end })
                    end
                end

                local ConfigName, ConfigSelected
                local ConfigsFolder = Library.Directory .. Library.Folders.Configs .. "/"

                local ConfigsSection = SettingsPage:Section({Name = "Profiles", Side = 1}) do
                    local ConfigsList = ConfigsSection:List({ Flag = "Configs", Items = { }, Multi = false, Callback = function(Value) ConfigSelected = Value end })
                    ConfigsSection:Textbox({ Name = "Config name", Flag = "ConfigName", Placeholder = "Config name", Callback = function(Value) ConfigName = Value end })

                    ConfigsSection:Button({ Name = "Create", Callback = function()
                        if ConfigName and ConfigName ~= "" then
                            local Path = ConfigsFolder .. ConfigName .. ".json"
                            if isfile(Path) then Library:Notification("Config with the name " .. ConfigName .. " already exists", 3, Color3.fromRGB(255, 0, 0)); return end
                            writefile(Path, Library:GetConfig()); Library:GetConfigsList(ConfigsList)
                            Library:Notification("Created config " .. ConfigName, 3, Library.Theme.Accent)
                        end
                    end })

                    ConfigsSection:Button({ Name = "Load", Callback = function()
                        if ConfigSelected then
                            local Path = ConfigsFolder .. ConfigSelected .. ".json"
                            if not isfile(Path) then Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0)); return end
                            local Success, Error = Library:LoadConfig(readfile(Path))
                            Library:Notification(Success and ("Loaded config " .. ConfigSelected .. " succesfully") or ("Failed: " .. tostring(Error)), 3, Success and Library.Theme.Accent or Color3.fromRGB(255, 0, 0))
                        end
                    end })

                    ConfigsSection:Button({ Name = "Delete", Callback = function()
                        if ConfigSelected then
                            local Path = ConfigsFolder .. ConfigSelected .. ".json"
                            if not isfile(Path) then Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0)); return end
                            delfile(Path); Library:GetConfigsList(ConfigsList)
                            Library:Notification("Deleted config " .. ConfigSelected, 3, Library.Theme.Accent)
                        end
                    end })

                    ConfigsSection:Button({ Name = "Overwrite", Callback = function()
                        if ConfigSelected then
                            local Path = ConfigsFolder .. ConfigSelected .. ".json"
                            if not isfile(Path) then Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0)); return end
                            writefile(Path, Library:GetConfig())
                            Library:Notification("Overwrote config " .. ConfigSelected, 3, Library.Theme.Accent)
                        end
                    end })

                    Library:GetConfigsList(ConfigsList)
                end

                local AutoloadSection = SettingsPage:Section({Name = "Autoload", Side = 1}) do
                    AutoloadSection:Button({ Name = "Set selected as autoload", Callback = function()
                        if ConfigSelected then
                            local Path = ConfigsFolder .. ConfigSelected .. ".json"
                            if not isfile(Path) then Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0)); return end
                            writefile(Library.Directory .. "/autoload.json", readfile(Path))
                            Library:Notification("Set config " .. ConfigSelected .. " as autoload", 3, Library.Theme.Accent)
                        end
                    end })
                    AutoloadSection:Button({ Name = "Remove autoload", Callback = function()
                        writefile(Library.Directory .. "/autoload.json", "")
                        Library:Notification("Removed autoload", 3, Library.Theme.Accent)
                    end })
                end

                local AutoloadContent = readfile(Library.Directory .. "/autoload.json")
                if AutoloadContent ~= "" then Library:LoadConfig(AutoloadContent) end
            end
        end
    end
end

getgenv().Library = Library
return Library
