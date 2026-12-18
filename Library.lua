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

cloneref = cloneref or function(...)
    return ...
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local CoreGui = cloneref(game:GetService("CoreGui"))

gethui = gethui or function()
    return CoreGui
end

local LocalPlayer = Players.LocalPlayer
local IsMobile = UserInputService.TouchEnabled or false
local GuiInset = GuiService:GetGuiInset().Y
local Mouse = cloneref(LocalPlayer:GetMouse())

local GRADIENT_90 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(163, 163, 163)),
})

local Library = {
    Flags = {},
    MenuKeybind = tostring(Enum.KeyCode.X),

    Directory = "juanitaaaaaaa",
    Folders = {
        Assets = "/Assets",
        Configs = "/Configs",
        Themes = "/Themes",
    },

    FontSize = 12,

    Animation = { Time = 0.3, Style = "Quint", Direction = "Out" },
    TabAnimation = { Time = 1, Style = "Exponential", Direction = "Out" },
    ColorpickerAnimation = { Time = 0.55, Style = "Exponential", Direction = "Out" },
    NotifAnimation = { Time = 0.85, Style = "Exponential", Direction = "Out" },

    ZIndexOrder = {
        OptionHolder = 4,
        KeybindWindow = 4,
        ColorpickerWindow = 6,
    },

    Threads = {},
    Connections = {},
    SetFlags = {},

    ThemingStuff = {},
    ThemeMap = {},
    OpenFrames = {},

    Holder = nil,
    UnusedHolder = nil,
    NotifHolder = nil,
    MobileToggleHolder = nil,

    Font = nil,
    Notifications = {},
    KeyList = nil,
    Theme = nil,
}
Library.__index = Library

local Flags = Library.Flags
local SetFlags = Library.SetFlags

local Keys = {
    Unknown = "Unknown", Backspace = "Back", Tab = "Tab", Clear = "Clear",
    Return = "Return", Pause = "Pause", Escape = "Escape", Space = "Space",
    QuotedDouble = '"', Hash = "#", Dollar = "$", Percent = "%",
    Ampersand = "&", Quote = "'", LeftParenthesis = "(", RightParenthesis = " )",
    Asterisk = "*", Plus = "+", Comma = ",", Minus = "-", Period = ".",
    Slash = "`", Three = "3", Seven = "7", Eight = "8", Colon = ":",
    Semicolon = ";", LessThan = "<", GreaterThan = ">", Question = "?",
    Equals = "=", At = "@", LeftBracket = "LeftBracket", RightBracket = "RightBracked",
    BackSlash = "BackSlash", Caret = "^", Underscore = "_", Backquote = "`",
    LeftCurly = "{", Pipe = "|", RightCurly = "}", Tilde = "~", Delete = "Delete",
    End = "End", KeypadZero = "Keypad0", KeypadOne = "Keypad1", KeypadTwo = "Keypad2",
    KeypadThree = "Keypad3", KeypadFour = "Keypad4", KeypadFive = "Keypad5",
    KeypadSix = "Keypad6", KeypadSeven = "Keypad7", KeypadEight = "Keypad8",
    KeypadNine = "Keypad9", KeypadPeriod = "KeypadP", KeypadDivide = "KeypadD",
    KeypadMultiply = "KeypadM", KeypadMinus = "KeypadM", KeypadPlus = "KeypadP",
    KeypadEnter = "KeypadE", KeypadEquals = "KeypadE", Insert = "Insert",
    Home = "Home", PageUp = "PageUp", PageDown = "PageDown",
    RightShift = "RightShift", LeftShift = "LeftShift", RightControl = "RightControl",
    LeftControl = "LeftControl", LeftAlt = "LeftAlt", RightAlt = "RightAlt",
}

-- Folders & Autoload
if not isfolder(Library.Directory) then
    makefolder(Library.Directory)
end
for _, Folder in Library.Folders do
    local Path = Library.Directory .. Folder
    if not isfolder(Path) then
        makefolder(Path)
    end
end
if not isfile(Library.Directory .. "/autoload.json") then
    writefile(Library.Directory .. "/autoload.json", "")
end

local Themes = {
    Preset = {
        Border = Color3.fromRGB(3, 3, 3),
        Outline = Color3.fromRGB(51, 51, 51),
        Background = Color3.fromRGB(12, 12, 12),
        Inline = Color3.fromRGB(19, 19, 19),
        Accent = Color3.fromRGB(176, 176, 209),
        Text = Color3.fromRGB(208, 207, 227),
        ["Inactive Text"] = Color3.fromRGB(134, 134, 134),
        Element = Color3.fromRGB(39, 39, 39),
        ["Element 2"] = Color3.fromRGB(56, 56, 56),
        ["Hovered Element"] = Color3.fromRGB(61, 61, 61),
    },
}
Library.Theme = Themes.Preset

-- Helpers (ลดโค้ดซ้ำ)
local function IsPointerInput(Input, IncludeMove)
    local T = Input.UserInputType
    if T == Enum.UserInputType.MouseButton1 or T == Enum.UserInputType.Touch then
        return true
    end
    return IncludeMove and T == Enum.UserInputType.MouseMovement
end

local function ApplyDoubleStroke(ParentInstance, BorderOffset)
    Library:Create("UIStroke", {
        Name = "\0",
        Parent = ParentInstance,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Miter,
        Color = Library.Theme.Outline,
    }):AddToTheme({ Color = "Outline" })

    Library:Create("UIStroke", {
        Name = "\0",
        Parent = ParentInstance,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Miter,
        Color = Library.Theme.Border,
        BorderOffset = BorderOffset or UDim.new(0, 1),
    }):AddToTheme({ Color = "Border" })
end

local function ApplyGradient(ParentInstance, Rotation, ColorSeq)
    Library:Create("UIGradient", {
        Name = "\0",
        Parent = ParentInstance,
        Rotation = Rotation or 90,
        Color = ColorSeq or GRADIENT_90,
    })
end

local function CreateAccentBar(ParentInstance, Size, Position, AnchorPoint)
    local Liner = Library:Create("Frame", {
        Name = "\0",
        Parent = ParentInstance,
        AnchorPoint = AnchorPoint or Vector2.new(1, 0),
        Position = Position or UDim2.new(1, 1, 0, 0),
        Size = Size or UDim2.new(1, 2, 0, 2),
        BorderSizePixel = 0,
        BackgroundColor3 = Library.Theme.Accent,
    }):AddToTheme({ BackgroundColor3 = "Accent" })

    Library:Create("ImageLabel", {
        Name = "\0",
        Parent = Liner.Instance,
        ImageColor3 = Library.Theme.Accent,
        ScaleType = Enum.ScaleType.Slice,
        ImageTransparency = 0.8,
        Size = UDim2.new(1, 25, 1, 25),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = "http://www.roblox.com/asset/?id=18245826428",
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BorderSizePixel = 0,
        SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79)),
    }):AddToTheme({ ImageColor3 = "Accent" })

    return Liner
end

local function ResolveParent(Self, Params)
    return Params.Parent or Self.Section.Items.Content
end

-- Custom Font
do
    local CustomFont = {}
    function CustomFont:New(Name, Weight, Style, Data)
        if not isfile(Data.Id) then
            writefile(Data.Id, game:HttpGet(Data.Url))
        end

        local FontAsset = {
            name = Name,
            faces = {
                {
                    name = Name,
                    weight = Weight,
                    style = Style,
                    assetId = getcustomasset(Data.Id),
                },
            },
        }

        local FontPath = `{Library.Directory}{Library.Folders.Assets}/{Name}.font`
        writefile(FontPath, HttpService:JSONEncode(FontAsset))
        return Font.new(getcustomasset(FontPath))
    end

    Library.Font = CustomFont:New("TahomaXP", 400, "Regular", {
        Id = "TahomaXP",
        Url = "https://github.com/sametexe001/luas/raw/refs/heads/main/fonts/windows-xp-tahoma.ttf",
    })
end

function Library:Exit()
    local Lib = Library or self
    if not Lib then
        return
    end

    for _, Connection in Lib.Connections do
        pcall(function()
            Connection:Disconnect()
        end)
    end
    table.clear(Lib.Connections)

    for _, Thread in Lib.Threads do
        if coroutine.status(Thread) ~= "dead" then
            pcall(coroutine.close, Thread)
        end
    end
    table.clear(Lib.Threads)

    for _, Holder in { Lib.Holder, Lib.UnusedHolder, Lib.NotifHolder, Lib.MobileToggleHolder } do
        if Holder and Holder.Instance then
            Holder.Instance:Destroy()
        end
    end

    for _, Value in Lib.Notifications do
        if Value.Items and Value.Items.Notification then
            Value.Items.Notification.Instance:Destroy()
        end
    end

    Library = nil
    getgenv().Library = nil
end

function Library:Create(Class, Properties)
    local InstanceObj = Instance.new(Class)
    local Data = {
        Class = Class,
        Properties = Properties,
        Instance = InstanceObj,
    }

    for Property, Value in Properties do
        if Property == "FontFace" then
            InstanceObj[Property] = Library.Font
        elseif Property == "TextSize" then
            InstanceObj[Property] = Library.FontSize
        elseif Property == "Name" then
            InstanceObj[Property] = "\0"
        elseif Class == "TextButton" and (Property == "AutoButtonColor" or Property == "Text") then
            InstanceObj[Property] = Property == "AutoButtonColor" and false or ""
        else
            InstanceObj[Property] = Value
        end
    end

    return setmetatable(Data, Library)
end

function Library:Thread(Function)
    local NewThread = coroutine.create(Function)
    coroutine.wrap(function()
        coroutine.resume(NewThread)
    end)()
    table.insert(Library.Threads, NewThread)
    return NewThread
end

function Library:Connect(Signal, Callback)
    local Connection
    if self.Instance then
        if self.Instance[Signal] then
            if IsMobile and Signal == "MouseButton1Down" then
                Connection = self.Instance.InputBegan:Connect(function(Input)
                    if IsPointerInput(Input, false) then
                        Callback(Input)
                    end
                end)
                table.insert(Library.Connections, Connection)
                return Connection
            end
            Connection = self.Instance[Signal]:Connect(Callback)
        else
            Connection = Signal:Connect(Callback)
        end
    else
        Connection = Signal:Connect(Callback)
    end

    table.insert(Library.Connections, Connection)
    return Connection
end

function Library:Tween(Properties, Info, IsRawItem)
    if not Library then
        return
    end
    local Object = self.Instance or IsRawItem
    if not Object then
        return
    end

    Info = Info or TweenInfo.new(
        Library.Animation.Time,
        Enum.EasingStyle[Library.Animation.Style],
        Enum.EasingDirection[Library.Animation.Direction]
    )

    local NewTween = TweenService:Create(Object, Info, Properties)
    NewTween:Play()
    return NewTween
end

function Library:GetTweenProperty(IsRawItem)
    local Object = self.Instance or IsRawItem
    if not Object then
        return {}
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
    return {}
end

function Library:Fade(Property, Visibility, IsRawItem)
    local Object = self.Instance or IsRawItem
    if not Object then
        return
    end

    local OldTransparency = Object[Property]
    Object[Property] = Visibility and 1 or OldTransparency

    local NewTween = Library:Tween({ [Property] = Visibility and OldTransparency or 1 }, nil, Object)
    Library:Connect(NewTween.Completed, function()
        if not Visibility then
            task.wait()
            Object[Property] = OldTransparency
        end
    end)
    return NewTween
end

function Library:FadeDescendants(Visibility, Callback)
    if Visibility then
        self.Instance.Visible = true
    end

    local NewTween
    local Children = self.Instance:GetDescendants()
    table.insert(Children, self.Instance)

    for _, Child in Children do
        local TransparencyProperty = Library:GetTweenProperty(Child)
        if type(TransparencyProperty) == "table" then
            for _, Property in TransparencyProperty do
                NewTween = Library:Fade(Property, Visibility, Child)
            end
        elseif TransparencyProperty then
            NewTween = Library:Fade(TransparencyProperty, Visibility, Child)
        end
    end

    if NewTween then
        Library:Connect(NewTween.Completed, function()
            if Callback then
                Callback()
            end
            self.Instance.Visible = Visibility
        end)
    elseif Callback then
        Callback()
    end
end

function Library:MakeDraggable(DragInfo)
    if not self.Instance then
        return
    end

    local Gui = self.Instance
    local Dragging = false
    local DragStart, StartPosition, InputChanged
    local TweenCfg = DragInfo or TweenInfo.new(0.65, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

    local function UpdatePosition(Input)
        local Scale = Library:GetScreenScale(Gui)
        local DragDelta = (Input.Position - DragStart) / Scale

        local NewX = StartPosition.X.Offset + DragDelta.X
        local NewY = StartPosition.Y.Offset + DragDelta.Y

        local Parent = Gui.Parent
        if Parent and Parent:IsA("GuiObject") then
            local ScreenSize = Parent.AbsoluteSize / Scale
            local GuiSize = Gui.AbsoluteSize / Scale
            NewX = math.clamp(NewX, 0, math.max(0, ScreenSize.X - GuiSize.X))
            NewY = math.clamp(NewY, 0, math.max(0, ScreenSize.Y - GuiSize.Y))
        end

        self:Tween({ Position = UDim2.new(0, NewX, 0, NewY) }, TweenCfg)
    end

    self:Connect("InputBegan", function(Input)
        if IsPointerInput(Input, false) then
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
        if Dragging and IsPointerInput(Input, true) then
            UpdatePosition(Input)
        end
    end)
end

function Library:MakeResizeable(Minimum)
    if not self.Instance then
        return
    end

    local Gui = self.Instance
    local Resizing = false
    local CurrentSide = nil
    local StartMouse, StartPosition, StartSize
    local EdgeThickness = 2

    local function MakeEdge(Position, Size)
        local Button = Library:Create("TextButton", {
            Name = "\0",
            Size = Size,
            Position = Position,
            BackgroundColor3 = Library.Theme.Accent,
            BackgroundTransparency = 1,
            Text = "",
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Parent = Gui,
        }):AddToTheme({ BackgroundColor3 = "Accent" })
        return Button
    end

    local Edges = {
        { Button = MakeEdge(UDim2.new(0, 0, 0, 0), UDim2.new(0, EdgeThickness, 1, 0)), Side = "L" },
        { Button = MakeEdge(UDim2.new(1, -EdgeThickness, 0, 0), UDim2.new(0, EdgeThickness, 1, 0)), Side = "R" },
        { Button = MakeEdge(UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, EdgeThickness)), Side = "T" },
        { Button = MakeEdge(UDim2.new(0, 0, 1, -EdgeThickness), UDim2.new(1, 0, 0, EdgeThickness)), Side = "B" },
    }

    local function BeginResizing(Side)
        Resizing = true
        CurrentSide = Side
        StartMouse = UserInputService:GetMouseLocation()
        StartPosition = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset)
        StartSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset)

        for _, Edge in Edges do
            Edge.Button.Instance.BackgroundTransparency = (Edge.Side == Side) and 0 or 1
        end
    end

    local function EndResizing()
        Resizing = false
        CurrentSide = nil
        for _, Edge in Edges do
            Edge.Button.Instance.BackgroundTransparency = 1
        end
    end

    for _, Edge in Edges do
        Edge.Button:Connect("InputBegan", function(Input)
            if IsPointerInput(Input, false) then
                BeginResizing(Edge.Side)
            end
        end)
    end

    Library:Connect(UserInputService.InputEnded, function(Input)
        if Resizing and IsPointerInput(Input, false) then
            EndResizing()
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
            x += dx
            w -= dx
        elseif CurrentSide == "R" then
            w += dx
        elseif CurrentSide == "T" then
            y += dy
            h -= dy
        elseif CurrentSide == "B" then
            h += dy
        end

        if w < Minimum.X then
            if CurrentSide == "L" then
                x -= (Minimum.X - w)
            end
            w = Minimum.X
        end
        if h < Minimum.Y then
            if CurrentSide == "T" then
                y -= (Minimum.Y - h)
            end
            h = Minimum.Y
        end

        local ResizeInfo = TweenInfo.new(0.65, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
        self:Tween({ Position = UDim2.fromOffset(x, y) }, ResizeInfo)
        self:Tween({ Size = UDim2.fromOffset(w, h) }, ResizeInfo)
    end)
end

function Library:IsMouseOverFrame()
    if not self.Instance then
        return false
    end
    local Object = self.Instance
    local Pos = Object.AbsolutePosition
    local Size = Object.AbsoluteSize
    return Mouse.X >= Pos.X and Mouse.X <= Pos.X + Size.X
        and Mouse.Y >= Pos.Y and Mouse.Y <= Pos.Y + Size.Y
end

function Library:SafeCall(Function, ...)
    local Success, Result = pcall(Function, ...)
    if not Success then
        warn(Result)
        return false
    end
    return Success, Result
end

function Library:Round(Number, Float)
    local Multiplier = 1 / (Float or 1)
    return math.floor(Number * Multiplier) / Multiplier
end

function Library:GetConfig()
    local Config = {}
    local Success, Result = Library:SafeCall(function()
        for Index, Value in Library.Flags do
            if type(Value) == "table" and Value.Key then
                Config[Index] = { Key = tostring(Value.Key), Mode = Value.Mode }
            elseif type(Value) == "table" and Value.Color then
                Config[Index] = { Color = "#" .. Value.HexValue, Alpha = Value.Alpha }
            else
                Config[Index] = Value
            end
        end
    end)

    if not Success then
        warn("Failed to get config:\n" .. tostring(Result))
        return
    end
    return HttpService:JSONEncode(Config)
end

function Library:LoadConfig(Config)
    local Decoded = HttpService:JSONDecode(Config)
    return Library:SafeCall(function()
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
end

local function ScanJsonFiles(FolderPath, Element)
    local ReturnList = {}
    local Files = listfiles(FolderPath)

    for _, File in Files do
        if File:sub(-5) == ".json" then
            local Name = File:match("([^/\\]+)%.json$")
            if Name then
                table.insert(ReturnList, Name)
            end
        end
    end

    Element:Refresh(ReturnList)
end

function Library:GetConfigsList(Element)
    ScanJsonFiles(Library.Directory .. Library.Folders.Configs, Element)
end

function Library:GetThemesList(Element)
    ScanJsonFiles(Library.Directory .. Library.Folders.Themes, Element)
end

function Library:AddToTheme(Properties)
    local Object = self.Instance
    local ThemeData = { Item = Object, Properties = Properties }

    for Property, Value in Properties do
        if type(Value) == "string" then
            Object[Property] = Library.Theme[Value] or Value
        else
            Object[Property] = Value()
        end
    end

    table.insert(Library.ThemingStuff, ThemeData)
    Library.ThemeMap[Object] = ThemeData
    return self
end

function Library:ChangeItemTheme(Properties)
    local Data = Library.ThemeMap[self.Instance]
    if Data then
        Data.Properties = Properties
    end
end

function Library:ChangeTheme(Theme, Color)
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

function Library:OnHover(OnHoverEnter, OnHoverLeave)
    local Object = self.Instance
    if not Object then
        return
    end
    Library:Connect(Object.MouseEnter, OnHoverEnter)
    Library:Connect(Object.MouseLeave, OnHoverLeave)
end

function Library:GetScreenScale(Target)
    local Scale = 1
    local Root = Target or (Library.Holder and Library.Holder.Instance)
    if not Root then
        return Scale
    end

    local Current = Root
    while Current and Current ~= game do
        if Current:IsA("GuiObject") then
            local UiScale = Current:FindFirstChildOfClass("UIScale")
            if UiScale then
                Scale *= UiScale.Scale
            end
        end
        Current = Current.Parent
    end
    return Scale
end

function Library:PopupPosition(Anchor, _, ExtraY)
    local Scale = Library:GetScreenScale(Anchor)
    ExtraY = ExtraY or 0
    local X = Anchor.AbsolutePosition.X / Scale
    local Y = (Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y + GuiInset + ExtraY) / Scale
    return UDim2.fromOffset(X, Y)
end

function Library:VisibleCheck()
    local Object = self.Instance
    if not Object then
        return
    end
    local OriginalParent = Object.Parent
    Library:Connect(Object:GetPropertyChangedSignal("Visible"), function()
        Object.Parent = Object.Visible and OriginalParent or Library.UnusedHolder.Instance
    end)
end

-- ScreenGuis
local function MakeScreenGui(Enabled)
    return Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        Name = "\0",
        Enabled = Enabled == nil and true or Enabled,
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false,
    })
end

Library.Holder = MakeScreenGui(true)
Library.NotifHolder = MakeScreenGui(true)
Library.UnusedHolder = MakeScreenGui(false)
Library.MobileToggleHolder = MakeScreenGui(true)

-- Built-in Themes
Library:Thread(function()
    local Base = Library.Directory .. Library.Folders.Themes .. "/"
    local Presets = {
        Sky = '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#93eeff","Alpha":0},"BackgroundTheming":{"Color":"#141718","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"keybindModeDropdown":"Toggle","keybind2ModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#444949","Alpha":0},"keybind2ShowInKeybindsList":true,"target":"Head","OutlineTheming":{"Color":"#292d2e","Alpha":0},"keybind3ShowInKeybindsList":true,"InlineTheming":{"Color":"#1f2324","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#2e3131","Alpha":0},"Element 2Theming":{"Color":"#454a4b","Alpha":0},"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"ThemeName":"Sky","BorderTheming":{"Color":"#1a1d1d","Alpha":0},"AutoParry":false,"ConfigName":"","keybindShowInKeybindsList":true,"Inactive TextTheming":{"Color":"#868686","Alpha":0},"walkspeed":16,"TextTheming":{"Color":"#ffffff","Alpha":0},"MenuKeybindShowInKeybindsList":true,"textbox":"default"}',
        Magma = '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#e92b1a","Alpha":0},"BackgroundTheming":{"Color":"#221c1c","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"keybindModeDropdown":"Toggle","keybind2ModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#362a2a","Alpha":0},"keybind2ShowInKeybindsList":true,"target":"Head","OutlineTheming":{"Color":"#291d1d","Alpha":0},"keybind3ShowInKeybindsList":true,"InlineTheming":{"Color":"#1f1717","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#292121","Alpha":0},"Element 2Theming":{"Color":"#363131","Alpha":0},"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"ThemeName":"Magma","BorderTheming":{"Color":"#000000","Alpha":0},"AutoParry":true,"ConfigName":"","keybindShowInKeybindsList":true,"Inactive TextTheming":{"Color":"#867979","Alpha":0},"walkspeed":16,"TextTheming":{"Color":"#d0cfe3","Alpha":0},"MenuKeybindShowInKeybindsList":true,"textbox":"default"}',
        Sand = '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#ffe593","Alpha":0},"BackgroundTheming":{"Color":"#2d2e25","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"keybindModeDropdown":"Toggle","keybind2ModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#47473b","Alpha":0},"keybind2ShowInKeybindsList":true,"target":"Head","OutlineTheming":{"Color":"#585344","Alpha":0},"keybind3ShowInKeybindsList":true,"InlineTheming":{"Color":"#3f4137","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#36362c","Alpha":0},"Element 2Theming":{"Color":"#414133","Alpha":0},"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"ThemeName":"Sand","BorderTheming":{"Color":"#141403","Alpha":0},"AutoParry":false,"ConfigName":"","keybindShowInKeybindsList":true,"Inactive TextTheming":{"Color":"#888784","Alpha":0},"walkspeed":16,"TextTheming":{"Color":"#d0cfe3","Alpha":0},"MenuKeybindShowInKeybindsList":true,"textbox":"default"}',
        Navy = '{"MenuKeybindModeDropdown":"Toggle","AccentTheming":{"Color":"#0066ff","Alpha":0},"BackgroundTheming":{"Color":"#1c1e24","Alpha":0},"color":{"Color":"#ffffff","Alpha":0},"Watermark":true,"keybind2ModeDropdown":"Toggle","keybindModeDropdown":"Toggle","Hovered ElementTheming":{"Color":"#282b31","Alpha":0},"keybind2ShowInKeybindsList":true,"ThemeName":"Navy","InlineTheming":{"Color":"#202229","Alpha":0},"textbox":"default","OutlineTheming":{"Color":"#252a36","Alpha":0},"keybind":{"Key":"Enum.KeyCode.E","Mode":"Toggle"},"MenuKeybind":{"Key":"Enum.KeyCode.X","Mode":"Toggle"},"BorderTheming":{"Color":"#030303","Alpha":0},"keybind3":{"Key":"Enum.KeyCode.R","Mode":"Toggle"},"keybind3ModeDropdown":"Toggle","ElementTheming":{"Color":"#1d202b","Alpha":0},"Keybind list":true,"keybind2":{"Key":"Enum.KeyCode.F","Mode":"Toggle"},"AutoParry":true,"keybind3ShowInKeybindsList":true,"Element 2Theming":{"Color":"#3e414b","Alpha":0},"keybindShowInKeybindsList":true,"ConfigName":"","Inactive TextTheming":{"Color":"#65697e","Alpha":0},"walkspeed":34,"TextTheming":{"Color":"#a5a4bb","Alpha":0},"MenuKeybindShowInKeybindsList":true,"target":"Head"}',
    }
    for Name, Json in Presets do
        writefile(Base .. Name .. ".json", Json)
    end
end)

-- Components
do
    local ColorpickerInfo = TweenInfo.new(
        Library.ColorpickerAnimation.Time,
        Enum.EasingStyle[Library.ColorpickerAnimation.Style],
        Enum.EasingDirection[Library.ColorpickerAnimation.Direction]
    )

    function Library:CreateColorpicker(Data)
        local Colorpicker = {
            Hue = 0, Saturation = 0, Value = 0, Alpha = 0,
            Color = Color3.fromRGB(255, 255, 255), HexValue = "#FFFFFF",
            Flag = Data.Flag, IsOpen = false, Items = {},
        }

        local Items = {}
        Items.ColorpickerButton = Library:Create("TextButton", {
            Parent = Data.Parent.Instance,
            Size = UDim2.new(0, 23, 0, 9),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 57, 83),
        })
        ApplyGradient(Items.ColorpickerButton.Instance)

        Items.ColorpickerWindow = Library:Create("TextButton", {
            Parent = Library.Holder.Instance,
            Visible = false,
            Position = UDim2.new(0, 1049, 0, 216),
            Size = UDim2.new(0, 240, 0, 190),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        ApplyDoubleStroke(Items.ColorpickerWindow.Instance)

        Items.CurrentColor = Library:Create("Frame", {
            Parent = Items.ColorpickerWindow.Instance,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 10, 1, -10),
            Size = UDim2.new(1, -20, 0, 10),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 57, 83),
        })
        ApplyGradient(Items.CurrentColor.Instance)
        ApplyDoubleStroke(Items.CurrentColor.Instance)

        Items.Alpha = Library:Create("TextButton", {
            Parent = Items.ColorpickerWindow.Instance,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -10, 0, 10),
            Size = UDim2.new(0, 15, 1, -40),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 57, 83),
        })
        Items.Fill = Library:Create("Frame", {
            Parent = Items.Alpha.Instance,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
        })
        Library:Create("UIGradient", {
            Parent = Items.Fill.Instance,
            Rotation = -90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 1),
            }),
        })
        Items.AlphaDragger = Library:Create("Frame", {
            Parent = Items.Alpha.Instance,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.new(1, 0, 0, 1),
            BorderSizePixel = 0,
        })
        Library:Create("UIStroke", {
            Parent = Items.AlphaDragger.Instance,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Color = Library.Theme.Border,
        }):AddToTheme({ Color = "Border" })
        ApplyDoubleStroke(Items.Alpha.Instance)

        Items.Hue = Library:Create("TextButton", {
            Parent = Items.ColorpickerWindow.Instance,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -35, 0, 10),
            Size = UDim2.new(0, 15, 1, -40),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        })
        ApplyGradient(Items.Hue.Instance, 90, ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
            ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
            ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
            ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
            ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
        }))
        Items.HueDragger = Library:Create("Frame", {
            Parent = Items.Hue.Instance,
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
        })
        Library:Create("UIStroke", {
            Parent = Items.HueDragger.Instance,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Color = Library.Theme.Border,
        }):AddToTheme({ Color = "Border" })
        ApplyDoubleStroke(Items.Hue.Instance)

        Items.Palette = Library:Create("TextButton", {
            Parent = Items.ColorpickerWindow.Instance,
            Position = UDim2.new(0, 10, 0, 10),
            Size = UDim2.new(1, -70, 1, -40),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(255, 57, 83),
        })
        ApplyDoubleStroke(Items.Palette.Instance)

        Items.Saturation = Library:Create("Frame", {
            Parent = Items.Palette.Instance,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            Size = UDim2.new(1, 1, 1, 0),
            BorderSizePixel = 0,
        })
        Library:Create("UIGradient", {
            Parent = Items.Saturation.Instance,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(1, 0),
            }),
        })

        Items.Value = Library:Create("Frame", {
            Parent = Items.Palette.Instance,
            Size = UDim2.new(1, 1, 1, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        })
        Library:Create("UIGradient", {
            Parent = Items.Value.Instance,
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(1, 0),
            }),
        })

        Items.PaletteDragger = Library:Create("Frame", {
            Parent = Items.Palette.Instance,
            Size = UDim2.new(0, 1, 0, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
        })
        Library:Create("UIStroke", {
            Parent = Items.PaletteDragger.Instance,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Color = Library.Theme.Border,
        }):AddToTheme({ Color = "Border" })

        Colorpicker.Items = Items

        function Colorpicker:SetVisibility(Bool)
            Items.ColorpickerButton.Instance.Visible = Bool
        end

        function Colorpicker:Update(IsFromAlpha)
            Colorpicker.Color = Color3.fromHSV(Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value)
            Colorpicker.HexValue = Colorpicker.Color:ToHex()

            Items.ColorpickerButton:Tween({ BackgroundColor3 = Colorpicker.Color })
            Items.Palette:Tween({ BackgroundColor3 = Color3.fromHSV(Colorpicker.Hue, 1, 1) })
            Items.CurrentColor:Tween({ BackgroundColor3 = Colorpicker.Color })

            if not IsFromAlpha then
                Items.Alpha:Tween({ BackgroundColor3 = Colorpicker.Color })
            end

            Flags[Colorpicker.Flag] = {
                Alpha = Colorpicker.Alpha,
                Color = Colorpicker.Color,
                HexValue = Colorpicker.HexValue,
                Flag = Colorpicker.Flag,
                Transparency = 1 - Colorpicker.Alpha,
            }

            if Data.Callback then
                Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
            end
        end

        local Debounce = false
        local IsSettings = Data.Section and Data.Section.IsSettings

        function Colorpicker:SetOpen(Bool)
            if Debounce then
                return
            end
            Colorpicker.IsOpen = Bool
            Debounce = true

            local Win = Items.ColorpickerWindow.Instance
            local Btn = Items.ColorpickerButton.Instance

            if Bool then
                Win.Position = Library:PopupPosition(Btn, Win, 0)
                Win.Visible = true
                Items.ColorpickerWindow:Tween({ Position = Library:PopupPosition(Btn, Win, 10) })
                Items.ColorpickerWindow:FadeDescendants(true, function()
                    Debounce = false
                end)
                for _, Frame in Library.OpenFrames do
                    if Frame ~= IsSettings then
                        Frame:SetOpen(false)
                    end
                end
                Library.OpenFrames[Colorpicker] = Colorpicker
            else
                Items.ColorpickerWindow:Tween({ Position = Library:PopupPosition(Btn, Win, -10) })
                Items.ColorpickerWindow:FadeDescendants(false, function()
                    Debounce = false
                end)
                Library.OpenFrames[Colorpicker] = nil
            end

            local Z = Bool and (Library.ZIndexOrder.ColorpickerWindow + (IsSettings and 4 or 0)) or 1
            for _, Desc in Win:GetDescendants() do
                if not Desc.ClassName:find("UI") then
                    Desc.ZIndex = Z
                end
            end
            Win.ZIndex = Z
        end

        Items.ColorpickerWindow:VisibleCheck()

        local SlidingPalette, SlidingHue, SlidingAlpha = false, false, false
        local PaletteChanged, HueChanged, AlphaChanged

        function Colorpicker:SlidePalette(Input)
            if not Input or not SlidingPalette then
                return
            end
            local P = Items.Palette.Instance
            local X = math.clamp((Input.Position.X - P.AbsolutePosition.X) / P.AbsoluteSize.X, 0, 1)
            local Y = math.clamp((Input.Position.Y - P.AbsolutePosition.Y) / P.AbsoluteSize.Y, 0, 1)
            Colorpicker.Saturation = 1 - X
            Colorpicker.Value = 1 - Y
            Items.PaletteDragger:Tween({ Position = UDim2.new(X, 0, Y, 0) }, ColorpickerInfo)
            Colorpicker:Update()
        end

        function Colorpicker:SlideHue(Input)
            if not Input or not SlidingHue then
                return
            end
            local H = Items.Hue.Instance
            local Y = math.clamp((Input.Position.Y - H.AbsolutePosition.Y) / H.AbsoluteSize.Y, 0, 1)
            Colorpicker.Hue = Y
            Items.HueDragger:Tween({ Position = UDim2.new(0, 0, math.min(Y, 0.99), 0) }, ColorpickerInfo)
            Colorpicker:Update()
        end

        function Colorpicker:SlideAlpha(Input)
            if not Input or not SlidingAlpha then
                return
            end
            local A = Items.Alpha.Instance
            local Y = math.clamp((Input.Position.Y - A.AbsolutePosition.Y) / A.AbsoluteSize.Y, 0, 1)
            Colorpicker.Alpha = Y
            Items.AlphaDragger:Tween({ Position = UDim2.new(0, 0, math.min(Y, 0.99), 0) }, ColorpickerInfo)
            Colorpicker:Update(true)
        end

        function Colorpicker:Set(Color, Alpha)
            if type(Color) == "table" then
                Color = Color3.fromRGB(Color[1], Color[2], Color[3])
            elseif type(Color) == "string" then
                Color = Color3.fromHex(Color)
            end

            Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
            Colorpicker.Alpha = Alpha or 0

            Items.PaletteDragger:Tween({
                Position = UDim2.new(math.clamp(1 - Colorpicker.Saturation, 0, 0.99), 0, math.clamp(1 - Colorpicker.Value, 0, 0.99), 0),
            }, ColorpickerInfo)
            Items.HueDragger:Tween({ Position = UDim2.new(0, 0, math.clamp(Colorpicker.Hue, 0, 0.99), 0) }, ColorpickerInfo)
            Items.AlphaDragger:Tween({ Position = UDim2.new(0, 0, math.clamp(Colorpicker.Alpha, 0, 0.99), 0) }, ColorpickerInfo)
            Colorpicker:Update()
        end

        Items.ColorpickerButton:Connect("MouseButton1Down", function()
            Colorpicker:SetOpen(not Colorpicker.IsOpen)
        end)

        local function BindSlider(Widget, OnStart, OnEnd, StateRef)
            Widget:Connect("InputBegan", function(Input)
                if IsPointerInput(Input, false) then
                    OnStart(Input)
                    if StateRef.Changed then
                        return
                    end
                    StateRef.Changed = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            OnEnd()
                            StateRef.Changed:Disconnect()
                            StateRef.Changed = nil
                        end
                    end)
                end
            end)
        end

        local PalState, HueState, AlphaState = {}, {}, {}
        BindSlider(Items.Palette, function(I)
            SlidingPalette = true
            Colorpicker:SlidePalette(I)
        end, function()
            SlidingPalette = false
        end, PalState)

        BindSlider(Items.Hue, function(I)
            SlidingHue = true
            Colorpicker:SlideHue(I)
        end, function()
            SlidingHue = false
        end, HueState)

        BindSlider(Items.Alpha, function(I)
            SlidingAlpha = true
            Colorpicker:SlideAlpha(I)
        end, function()
            SlidingAlpha = false
        end, AlphaState)

        Library:Connect(UserInputService.InputChanged, function(Input)
            if IsPointerInput(Input, true) then
                if SlidingPalette then Colorpicker:SlidePalette(Input) end
                if SlidingHue then Colorpicker:SlideHue(Input) end
                if SlidingAlpha then Colorpicker:SlideAlpha(Input) end
            end
        end)

        Library:Connect(UserInputService.InputBegan, function(Input)
            if Colorpicker.IsOpen and IsPointerInput(Input, false) and not Items.ColorpickerWindow:IsMouseOverFrame() then
                Colorpicker:SetOpen(false)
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

    function Library:CreateKeybind(Data)
        local Keybind = {
            Flag = Data.Flag, IsOpen = false, Key = "", Mode = "", Value = "",
            Toggled = false, Picking = false, Items = {},
        }

        local Items = {}
        Items.KeyButtonOutline = Library:Create("TextButton", {
            Parent = Data.Parent.Instance,
            Size = UDim2.new(0, 0, 0, 13),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Library:Create("UIPadding", {
            Parent = Items.KeyButtonOutline.Instance,
            PaddingTop = UDim.new(0, 1), PaddingBottom = UDim.new(0, 1),
            PaddingRight = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1),
        })

        Items.KeyButton = Library:Create("TextButton", {
            Parent = Items.KeyButtonOutline.Instance,
            TextColor3 = Library.Theme.Text,
            Text = "none",
            Size = UDim2.new(1, 0, 1, 0),
            BorderSizePixel = 0,
            TextXAlignment = Enum.TextXAlignment.Left,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme["Element 2"],
        }):AddToTheme({ BackgroundColor3 = "Element 2", TextColor3 = "Text" })
        ApplyGradient(Items.KeyButton.Instance)
        Library:Create("UIPadding", {
            Parent = Items.KeyButton.Instance,
            PaddingBottom = UDim.new(0, 2), PaddingRight = UDim.new(0, 5), PaddingLeft = UDim.new(0, 6),
        })

        Items.KeybindWindow = Library:Create("TextButton", {
            Parent = Library.Holder.Instance,
            Visible = false,
            Size = UDim2.new(0, 200, 0, 50),
            Position = UDim2.new(0.575, 0, 0.82, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        ApplyDoubleStroke(Items.KeybindWindow.Instance)
        Library:Create("UIPadding", {
            Parent = Items.KeybindWindow.Instance,
            PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
        })
        Library:Create("UIListLayout", {
            Parent = Items.KeybindWindow.Instance,
            Padding = UDim.new(0, 8),
        })

        Keybind.Items = Items

        Items.KeyButton:OnHover(function()
            Items.KeyButton:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
        end, function()
            Items.KeyButton:Tween({ BackgroundColor3 = Library.Theme.Element })
        end)

        local Debounce = false
        local IsSettings = Data.Section and Data.Section.IsSettings

        function Keybind:SetOpen(Bool)
            if Debounce then
                return
            end
            Keybind.IsOpen = Bool
            Debounce = true

            local Win = Items.KeybindWindow.Instance
            local Btn = Items.KeyButton.Instance

            if Bool then
                Win.Visible = true
                Win.Position = Library:PopupPosition(Btn, Win, 0)
                Items.KeybindWindow:Tween({ Position = Library:PopupPosition(Btn, Win, 10) })
                Items.KeybindWindow:FadeDescendants(true, function()
                    Debounce = false
                end)
                for _, Frame in Library.OpenFrames do
                    if Frame ~= IsSettings then
                        Frame:SetOpen(false)
                    end
                end
                Library.OpenFrames[Keybind] = Keybind
            else
                Items.KeybindWindow:Tween({ Position = Library:PopupPosition(Btn, Win, -10) })
                Items.KeybindWindow:FadeDescendants(false, function()
                    Debounce = false
                end)
                Library.OpenFrames[Keybind] = nil
            end

            local Z = Bool and (Library.ZIndexOrder.KeybindWindow + (IsSettings and 0 or 1)) or 1
            for _, Desc in Win:GetDescendants() do
                if not Desc.ClassName:find("UI") then
                    Desc.ZIndex = Z
                end
            end
            Win.ZIndex = Z
        end

        Items.KeybindWindow:VisibleCheck()

        local KeybindObject = (Library.KeyList and Data.Name ~= "Menu Keybind") and Library.KeyList:Add("", "", "") or nil

        local function UpdateKeyList()
            if KeybindObject then
                KeybindObject:Set(Data.Name, Keybind.Mode, Keybind.Value)
                KeybindObject:SetStatus(Keybind.Toggled)
            end
        end

        function Keybind:SetMode()
            Flags[Keybind.Flag] = { Mode = Keybind.Mode, Key = Keybind.Key, Toggled = Keybind.Toggled }
            if Data.Callback then
                Library:SafeCall(Data.Callback, Keybind.Toggled)
            end
        end

        local ModeDropdown = Library:Dropdown({
            Name = "Mode",
            Flag = Keybind.Flag .. "ModeDropdown",
            Parent = Items.KeybindWindow,
            Items = { "Toggle", "Hold", "Always" },
            Default = "Toggle",
            Callback = function(Value)
                Keybind.Mode = Value
                Keybind:SetMode()
                if Value == "Always" then
                    Keybind:Press(true)
                end
                UpdateKeyList()
            end,
        })

        Library:Toggle({
            Name = "Show in keybinds list",
            Flag = Keybind.Flag .. "ShowInKeybindsList",
            Parent = Items.KeybindWindow,
            Default = true,
            Callback = function(Value)
                if KeybindObject then
                    KeybindObject:SetVis(Value)
                    UpdateKeyList()
                end
            end,
        })

        function Keybind:Press(Bool)
            if Keybind.Mode == "Toggle" then
                Keybind.Toggled = not Keybind.Toggled
            elseif Keybind.Mode == "Hold" then
                Keybind.Toggled = Bool
            elseif Keybind.Mode == "Always" then
                Keybind.Toggled = true
            end
            Flags[Keybind.Flag] = { Mode = Keybind.Mode, Key = Keybind.Key, Toggled = Keybind.Toggled }
            if Data.Callback then
                Library:SafeCall(Data.Callback, Keybind.Toggled)
            end
            UpdateKeyList()
        end

        function Keybind:Set(Key)
            if type(Key) == "table" then
                local RealKey = Key.Key == "Backspace" and "none" or Key.Key
                Keybind.Key = tostring(Key.Key)
                Keybind.Mode = Key.Mode or "Toggle"
                Keybind:SetMode()

                local KeyString = Keys[Keybind.Key] or tostring(RealKey):gsub("Enum%.", "")
                local TextToDisplay = KeyString:gsub("KeyCode%.", ""):gsub("UserInputType%.", "")
                Keybind.Value = TextToDisplay
                Items.KeyButton.Instance.Text = TextToDisplay:lower()
            elseif table.find({ "Toggle", "Hold", "Always" }, Key) then
                Keybind.Mode = Key
                Keybind:SetMode()
            else
                Keybind.Key = tostring(Key)
                local RawName = (typeof(Key) == "EnumItem" and Key.Name == "Backspace") and "none" or tostring(Key)
                local KeyString = Keys[Keybind.Key] or RawName:gsub("Enum%.", "")
                local TextToDisplay = KeyString:gsub("KeyCode%.", ""):gsub("UserInputType%.", "")
                Keybind.Value = TextToDisplay
                Items.KeyButton.Instance.Text = TextToDisplay:lower()
                Flags[Keybind.Flag] = { Mode = Keybind.Mode, Key = Keybind.Key, Toggled = Keybind.Toggled }
                if Data.Callback then
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end
            end
            UpdateKeyList()
            Keybind.Picking = false
        end

        Items.KeyButton:Connect("MouseButton1Click", function()
            Keybind.Picking = true
            Items.KeyButton.Instance.Text = ". . ."
            local Conn
            Conn = UserInputService.InputBegan:Connect(function(Input)
                local Chosen = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode or Input.UserInputType
                Keybind:Set(Chosen)
                Conn:Disconnect()
            end)
        end)

        local function MatchesKey(Input)
            return tostring(Input.KeyCode) == Keybind.Key or tostring(Input.UserInputType) == Keybind.Key
        end

        Library:Connect(UserInputService.InputBegan, function(Input, GPE)
            if Keybind.Value ~= "none" and not GPE and MatchesKey(Input) then
                Keybind:Press(Keybind.Mode ~= "Toggle")
            end
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and Keybind.IsOpen then
                if not Items.KeybindWindow:IsMouseOverFrame() and not ModeDropdown.Items.OptionHolder:IsMouseOverFrame() then
                    Keybind:SetOpen(false)
                end
            end
        end)

        Library:Connect(UserInputService.InputEnded, function(Input, GPE)
            if GPE or Keybind.Value == "None" then
                return
            end
            if MatchesKey(Input) then
                if Keybind.Mode == "Hold" then
                    Keybind:Press(false)
                elseif Keybind.Mode == "Always" then
                    Keybind:Press(true)
                end
            end
        end)

        Items.KeyButton:Connect("MouseButton2Down", function()
            Keybind:SetOpen(not Keybind.IsOpen)
        end)

        if Data.Default then
            Keybind:Set({ Mode = Data.Mode or "Toggle", Key = Data.Default })
        end

        SetFlags[Keybind.Flag] = function(Value)
            Keybind:Set(Value)
        end

        return Keybind, Items
    end

    function Library:Watermark(Params)
        Params = Params or {}
        local Watermark = { Name = Params.Name or Params.name or "Watermark", Items = {} }

        local Items = {}
        Items.Watermark = Library:Create("Frame", {
            Parent = Library.Holder.Instance,
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.new(0, 10, 0, GuiInset + 10),
            Size = UDim2.new(0, 0, 0, 53),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        Items.Watermark:MakeDraggable()
        ApplyDoubleStroke(Items.Watermark.Instance)

        Library:Create("UIPadding", {
            Parent = Items.Watermark.Instance,
            PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10),
        })

        Items.Liner = CreateAccentBar(Items.Watermark.Instance)

        Items.Inline = Library:Create("Frame", {
            Parent = Items.Watermark.Instance,
            Size = UDim2.new(0, 0, 0, 25),
            Position = UDim2.new(0, 0, 0, 6),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Inline,
        }):AddToTheme({ BackgroundColor3 = "Inline" })
        ApplyDoubleStroke(Items.Inline.Instance)

        Items.Holder = Library:Create("Frame", {
            Parent = Items.Inline.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 1, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
        })
        Library:Create("UIListLayout", {
            Parent = Items.Holder.Instance,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
        Library:Create("UIPadding", {
            Parent = Items.Holder.Instance,
            PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
        })

        Items.Title = Library:Create("TextLabel", {
            Parent = Items.Holder.Instance,
            TextColor3 = Library.Theme.Accent,
            Text = Watermark.Name,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Accent" })
        Library:Create("UIPadding", {
            Parent = Items.Title.Instance,
            PaddingBottom = UDim.new(0, 2),
        })

        Watermark.Items = Items

        function Watermark:SetVisibility(Bool)
            Items.Watermark.Instance.Visible = Bool
        end

        function Watermark:SetText(Text)
            Items.Title.Instance.Text = tostring(Text)
        end

        function Watermark:Add(Text)
            Library:Create("Frame", {
                Parent = Items.Holder.Instance,
                Size = UDim2.new(0, 1, 1, -10),
                BorderSizePixel = 0,
                BackgroundColor3 = Library.Theme.Outline,
            }):AddToTheme({ BackgroundColor3 = "Outline" })

            local NewItem = Library:Create("TextLabel", {
                Parent = Items.Holder.Instance,
                TextColor3 = Library.Theme.Text,
                Text = Text,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.XY,
            }):AddToTheme({ TextColor3 = "Text" })

            function NewItem:SetText(NewText)
                NewItem.Instance.Text = tostring(NewText)
            end
            function NewItem:SetVisibility(Bool)
                NewItem.Instance.Visible = Bool
            end
            return NewItem
        end

        self.Watermark = Watermark
        return setmetatable(Watermark, Library)
    end

    -- Mobile Toggle UI (ใช้สไตล์เดียวกับ Watermark: Border/Outline, Liner+Glow, Inline, Drag + Toggle Window)
    function Library:MobileToggle(TargetWindow, Params)
        Params = Params or {}
        local TitleText = Params.Name or Params.name or "UI"
        local OnText = Params.OpenText or "OPEN"
        local OffText = Params.CloseText or "CLOSE"

        if self.MobileToggleButton then
            self.MobileToggleButton.Items.Root.Instance:Destroy()
            self.MobileToggleButton = nil
        end

        local MobileToggle = { IsOpen = TargetWindow and TargetWindow.IsOpen or true, Items = {} }
        local Items = {}

        Items.Root = Library:Create("Frame", {
            Parent = Library.MobileToggleHolder.Instance,
            AnchorPoint = Vector2.new(0, 0),
            Position = Params.Position or UDim2.new(0, 10, 0, GuiInset + 74),
            Size = UDim2.new(0, 0, 0, 53),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        ApplyDoubleStroke(Items.Root.Instance)

        Library:Create("UIPadding", {
            Parent = Items.Root.Instance,
            PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10),
        })

        Items.Liner = CreateAccentBar(Items.Root.Instance)

        Items.Inline = Library:Create("Frame", {
            Parent = Items.Root.Instance,
            Size = UDim2.new(0, 0, 0, 25),
            Position = UDim2.new(0, 0, 0, 6),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Inline,
        }):AddToTheme({ BackgroundColor3 = "Inline" })
        ApplyDoubleStroke(Items.Inline.Instance)

        Items.Button = Library:Create("TextButton", {
            Parent = Items.Inline.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 1, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
        })
        Library:Create("UIListLayout", {
            Parent = Items.Button.Instance,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
        Library:Create("UIPadding", {
            Parent = Items.Button.Instance,
            PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
        })

        Items.Title = Library:Create("TextLabel", {
            Parent = Items.Button.Instance,
            TextColor3 = Library.Theme.Accent,
            Text = TitleText,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Accent" })

        Library:Create("Frame", {
            Parent = Items.Button.Instance,
            Size = UDim2.new(0, 1, 1, -10),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Outline,
        }):AddToTheme({ BackgroundColor3 = "Outline" })

        Items.Status = Library:Create("TextLabel", {
            Parent = Items.Button.Instance,
            TextColor3 = Library.Theme.Text,
            Text = MobileToggle.IsOpen and OffText or OnText,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        MobileToggle.Items = Items

        -- ลากได้โดยไม่ตีกับการกด Toggle (ถ้าขยับเกิน 8px ถือว่าลาก)
        local Root = Items.Root.Instance
        local Dragging, Moved = false, false
        local DragStart, StartPos

        Items.Button:Connect("InputBegan", function(Input)
            if IsPointerInput(Input, false) then
                Dragging = true
                Moved = false
                DragStart = Input.Position
                StartPos = Root.Position
            end
        end)

        Library:Connect(UserInputService.InputChanged, function(Input)
            if Dragging and IsPointerInput(Input, true) then
                local Delta = Input.Position - DragStart
                if Delta.Magnitude > 8 then
                    Moved = true
                end
                local Scale = Library:GetScreenScale(Root)
                local ScaledDelta = Delta / Scale
                local ParentSize = (Root.Parent and Root.Parent:IsA("GuiObject") and Root.Parent.AbsoluteSize or Vector2.new(1920, 1080)) / Scale
                local Size = Root.AbsoluteSize / Scale
                local X = math.clamp(StartPos.X.Offset + ScaledDelta.X, 0, math.max(0, ParentSize.X - Size.X))
                local Y = math.clamp(StartPos.Y.Offset + ScaledDelta.Y, 0, math.max(0, ParentSize.Y - Size.Y))
                Root.Position = UDim2.new(0, X, 0, Y)
            end
        end)

        function MobileToggle:SyncState(Bool)
            MobileToggle.IsOpen = Bool
            Items.Status.Instance.Text = Bool and OffText or OnText
            Items.Status:Tween({ TextColor3 = Bool and Library.Theme.Text or Library.Theme.Accent })
        end

        function MobileToggle:SetVisibility(Bool)
            Root.Visible = Bool
        end

        Items.Button:Connect("InputEnded", function(Input)
            if Dragging and IsPointerInput(Input, false) then
                local WasMoved = Moved
                Dragging = false
                Moved = false
                if not WasMoved and TargetWindow then
                    local NextState = not TargetWindow.IsOpen
                    TargetWindow:SetOpen(NextState)
                    MobileToggle:SyncState(NextState)
                end
            end
        end)

        self.MobileToggleButton = MobileToggle
        return setmetatable(MobileToggle, Library)
    end

    local KeybindTweenInfo = TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)

    function Library:KeybindList()
        local KeybindList = { Items = {}, Keys = {} }
        local Items = {}

        Items.KeybindList = Library:Create("Frame", {
            Parent = Library.Holder.Instance,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 10, 0.5, 0),
            Size = UDim2.new(0, 34, 0, 53),
            ClipsDescendants = true,
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        Items.KeybindList:MakeDraggable()
        ApplyDoubleStroke(Items.KeybindList.Instance)

        Library:Create("UIPadding", {
            Parent = Items.KeybindList.Instance,
            PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12),
            PaddingRight = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10),
        })

        Items.Liner = CreateAccentBar(Items.KeybindList.Instance)

        Items.Inline = Library:Create("Frame", {
            Parent = Items.KeybindList.Instance,
            Size = UDim2.new(0, 8, 0, 25),
            Position = UDim2.new(0, 0, 0, 6),
            ClipsDescendants = true,
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Inline,
        }):AddToTheme({ BackgroundColor3 = "Inline" })
        ApplyDoubleStroke(Items.Inline.Instance)

        Items.Content = Library:Create("Frame", {
            Parent = Items.Inline.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 0, 0, 25),
            BorderSizePixel = 0,
        })

        Library.KeyList = KeybindList
        self.KeybindList = KeybindList

        function KeybindList:SetVisibility(Bool)
            Items.KeybindList.Instance.Visible = Bool
        end

        function KeybindList:UpdateSize()
            local Width, Y, Count = 0, 6, 0
            for _, Entry in KeybindList.Keys do
                if Entry.Showing then
                    local RowHeight = 14
                    Entry.Object.Instance.Visible = true
                    Width = math.max(Width, Entry.Object.Instance.TextBounds.X)
                    Entry.Object:Tween({
                        Position = UDim2.new(0, 8, 0, Y),
                        Size = UDim2.new(0, Entry.Object.Instance.TextBounds.X, 0, RowHeight),
                        TextTransparency = 0,
                    }, KeybindTweenInfo)
                    Y += RowHeight + 4
                    Count += 1
                end
            end

            local TargetHeight = Count > 0 and math.max(25, Y + 5) or 25
            Items.Content.Instance.Size = UDim2.new(0, Width, 0, TargetHeight)
            Items.Inline:Tween({ Size = UDim2.new(0, Width + 14, 0, TargetHeight) }, KeybindTweenInfo)
            Items.KeybindList:Tween({ Size = UDim2.new(0, Width + 34, 0, TargetHeight + 28) }, KeybindTweenInfo)
            Items.KeybindList.Instance.Visible = Count > 0
        end

        function KeybindList:Add(Name, Mode, Key)
            local NewKeyText = Library:Create("TextLabel", {
                Parent = Items.Content.Instance,
                TextColor3 = Library.Theme.Text,
                Text = `{Name} - {Mode} [{Key}]`,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(0, 0, 0, 14),
                Position = UDim2.new(0, -8, 0, 6),
                TextTransparency = 1,
                Visible = false,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextXAlignment = Enum.TextXAlignment.Left,
            }):AddToTheme({ TextColor3 = "Text" })

            local CanShow = true
            local NewKey = { Object = NewKeyText, Showing = false }
            table.insert(KeybindList.Keys, NewKey)

            function NewKey:SetVis(Bool)
                CanShow = Bool
                if not Bool then
                    NewKey:SetStatus(false)
                end
            end

            function NewKey:Set(NewName, NewMode, NewKeyStr)
                NewKey.Object.Instance.Text = `{NewName} - {NewMode} [{NewKeyStr}]`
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
                else
                    NewKeyText:Tween({
                        Position = UDim2.new(0, 0, 0, NewKeyText.Instance.Position.Y.Offset),
                        TextTransparency = 1,
                    }, KeybindTweenInfo)
                    task.delay(KeybindTweenInfo.Time, function()
                        if not NewKey.Showing then
                            NewKeyText.Instance.Visible = false
                        end
                    end)
                end
                KeybindList:UpdateSize()
            end

            return NewKey
        end

        KeybindList:UpdateSize()
        return setmetatable(KeybindList, Library)
    end

    local NotifTweenInfo = TweenInfo.new(
        Library.NotifAnimation.Time,
        Enum.EasingStyle[Library.NotifAnimation.Style],
        Enum.EasingDirection[Library.NotifAnimation.Direction]
    )

    function Library:Notification(Name, Duration, Color)
        Duration = Duration or 5
        Color = Color or Library.Theme.Accent

        local Notification = { Duration = Duration, Removing = false, Items = {} }
        local Padding, Spacing = 8, 8

        local function UpdatePositions()
            local Y = GuiInset + Padding + 5
            for _, Entry in Library.Notifications do
                local Height = Entry.Items.Notification.Instance.AbsoluteSize.Y
                Entry.Items.Notification:Tween({ Position = UDim2.new(0, Padding, 0, Y) }, NotifTweenInfo)
                Y += Height + Spacing
            end
        end

        local Items = {}
        Items.Notification = Library:Create("Frame", {
            Parent = Library.NotifHolder.Instance,
            Size = UDim2.new(0, 0, 0, 25),
            Position = UDim2.new(0, -260, 0, GuiInset + Padding + 5),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Inline,
        }):AddToTheme({ BackgroundColor3 = "Inline" })
        ApplyDoubleStroke(Items.Notification.Instance)
        Library:Create("UIPadding", {
            Parent = Items.Notification.Instance,
            PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
        })

        Items.Text = Library:Create("TextLabel", {
            Parent = Items.Notification.Instance,
            TextColor3 = Library.Theme.Accent,
            Text = Name,
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 3, 0.5, -1),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        Items.Liner = Library:Create("Frame", {
            Parent = Items.Notification.Instance,
            Position = UDim2.new(0, -8, 0, 0),
            Size = UDim2.new(0, 1, 1, 0),
            BorderSizePixel = 0,
            BackgroundColor3 = Color,
        })

        Items.DurationLiner = Library:Create("Frame", {
            Parent = Items.Notification.Instance,
            Position = UDim2.new(0, -8, 0, 0),
            Size = UDim2.new(1, 16, 0, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = Color,
        })

        Notification.Items = Items

        local function FadeNotification(Transparency)
            Items.Notification:Tween({ BackgroundTransparency = Transparency }, NotifTweenInfo)
            for _, Desc in Items.Notification.Instance:GetDescendants() do
                if Desc:IsA("TextLabel") then
                    Library:Tween({ TextTransparency = Transparency }, NotifTweenInfo, Desc)
                elseif Desc:IsA("Frame") then
                    Library:Tween({ BackgroundTransparency = Transparency }, NotifTweenInfo, Desc)
                elseif Desc:IsA("UIStroke") then
                    Library:Tween({ Transparency = Transparency }, NotifTweenInfo, Desc)
                end
            end
        end

        table.insert(Library.Notifications, 1, Notification)
        task.wait()

        local Width = Items.Notification.Instance.AbsoluteSize.X
        local Height = Items.Notification.Instance.AbsoluteSize.Y
        Items.Notification.Instance.Size = UDim2.new(0, Width, 0, Height)
        Items.Notification.Instance.AutomaticSize = Enum.AutomaticSize.None
        Items.Notification.Instance.BackgroundTransparency = 1

        for _, Desc in Items.Notification.Instance:GetDescendants() do
            if Desc:IsA("TextLabel") then Desc.TextTransparency = 1
            elseif Desc:IsA("Frame") then Desc.BackgroundTransparency = 1
            elseif Desc:IsA("UIStroke") then Desc.Transparency = 1
            end
        end

        UpdatePositions()
        FadeNotification(0)
        Items.DurationLiner:Tween({ Size = UDim2.new(0, 0, 0, 1) }, TweenInfo.new(Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out))

        task.spawn(function()
            local Start = tick()
            while tick() - Start < Duration and not Notification.Removing do
                task.wait(0.05)
            end
            if Notification.Removing or not Library then
                return
            end
            Notification.Removing = true

            local Idx = table.find(Library.Notifications, Notification)
            if Idx then
                table.remove(Library.Notifications, Idx)
            end

            Items.Notification:Tween({
                Position = UDim2.new(0, -(Width + Padding + 20), 0, Items.Notification.Instance.Position.Y.Offset),
            }, NotifTweenInfo)
            FadeNotification(1)

            task.delay(NotifTweenInfo.Time, function()
                Items.Notification.Instance:Destroy()
                UpdatePositions()
            end)
        end)

        return Notification
    end

    function Library:Window(Params)
        Params = Params or {}
        local Window = {
            Name = Params.Name or Params.name or "Window",
            IsOpen = true,
            Pages = {},
            Items = {},
        }

        local Items = {}
        if IsMobile then
            Library:Create("UIScale", {
                Parent = Library.Holder.Instance,
                Scale = Params.MobileScale or 0.7,
            })
        end

        Items.Outline = Library:Create("Frame", {
            Parent = Library.Holder.Instance,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 613, 0, 453),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Items.Outline:MakeDraggable()
        Items.Outline:MakeResizeable(Vector2.new(Items.Outline.Instance.AbsoluteSize.X, Items.Outline.Instance.AbsoluteSize.Y))

        Items.Outline2 = Library:Create("Frame", {
            Parent = Items.Outline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Outline,
        }):AddToTheme({ BackgroundColor3 = "Outline" })

        Items.Background = Library:Create("Frame", {
            Parent = Items.Outline2.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })

        Items.Liner = CreateAccentBar(Items.Background.Instance, UDim2.new(1, 0, 0, 2), UDim2.new(0, 0, 0, 30), Vector2.new(0, 0))
        Items.Liner.Instance.ZIndex = 2

        Items.Pages = Library:Create("Frame", {
            Parent = Items.Background.Instance,
            AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1,
            Position = UDim2.new(1, 0, 0, 0),
            Size = UDim2.new(0, 0, 0, 30),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
        })
        Library:Create("UIPadding", {
            Parent = Items.Pages.Instance,
            PaddingBottom = UDim.new(0, 4), PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
        })
        Library:Create("UIListLayout", {
            Parent = Items.Pages.Instance,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })

        Items.Content = Library:Create("Frame", {
            Parent = Items.Background.Instance,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 0, 0, 30),
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 1, -30),
            BorderSizePixel = 0,
        })

        Window.Items = Items

        local Debounce = false
        function Window:SetOpen(Bool)
            if Debounce then
                return
            end
            for _, Page in Window.Pages do
                if Page.Debounce then
                    return
                end
            end

            Debounce = true
            Window.IsOpen = Bool
            Items.Outline:FadeDescendants(Bool, function()
                Debounce = false
            end)

            for _, Frame in Library.OpenFrames do
                Frame:SetOpen(false)
            end

            if Library.MobileToggleButton then
                Library.MobileToggleButton:SyncState(Bool)
            end
        end

        function Window:Center()
            local AbsPos = Items.Outline.Instance.AbsolutePosition
            Items.Outline.Instance.AnchorPoint = Vector2.new(0, 0)
            task.wait()
            Items.Outline.Instance.Position = UDim2.new(0, AbsPos.X, 0, AbsPos.Y + GuiInset)
        end

        Library:Connect(UserInputService.InputBegan, function(Input)
            if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                if not UserInputService:GetFocusedTextBox() then
                    Window:SetOpen(not Window.IsOpen)
                end
            end
        end)

        -- Wave Title
        local OffsetX, OffsetY, Width = 8, 12, 7
        local WaveHeight, WaveSpeed, WaveSpacing = 4, 2.5, 0.25
        local Letters = {}

        for Index = 1, #Window.Name do
            local Letter = Window.Name:sub(Index, Index)
            local X = OffsetX + ((Index - 1) * Width)
            Letters[Index] = {
                LetterInstance = Library:Create("TextLabel", {
                    Size = UDim2.new(0, Width, 0, 0),
                    Position = UDim2.new(0, X, 0, OffsetY),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = Letter,
                    Parent = Items.Background.Instance,
                }):AddToTheme({ TextColor3 = "Accent" }),
                X = X,
                Y = OffsetY,
            }
        end

        Library:Connect(RunService.RenderStepped, function()
            local T = tick()
            for Index, Entry in Letters do
                local DY = math.sin((T * WaveSpeed) - (Index * WaveSpacing)) * WaveHeight
                Entry.LetterInstance.Instance.Position = UDim2.new(0, Entry.X, 0, Entry.Y + DY)
            end
        end)

        Window:Center()

        -- สร้าง Mobile Toggle อัตโนมัติบนมือถือ (หรือเปิดด้วย Params.MobileToggle = true ได้)
        if IsMobile or Params.MobileToggle then
            Library:MobileToggle(Window, {
                Name = Params.MobileToggleName or Window.Name,
                Position = Params.MobileTogglePosition,
            })
        end

        return setmetatable(Window, Library)
    end

    local PageInfo = TweenInfo.new(
        Library.TabAnimation.Time,
        Enum.EasingStyle[Library.TabAnimation.Style],
        Enum.EasingDirection[Library.TabAnimation.Direction]
    )

    function Library:Page(Params)
        Params = Params or {}
        local Page = {
            Name = Params.Name or Params.name or "Page",
            Window = self, ColumnsData = {}, Items = {},
            Active = false, Debounce = false,
        }

        local Items = {}
        Items.Inactive = Library:Create("TextButton", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Page.Window.Items.Pages.Instance,
            TextColor3 = Library.Theme["Inactive Text"],
            Text = Page.Name,
            Size = UDim2.new(0, 0, 0, 20),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
        }):AddToTheme({ TextColor3 = "Inactive Text" })

        Items.Page = Library:Create("Frame", {
            Parent = Library.UnusedHolder.Instance,
            BackgroundTransparency = 1,
            Visible = false,
            Size = UDim2.new(1, 0, 1, 0),
            BorderSizePixel = 0,
        })
        Library:Create("UIListLayout", {
            Parent = Items.Page.Instance,
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalFlex = Enum.UIFlexAlignment.Fill,
            Padding = UDim.new(0, 11),
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalFlex = Enum.UIFlexAlignment.Fill,
        })

        local function MakeColumn(PadLeft, PadRight)
            local Col = Library:Create("ScrollingFrame", {
                Parent = Items.Page.Instance,
                ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0),
                Active = true,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                ScrollBarThickness = 0,
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 100, 0, 100),
                BorderSizePixel = 0,
                CanvasSize = UDim2.new(0, 0, 0, 0),
            })
            Library:Create("UIListLayout", {
                Parent = Col.Instance,
                Padding = UDim.new(0, 15),
                SortOrder = Enum.SortOrder.LayoutOrder,
            })
            Library:Create("UIPadding", {
                Parent = Col.Instance,
                PaddingTop = UDim.new(0, 19), PaddingBottom = UDim.new(0, 15),
                PaddingRight = UDim.new(0, PadRight), PaddingLeft = UDim.new(0, PadLeft),
            })
            return Col
        end

        Items.LeftColumn = MakeColumn(10, 2)
        Items.RightColumn = MakeColumn(2, 10)
        Page.ColumnsData = { Items.LeftColumn, Items.RightColumn }
        Page.Items = Items

        Items.Inactive:OnHover(function()
            if not Page.Active then
                Items.Inactive:Tween({ TextColor3 = Library.Theme.Text })
            end
        end, function()
            if not Page.Active then
                Items.Inactive:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
            end
        end)

        function Page:Turn()
            local Old = Page.Window.Current
            if Old == Page or Page.Debounce or (Old and Old.Debounce) then
                return
            end
            Page.Debounce = true

            if Old then
                Old.Items.Page.Instance.Position = UDim2.new(0, 0, 0, 0)
                Old.Items.Inactive:ChangeItemTheme({ TextColor3 = "Inactive Text" })
                Old.Items.Inactive:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
                Old.Items.Page:Tween({ Position = UDim2.new(-1, 0, 0, 0) }, PageInfo)
                Old.Items.Page:FadeDescendants(false, function()
                    Old.Items.Page.Instance.Parent = Library.UnusedHolder.Instance
                end)
                Old.Active = false
            end

            Items.Page.Instance.Position = UDim2.new(1, 0, 0, 0)
            Items.Page.Instance.Parent = Page.Window.Items.Content.Instance
            Items.Page.Instance.Visible = true
            Items.Page:FadeDescendants(true, function()
                Page.Debounce = false
            end)

            Items.Inactive:ChangeItemTheme({ TextColor3 = "Accent" })
            Items.Inactive:Tween({ TextColor3 = Library.Theme.Accent })
            Items.Page:Tween({ Position = UDim2.new(0, 0, 0, 0) }, PageInfo)

            Page.Window.Current = Page
            Page.Active = true
        end

        Items.Inactive:Connect("MouseButton1Down", function()
            Page:Turn()
        end)

        if #Page.Window.Pages == 0 then
            Page:Turn()
        end

        table.insert(Page.Window.Pages, Page)
        return setmetatable(Page, Library)
    end

    function Library:Section(Params)
        Params = Params or {}
        local Section = {
            Name = Params.Name or Params.name or "Section",
            Side = Params.Side or Params.side or 1,
            Window = self.Window, Page = self, Items = {},
        }

        local Items = {}
        Items.Section = Library:Create("Frame", {
            Parent = Section.Page.ColumnsData[Section.Side].Instance,
            Size = UDim2.new(1, 0, 0, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Library.Theme.Inline,
        }):AddToTheme({ BackgroundColor3 = "Inline" })
        ApplyDoubleStroke(Items.Section.Instance)

        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Section.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Section.Name,
            Position = UDim2.new(0, 9, 0, -2),
            Size = UDim2.new(0, 0, 0, 1),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        Library:Create("UIPadding", {
            Parent = Items.Text.Instance,
            PaddingRight = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4),
        })

        Items.Content = Library:Create("Frame", {
            Parent = Items.Section.Instance,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 10),
            Size = UDim2.new(1, -16, 0, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
        })
        Library:Create("UIListLayout", {
            Parent = Items.Content.Instance,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
        Library:Create("UIPadding", {
            Parent = Items.Section.Instance,
            PaddingBottom = UDim.new(0, 8),
        })

        Section.Items = Items
        function Section:SetText(Text)
            Items.Text.Instance.Text = tostring(Text)
        end
        return setmetatable(Section, Library)
    end

    local function AttachSubElements(ParentInstance, Owner)
        local Sub = Library:Create("Frame", {
            Parent = ParentInstance,
            AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1,
            Position = UDim2.new(1, 0, 0, 0),
            Size = UDim2.new(0, 0, 1, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.X,
        })
        Library:Create("UIListLayout", {
            Parent = Sub.Instance,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })

        local Methods = {}
        function Methods:Colorpicker(Data)
            Data = Data or {}
            local Cp = Library:CreateColorpicker({
                Parent = Sub,
                Page = Owner.Page,
                Section = Owner.Section,
                Flag = Data.Flag or Data.flag or Data.Name or Data.name or Owner.Name,
                Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                Callback = Data.Callback or Data.callback or function() end,
                Alpha = Data.Alpha or Data.alpha or 0,
            })
            return Cp
        end

        function Methods:Keybind(Data)
            Data = Data or {}
            local Kb = Library:CreateKeybind({
                Parent = Sub,
                Name = Data.Name or Data.name or Owner.Name,
                Page = Owner.Page,
                Section = Owner.Section,
                Flag = Data.Flag or Data.flag or Data.Name or Data.name or Owner.Name,
                Default = Data.Default or Data.default,
                Mode = Data.Mode or Data.mode or "Toggle",
                Callback = Data.Callback or Data.callback or function() end,
            })
            return Kb
        end
        return Methods
    end

    function Library:Toggle(Params)
        Params = Params or {}
        local Toggle = {
            Name = Params.Name or Params.name or "Toggle",
            Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
            Default = Params.Default or Params.default or false,
            Callback = Params.Callback or Params.callback or function() end,
            Window = self.Window, Page = self.Page, Section = self,
            Value = false, Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.Toggle = Library:Create("TextButton", {
            Parent = Parent.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 12),
            BorderSizePixel = 0,
        })
        Items.Outline = Library:Create("Frame", {
            Parent = Items.Toggle.Instance,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.new(0, 9, 0, 9),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Items.Indicator = Library:Create("Frame", {
            Parent = Items.Outline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme["Element 2"],
        }):AddToTheme({ BackgroundColor3 = "Element 2" })
        ApplyGradient(Items.Indicator.Instance)

        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Toggle.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Toggle.Name,
            Position = UDim2.new(0, 18, 0, -1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        local SubMethods = AttachSubElements(Items.Toggle.Instance, Toggle)
        Toggle.Colorpicker = function(_, D) return SubMethods:Colorpicker(D) end
        Toggle.Keybind = function(_, D) return SubMethods:Keybind(D) end
        Toggle.Items = Items

        Items.Toggle:OnHover(function()
            if not Toggle.Value then
                Items.Indicator:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
            end
        end, function()
            if not Toggle.Value then
                Items.Indicator:Tween({ BackgroundColor3 = Library.Theme["Element 2"] })
            end
        end)

        function Toggle:Set(Bool)
            Toggle.Value = Bool
            local ThemeKey = Bool and "Accent" or "Element 2"
            Items.Indicator:ChangeItemTheme({ BackgroundColor3 = ThemeKey })
            Items.Indicator:Tween({ BackgroundColor3 = Library.Theme[ThemeKey] })
            Flags[Toggle.Flag] = Bool
            Library:SafeCall(Toggle.Callback, Bool)
        end

        function Toggle:SetVisibility(Bool) Items.Toggle.Instance.Visible = Bool end
        function Toggle:SetText(Text) Items.Text.Instance.Text = tostring(Text) end

        Items.Toggle:Connect("MouseButton1Down", function()
            Toggle:Set(not Toggle.Value)
        end)

        Toggle:Set(Toggle.Default)
        SetFlags[Toggle.Flag] = function(Value) Toggle:Set(Value) end
        return setmetatable(Toggle, Library)
    end

    function Library:Button(Params)
        Params = Params or {}
        local Button = {
            Name = Params.Name or Params.name or "Button",
            Callback = Params.Callback or Params.callback or function() end,
            Window = self.Window, Page = self.Page, Section = self, Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.Button = Library:Create("TextButton", {
            Parent = Parent.Instance,
            Size = UDim2.new(1, 0, 0, 20),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Items.Inline = Library:Create("TextButton", {
            Parent = Items.Button.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Outline,
        }):AddToTheme({ BackgroundColor3 = "Outline" })
        Items.RealButton = Library:Create("TextButton", {
            Parent = Items.Inline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Element,
        }):AddToTheme({ BackgroundColor3 = "Element" })
        ApplyGradient(Items.RealButton.Instance)

        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.RealButton.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Button.Name,
            AutomaticSize = Enum.AutomaticSize.XY,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, -1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 2,
        }):AddToTheme({ TextColor3 = "Text" })

        Items.Accent = Library:Create("Frame", {
            Parent = Items.RealButton.Instance,
            Size = UDim2.new(0, 0, 1, 0),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            BackgroundColor3 = Library.Theme.Accent,
        }):AddToTheme({ BackgroundColor3 = "Accent" })

        Button.Items = Items

        Items.RealButton:OnHover(function()
            Items.RealButton:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
        end, function()
            Items.RealButton:Tween({ BackgroundColor3 = Library.Theme.Element })
        end)

        function Button:Press()
            pcall(function()
                Library:SafeCall(Button.Callback)
                Items.Accent:Tween({ BackgroundTransparency = 0, Size = UDim2.new(1, 0, 1, 0) })
                task.wait(math.max(0.05, Library.Animation.Time - 0.1))
                Items.Accent:Tween({ BackgroundTransparency = 1, Size = UDim2.new(0, 0, 1, 0) })
            end)
        end

        function Button:SetVisibility(Bool) Items.Button.Instance.Visible = Bool end
        function Button:SetText(Text) Items.Text.Instance.Text = tostring(Text) end

        Items.RealButton:Connect("MouseButton1Down", function() Button:Press() end)
        return setmetatable(Button, Library)
    end

    function Library:Slider(Params)
        Params = Params or {}
        local Slider = {
            Name = Params.Name or Params.name or "Slider",
            Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
            Default = Params.Default or Params.default or 0,
            Min = Params.Min or Params.min or 0,
            Max = Params.Max or Params.max or 100,
            Callback = Params.Callback or Params.callback or function() end,
            Decimals = Params.Decimals or Params.decimals or 1,
            Suffix = Params.Suffix or Params.suffix or "",
            Window = self.Window, Page = self.Page, Section = self,
            Value = 0, Sliding = false, Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.Slider = Library:Create("Frame", {
            Parent = Parent.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 30),
            BorderSizePixel = 0,
        })
        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Slider.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Slider.Name,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        Items.RealSliderOutline = Library:Create("TextButton", {
            Parent = Items.Slider.Instance,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 9),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Items.RealSlider = Library:Create("TextButton", {
            Parent = Items.RealSliderOutline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme["Element 2"],
        }):AddToTheme({ BackgroundColor3 = "Element 2" })
        ApplyGradient(Items.RealSlider.Instance)

        Items.AccentHolder = Library:Create("Frame", {
            Parent = Items.RealSlider.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            BorderSizePixel = 0,
        })
        Items.Accent = Library:Create("Frame", {
            Parent = Items.AccentHolder.Instance,
            Size = UDim2.new(0.5, 0, 1, 0),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Accent,
        }):AddToTheme({ BackgroundColor3 = "Accent" })
        ApplyGradient(Items.Accent.Instance)

        Items.Value = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Slider.Instance,
            TextColor3 = Library.Theme["Inactive Text"],
            Text = "2.5",
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 1, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Inactive Text" })

        Slider.Items = Items

        Items.RealSlider:OnHover(function()
            Items.RealSlider:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
        end, function()
            Items.RealSlider:Tween({ BackgroundColor3 = Library.Theme.Element })
        end)

        function Slider:Set(Value)
            Slider.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Decimals)
            local Ratio = (Slider.Value - Slider.Min) / math.max(1e-6, Slider.Max - Slider.Min)
            Items.Accent:Tween({ Size = UDim2.new(Ratio, 0, 1, 0) }, TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out))
            Items.Value.Instance.Text = `{Slider.Value}{Slider.Suffix}`
            Flags[Slider.Flag] = Slider.Value
            Library:SafeCall(Slider.Callback, Slider.Value)
        end

        function Slider:SetVisibility(Bool) Items.Slider.Instance.Visible = Bool end
        function Slider:SetText(Text) Items.Text.Instance.Text = tostring(Text) end

        function Slider:GetSize(Input)
            local S = Items.RealSlider.Instance
            local Ratio = (Input.Position.X - S.AbsolutePosition.X) / S.AbsoluteSize.X
            return ((Slider.Max - Slider.Min) * Ratio) + Slider.Min
        end

        local InputChanged
        Items.RealSlider:Connect("InputBegan", function(Input)
            if IsPointerInput(Input, false) then
                Items.Value:Tween({ TextColor3 = Library.Theme.Text })
                Slider.Sliding = true
                Slider:Set(Slider:GetSize(Input))
                if InputChanged then return end
                InputChanged = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End then
                        Items.Value:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
                        Slider.Sliding = false
                        InputChanged:Disconnect()
                        InputChanged = nil
                    end
                end)
            end
        end)

        Library:Connect(UserInputService.InputChanged, function(Input)
            if Slider.Sliding and IsPointerInput(Input, true) then
                Slider:Set(Slider:GetSize(Input))
            end
        end)

        Slider:Set(Slider.Default)
        SetFlags[Slider.Flag] = function(Value) Slider:Set(Value) end
        return setmetatable(Slider, Library)
    end

    local function BuildSelectableOption(ParentInstance, TextValue, CenterText, Multi, State, OnSelect)
        local OptionButton = Library:Create("TextButton", {
            TextXAlignment = CenterText and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
            Parent = ParentInstance,
            TextColor3 = Library.Theme["Inactive Text"],
            Text = TextValue,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
        }):AddToTheme({ TextColor3 = "Inactive Text" })

        local OptionData = { Button = OptionButton, Name = TextValue, IsSelected = false }

        OptionButton:OnHover(function()
            if not OptionData.IsSelected then
                OptionButton:Tween({ TextColor3 = Library.Theme.Text })
            end
        end, function()
            if not OptionData.IsSelected then
                OptionButton:Tween({ TextColor3 = Library.Theme["Inactive Text"] })
            end
        end)

        function OptionData:ToggleState(Mode)
            local Key = Mode == "Active" and "Accent" or "Inactive Text"
            OptionButton:ChangeItemTheme({ TextColor3 = Key })
            OptionButton:Tween({ TextColor3 = Library.Theme[Key] })
        end

        function OptionData:Set()
            OptionData.IsSelected = not OptionData.IsSelected
            if Multi then
                local Idx = table.find(State.Value, OptionData.Name)
                if Idx then
                    table.remove(State.Value, Idx)
                else
                    table.insert(State.Value, OptionData.Name)
                end
                OptionData:ToggleState(Idx and "Inactive" or "Active")
                Flags[State.Flag] = State.Value
            else
                if OptionData.IsSelected then
                    State.Value = OptionData.Name
                    Flags[State.Flag] = OptionData.Name
                    OptionData:ToggleState("Active")
                    for _, Opt in State.Options do
                        if Opt ~= OptionData then
                            Opt.IsSelected = false
                            Opt:ToggleState("Inactive")
                        end
                    end
                else
                    State.Value = nil
                    Flags[State.Flag] = nil
                    OptionData:ToggleState("Inactive")
                end
            end
            if OnSelect then
                OnSelect()
            end
            Library:SafeCall(State.Callback, State.Value)
        end

        OptionButton:Connect("MouseButton1Down", function()
            OptionData:Set()
        end)

        State.Options[OptionData.Name] = OptionData
        return OptionData
    end

    local function ApplyMultiOrSingleSet(State, Value, OnUpdateText)
        if State.Multi then
            if type(Value) ~= "table" then return end
            State.Value = Value
            for _, V in Value do
                local Opt = State.Options[V]
                if Opt then
                    Opt.IsSelected = true
                    Opt:ToggleState("Active")
                end
            end
            Flags[State.Flag] = Value
            if OnUpdateText then OnUpdateText(table.concat(Value, ", ")) end
        else
            local Opt = State.Options[Value]
            if not Opt then return end
            State.Value = Value
            for _, O in State.Options do
                local Active = (O == Opt)
                O.IsSelected = Active
                O:ToggleState(Active and "Active" or "Inactive")
            end
            Flags[State.Flag] = Value
            if OnUpdateText then OnUpdateText(Value) end
        end
        Library:SafeCall(State.Callback, State.Value)
    end

    function Library:Dropdown(Params)
        Params = Params or {}
        local Dropdown = {
            Name = Params.Name or Params.name or "Dropdown",
            OptionItems = Params.Items or Params.items or {},
            Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
            Default = Params.Default or Params.default or "",
            Callback = Params.Callback or Params.callback or function() end,
            Multi = Params.Multi or Params.multi or false,
            Window = self.Window, Page = self.Page, Section = self,
            Value = {}, Options = {}, IsOpen = false, Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.Dropdown = Library:Create("Frame", {
            Parent = Parent.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 40),
            BorderSizePixel = 0,
        })
        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Dropdown.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Dropdown.Name,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        Items.RealDropdownOutline = Library:Create("TextButton", {
            Parent = Items.Dropdown.Instance,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 20),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Items.Inline = Library:Create("TextButton", {
            Parent = Items.RealDropdownOutline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Outline,
        }):AddToTheme({ BackgroundColor3 = "Outline" })
        Items.RealDropdown = Library:Create("TextButton", {
            Parent = Items.Inline.Instance,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Element,
        }):AddToTheme({ BackgroundColor3 = "Element" })
        ApplyGradient(Items.RealDropdown.Instance)

        Items.Icon = Library:Create("ImageLabel", {
            Parent = Items.RealDropdown.Instance,
            ImageColor3 = Library.Theme.Accent,
            AnchorPoint = Vector2.new(1, 0.5),
            Image = "rbxassetid://98057726606591",
            BackgroundTransparency = 1,
            Position = UDim2.new(1, -1, 0.5, -1),
            Size = UDim2.new(0, 16, 0, 16),
            BorderSizePixel = 0,
        }):AddToTheme({ ImageColor3 = "Accent" })

        Items.Value = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.RealDropdown.Instance,
            TextColor3 = Library.Theme.Text,
            Text = "none",
            Size = UDim2.new(1, -24, 0, 0),
            Position = UDim2.new(0, 4, 0.5, -1),
            AnchorPoint = Vector2.new(0, 0.5),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            TextTruncate = Enum.TextTruncate.AtEnd,
            AutomaticSize = Enum.AutomaticSize.Y,
        }):AddToTheme({ TextColor3 = "Text" })

        Items.OptionHolder = Library:Create("TextButton", {
            Parent = Library.Holder.Instance,
            Visible = false,
            Size = UDim2.new(0, 200, 0, 50),
            Position = UDim2.new(0, 792, 0, 649),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Library.Theme.Background,
        }):AddToTheme({ BackgroundColor3 = "Background" })
        ApplyDoubleStroke(Items.OptionHolder.Instance)
        Library:Create("UIPadding", {
            Parent = Items.OptionHolder.Instance,
            PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8),
        })
        Library:Create("UIListLayout", {
            Parent = Items.OptionHolder.Instance,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })

        Dropdown.Items = Items

        Items.RealDropdown:OnHover(function()
            Items.RealDropdown:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
        end, function()
            Items.RealDropdown:Tween({ BackgroundColor3 = Library.Theme.Element })
        end)

        function Dropdown:Set(Value)
            ApplyMultiOrSingleSet(Dropdown, Value, function(Text)
                Items.Value.Instance.Text = Text
            end)
        end

        function Dropdown:Add(Value)
            return BuildSelectableOption(Items.OptionHolder.Instance, Value, false, Dropdown.Multi, Dropdown, function()
                Library:Thread(function()
                    Items.Value:Tween({ TextTransparency = 1 })
                    task.wait(0.1)
                    Items.Value:Tween({ TextTransparency = 0 })
                end)
                if Dropdown.Multi then
                    Items.Value.Instance.Text = #Dropdown.Value > 0 and table.concat(Dropdown.Value, ", ") or "none"
                else
                    Items.Value.Instance.Text = Dropdown.Value or "none"
                end
            end)
        end

        function Dropdown:Remove(Option)
            if Dropdown.Options[Option] then
                Dropdown.Options[Option].Button.Instance:Destroy()
                Dropdown.Options[Option] = nil
            end
        end

        function Dropdown:Refresh(List)
            for _, Opt in Dropdown.Options do Dropdown:Remove(Opt.Name) end
            for _, V in List do Dropdown:Add(V) end
        end

        function Dropdown:SetText(Text) Items.Text.Instance.Text = tostring(Text) end
        function Dropdown:SetVisibility(Bool) Items.Dropdown.Instance.Visible = Bool end

        local Debounce = false
        local IsSettings = Dropdown.Section and Dropdown.Section.IsSettings

        function Dropdown:SetOpen(Bool)
            if Debounce then return end
            Dropdown.IsOpen = Bool
            Debounce = true

            local Holder = Items.OptionHolder.Instance
            local Anchor = Items.RealDropdown.Instance

            if Bool then
                Holder.Visible = true
                local Scale = Library:GetScreenScale(Anchor)
                Holder.Position = Library:PopupPosition(Anchor, Holder, 0)
                Holder.Size = UDim2.new(0, Anchor.AbsoluteSize.X / Scale, 0, 0)
                Items.OptionHolder:Tween({ Position = Library:PopupPosition(Anchor, Holder, 10) })
                Items.OptionHolder:FadeDescendants(true, function() Debounce = false end)
                for _, Frame in Library.OpenFrames do
                    if Frame ~= IsSettings and not Params.Parent then
                        Frame:SetOpen(false)
                    end
                end
                Library.OpenFrames[Dropdown] = Dropdown
            else
                Items.OptionHolder:Tween({ Position = Library:PopupPosition(Anchor, Holder, -10) })
                Items.OptionHolder:FadeDescendants(false, function() Debounce = false end)
                Library.OpenFrames[Dropdown] = nil
            end

            local Z = Bool and (Library.ZIndexOrder.OptionHolder + (Params.Parent and 3 or 0)) or 1
            for _, Desc in Holder:GetDescendants() do
                if not Desc.ClassName:find("UI") then
                    Desc.ZIndex = Z
                end
            end
            Holder.ZIndex = Z
        end

        Items.OptionHolder:VisibleCheck()

        Library:Connect(UserInputService.InputBegan, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseButton1 and Dropdown.IsOpen and not Items.OptionHolder:IsMouseOverFrame() then
                Dropdown:SetOpen(false)
            end
        end)

        Items.RealDropdown:Connect("MouseButton1Down", function()
            Dropdown:SetOpen(not Dropdown.IsOpen)
        end)

        for _, V in Dropdown.OptionItems do Dropdown:Add(V) end
        Dropdown:Set(Dropdown.Default)
        SetFlags[Dropdown.Flag] = function(Value) Dropdown:Set(Value) end
        return setmetatable(Dropdown, Library)
    end

    function Library:List(Params)
        Params = Params or {}
        local List = {
            OptionItems = Params.Items or Params.items or {},
            Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
            Default = Params.Default or Params.default or "",
            Callback = Params.Callback or Params.callback or function() end,
            Multi = Params.Multi or Params.multi or false,
            Window = self.Window, Page = self.Page, Section = self,
            Value = {}, Options = {}, Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.List = Library:Create("Frame", {
            Parent = Parent.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 200),
            BorderSizePixel = 0,
        })

        local function MakeBox(Pos, Size)
            local Outline = Library:Create("Frame", {
                Parent = Items.List.Instance,
                Position = Pos, Size = Size, Active = true, Selectable = true,
                BorderSizePixel = 0, BackgroundColor3 = Library.Theme.Border,
            }):AddToTheme({ BackgroundColor3 = "Border" })
            local Inline = Library:Create("Frame", {
                Parent = Outline.Instance, Position = UDim2.new(0, 1, 0, 1),
                Size = UDim2.new(1, -2, 1, -2), Active = true, Selectable = true,
                BorderSizePixel = 0, BackgroundColor3 = Library.Theme.Outline,
            }):AddToTheme({ BackgroundColor3 = "Outline" })
            local Bg = Library:Create("Frame", {
                Parent = Inline.Instance, Position = UDim2.new(0, 1, 0, 1),
                Size = UDim2.new(1, -2, 1, -2), ClipsDescendants = true, Active = true, Selectable = true,
                BorderSizePixel = 0, BackgroundColor3 = Library.Theme.Element,
            }):AddToTheme({ BackgroundColor3 = "Element" })
            ApplyGradient(Bg.Instance)
            return Bg
        end

        local SearchBg = MakeBox(UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 20))
        Items.Input = Library:Create("TextBox", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = SearchBg.Instance,
            AnchorPoint = Vector2.new(0, 0.5),
            PlaceholderColor3 = Library.Theme["Inactive Text"],
            PlaceholderText = "Search..",
            Size = UDim2.new(1, -8, 0, 0),
            TextColor3 = Library.Theme.Text,
            Text = "",
            Position = UDim2.new(0, 4, 0.5, -1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
            AutomaticSize = Enum.AutomaticSize.Y,
        }):AddToTheme({ TextColor3 = "Text", PlaceholderColor3 = "Inactive Text" })

        local ListBg = MakeBox(UDim2.new(0, 0, 0, 25), UDim2.new(1, 0, 1, -25))
        Items.Holder = Library:Create("ScrollingFrame", {
            Parent = ListBg.Instance,
            Active = true,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BorderSizePixel = 0,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            ScrollBarImageColor3 = Library.Theme.Accent,
            MidImage = "rbxassetid://81680855285439",
            ScrollBarThickness = 2,
            Size = UDim2.new(1, -16, 1, -16),
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 8, 0, 8),
            BottomImage = "rbxassetid://81680855285439",
            TopImage = "rbxassetid://81680855285439",
        }):AddToTheme({ ScrollBarImageColor3 = "Accent" })
        Library:Create("UIListLayout", {
            Parent = Items.Holder.Instance,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
        Library:Create("UIPadding", { Parent = Items.Holder.Instance, PaddingBottom = UDim.new(0, 8) })

        List.Items = Items

        function List:Set(Value) ApplyMultiOrSingleSet(List, Value) end
        function List:Add(Value) return BuildSelectableOption(Items.Holder.Instance, Value, true, List.Multi, List) end
        function List:Remove(Option)
            if List.Options[Option] then
                List.Options[Option].Button.Instance:Destroy()
                List.Options[Option] = nil
            end
        end
        function List:Refresh(NewList)
            for _, Opt in List.Options do List:Remove(Opt.Name) end
            for _, V in NewList do List:Add(V) end
        end
        function List:SetVisibility(Bool) Items.List.Instance.Visible = Bool end

        for _, V in List.OptionItems do List:Add(V) end

        Items.Input:Connect("Changed", function(Property)
            if Property == "Text" then
                local Query = Items.Input.Instance.Text:lower()
                for _, Opt in List.Options do
                    Opt.Button.Instance.Visible = Opt.Name:lower():find(Query, 1, true) ~= nil
                end
            end
        end)

        List:Set(List.Default)
        SetFlags[List.Flag] = function(Value) List:Set(Value) end
        return setmetatable(List, Library)
    end

    function Library:Label(Params)
        Params = Params or {}
        local Label = {
            Name = Params.Name or Params.name or "Label",
            Window = self.Window, Page = self.Page, Section = self, Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.Label = Library:Create("Frame", {
            Parent = Parent.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 12),
            BorderSizePixel = 0,
        })
        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Label.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Label.Name,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        local SubMethods = AttachSubElements(Items.Label.Instance, Label)
        Label.Colorpicker = function(_, D) return SubMethods:Colorpicker(D) end
        Label.Keybind = function(_, D) return SubMethods:Keybind(D) end
        Label.Items = Items

        function Label:SetVisibility(Bool) Items.Label.Instance.Visible = Bool end
        function Label:SetText(Text) Items.Text.Instance.Text = tostring(Text) end

        Label:SetText(Label.Name)
        return setmetatable(Label, Library)
    end

    function Library:Textbox(Params)
        Params = Params or {}
        local Textbox = {
            Name = Params.Name or Params.name or "Textbox",
            Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
            Default = Params.Default or Params.default or "",
            Callback = Params.Callback or Params.callback or function() end,
            Finished = Params.Finished or Params.finished or false,
            Placeholder = Params.Placeholder or Params.placeholder or "",
            Numeric = Params.Numeric or Params.numeric or false,
            Window = self.Window, Page = self.Page, Section = self,
            Value = "", Items = {},
        }
        local Parent = ResolveParent(self, Params)
        local Items = {}

        Items.Textbox = Library:Create("Frame", {
            Parent = Parent.Instance,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 40),
            BorderSizePixel = 0,
        })
        Items.Text = Library:Create("TextLabel", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Textbox.Instance,
            TextColor3 = Library.Theme.Text,
            Text = Textbox.Name,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY,
        }):AddToTheme({ TextColor3 = "Text" })

        Items.Outline = Library:Create("Frame", {
            Parent = Items.Textbox.Instance,
            Active = true, Selectable = true,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 20),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Border,
        }):AddToTheme({ BackgroundColor3 = "Border" })
        Items.Inline = Library:Create("Frame", {
            Parent = Items.Outline.Instance,
            Active = true, Selectable = true,
            Position = UDim2.new(0, 1, 0, 1),
            Size = UDim2.new(1, -2, 1, -2),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Outline,
        }):AddToTheme({ BackgroundColor3 = "Outline" })
        Items.Background = Library:Create("Frame", {
            Parent = Items.Inline.Instance,
            ClipsDescendants = true, Active = true, Selectable = true,
            Size = UDim2.new(1, -2, 1, -2),
            Position = UDim2.new(0, 1, 0, 1),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme.Element,
        }):AddToTheme({ BackgroundColor3 = "Element" })
        ApplyGradient(Items.Background.Instance)

        Items.Input = Library:Create("TextBox", {
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Items.Background.Instance,
            AnchorPoint = Vector2.new(0, 0.5),
            PlaceholderColor3 = Library.Theme["Inactive Text"],
            PlaceholderText = Textbox.Placeholder,
            Size = UDim2.new(1, -8, 0, 0),
            TextColor3 = Library.Theme.Text,
            Text = "",
            Position = UDim2.new(0, 4, 0.5, -1),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            CursorPosition = -1,
            ClearTextOnFocus = false,
            AutomaticSize = Enum.AutomaticSize.Y,
        }):AddToTheme({ TextColor3 = "Text", PlaceholderColor3 = "Inactive Text" })

        Textbox.Items = Items

        Items.Background:OnHover(function()
            Items.Background:Tween({ BackgroundColor3 = Library.Theme["Hovered Element"] })
        end, function()
            Items.Background:Tween({ BackgroundColor3 = Library.Theme.Element })
        end)

        function Textbox:SetVisibility(Bool) Items.Textbox.Instance.Visible = Bool end
        function Textbox:SetText(Text) Items.Text.Instance.Text = tostring(Text) end

        function Textbox:Set(Value)
            if Textbox.Numeric and #tostring(Value) > 0 and not tonumber(Value) then
                Value = Textbox.Value
            end
            Textbox.Value = Value
            Items.Input.Instance.Text = Value
            Flags[Textbox.Flag] = Value
            Library:SafeCall(Textbox.Callback, Value)
        end

        if Textbox.Finished then
            Items.Input:Connect("FocusLost", function(EnterPressed)
                if EnterPressed then
                    Textbox:Set(Items.Input.Instance.Text)
                end
            end)
        else
            Items.Input:Connect("Changed", function(Property)
                if Property == "Text" then
                    Textbox:Set(Items.Input.Instance.Text)
                end
            end)
        end

        Textbox:Set(Textbox.Default)
        SetFlags[Textbox.Flag] = function(Value) Textbox:Set(Value) end
        return setmetatable(Textbox, Library)
    end

    function Library:Init()
        local SettingsPage = self:Page({ Name = "settings" })
        local ThemesFolder = Library.Directory .. Library.Folders.Themes .. "/"
        local ConfigsFolder = Library.Directory .. Library.Folders.Configs .. "/"

        local ThemingSection = SettingsPage:Section({ Name = "Theming", Side = 2 }) do
            for Key, Value in Library.Theme do
                ThemingSection:Label({ Name = Key }):Colorpicker({
                    Name = Key,
                    Flag = Key .. "Theming",
                    Default = Value,
                    Callback = function(NewColor)
                        Library.Theme[Key] = NewColor
                        Library:ChangeTheme(Key, NewColor)
                    end,
                })
            end

            local ThemeSelected, ThemeName
            local ThemesDropdown = ThemingSection:Dropdown({
                Name = "Themes", Flag = "Themes", Default = "", Items = {},
                Callback = function(Value) ThemeSelected = Value end,
            })
            ThemingSection:Textbox({
                Name = "Theme name", Flag = "ThemeName", Default = "",
                Callback = function(Value) ThemeName = Value end,
            })

            ThemingSection:Button({
                Name = "Save",
                Callback = function()
                    if not ThemeName or ThemeName == "" then return end
                    local Path = ThemesFolder .. ThemeName .. ".json"
                    local Existed = isfile(Path)
                    writefile(Path, Library:GetConfig())
                    if not Existed then Library:GetThemesList(ThemesDropdown) end
                    Library:Notification((Existed and "Saved theme " or "Created theme ") .. ThemeName, 3, Library.Theme.Accent)
                end,
            })

            ThemingSection:Button({
                Name = "Load",
                Callback = function()
                    if not ThemeSelected then return end
                    local Path = ThemesFolder .. ThemeSelected .. ".json"
                    if not isfile(Path) then
                        Library:Notification("Theme does not exist", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    local Ok, Err = Library:LoadConfig(readfile(Path))
                    Library:Notification(
                        Ok and ("Loaded theme " .. ThemeSelected .. " succesfully") or ("Failed to load theme " .. ThemeSelected .. ": " .. tostring(Err)),
                        3, Ok and Library.Theme.Accent or Color3.fromRGB(255, 0, 0)
                    )
                end,
            })

            ThemingSection:Button({
                Name = "Delete",
                Callback = function()
                    if not ThemeSelected then return end
                    local Path = ThemesFolder .. ThemeSelected .. ".json"
                    if not isfile(Path) then
                        Library:Notification("Theme does not exist", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    delfile(Path)
                    Library:GetThemesList(ThemesDropdown)
                    Library:Notification("Deleted theme " .. ThemeSelected, 3, Library.Theme.Accent)
                end,
            })

            Library:GetThemesList(ThemesDropdown)
        end

        local MenuSection = SettingsPage:Section({ Name = "Menu", Side = 2 }) do
            MenuSection:Button({ Name = "Exit", Callback = function() Library:Exit() end })
            MenuSection:Label({ Name = "Menu Keybind" }):Keybind({
                Name = "Menu Keybind", Flag = "MenuKeybind", Default = Library.MenuKeybind, Mode = "Toggle",
                Callback = function() Library.MenuKeybind = Library.Flags.MenuKeybind.Key end,
            })

            if self.Watermark then
                MenuSection:Toggle({
                    Name = "Watermark", Flag = "Watermark", Default = true,
                    Callback = function(Value) self.Watermark:SetVisibility(Value) end,
                })
            end

            if self.MobileToggleButton then
                MenuSection:Toggle({
                    Name = "Mobile Toggle", Flag = "MobileToggle", Default = true,
                    Callback = function(Value) self.MobileToggleButton:SetVisibility(Value) end,
                })
            end

            if self.KeybindList then
                MenuSection:Toggle({
                    Name = "Keybind list", Flag = "Keybind list", Default = true,
                    Callback = function(Value) self.KeybindList:SetVisibility(Value) end,
                })
            end
        end

        local ConfigName, ConfigSelected
        local ConfigsSection = SettingsPage:Section({ Name = "Profiles", Side = 1 }) do
            local ConfigsList = ConfigsSection:List({
                Flag = "Configs", Items = {}, Multi = false,
                Callback = function(Value) ConfigSelected = Value end,
            })
            ConfigsSection:Textbox({
                Name = "Config name", Flag = "ConfigName", Placeholder = "Config name",
                Callback = function(Value) ConfigName = Value end,
            })

            ConfigsSection:Button({
                Name = "Create",
                Callback = function()
                    if not ConfigName or ConfigName == "" then return end
                    local Path = ConfigsFolder .. ConfigName .. ".json"
                    if isfile(Path) then
                        Library:Notification("Config with the name " .. ConfigName .. " already exists", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    writefile(Path, Library:GetConfig())
                    Library:GetConfigsList(ConfigsList)
                    Library:Notification("Created config " .. ConfigName, 3, Library.Theme.Accent)
                end,
            })

            ConfigsSection:Button({
                Name = "Load",
                Callback = function()
                    if not ConfigSelected then return end
                    local Path = ConfigsFolder .. ConfigSelected .. ".json"
                    if not isfile(Path) then
                        Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    local Ok, Err = Library:LoadConfig(readfile(Path))
                    Library:Notification(
                        Ok and ("Loaded config " .. ConfigSelected .. " succesfully") or ("Failed to load config " .. ConfigSelected .. ": " .. tostring(Err)),
                        3, Ok and Library.Theme.Accent or Color3.fromRGB(255, 0, 0)
                    )
                end,
            })

            ConfigsSection:Button({
                Name = "Delete",
                Callback = function()
                    if not ConfigSelected then return end
                    local Path = ConfigsFolder .. ConfigSelected .. ".json"
                    if not isfile(Path) then
                        Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    delfile(Path)
                    Library:GetConfigsList(ConfigsList)
                    Library:Notification("Deleted config " .. ConfigSelected, 3, Library.Theme.Accent)
                end,
            })

            ConfigsSection:Button({
                Name = "Overwrite",
                Callback = function()
                    if not ConfigSelected then return end
                    local Path = ConfigsFolder .. ConfigSelected .. ".json"
                    if not isfile(Path) then
                        Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    writefile(Path, Library:GetConfig())
                    Library:Notification("Overwrote config " .. ConfigSelected, 3, Library.Theme.Accent)
                end,
            })

            Library:GetConfigsList(ConfigsList)
        end

        local AutoloadSection = SettingsPage:Section({ Name = "Autoload", Side = 1 }) do
            AutoloadSection:Button({
                Name = "Set selected as autoload",
                Callback = function()
                    if not ConfigSelected then return end
                    local Path = ConfigsFolder .. ConfigSelected .. ".json"
                    if not isfile(Path) then
                        Library:Notification("Config does not exist", 3, Color3.fromRGB(255, 0, 0))
                        return
                    end
                    writefile(Library.Directory .. "/autoload.json", readfile(Path))
                    Library:Notification("Set config " .. ConfigSelected .. " as autoload", 3, Library.Theme.Accent)
                end,
            })
            AutoloadSection:Button({
                Name = "Remove autoload",
                Callback = function()
                    writefile(Library.Directory .. "/autoload.json", "")
                    Library:Notification("Removed autoload", 3, Library.Theme.Accent)
                end,
            })
        end

        local AutoloadPath = Library.Directory .. "/autoload.json"
        if isfile(AutoloadPath) then
            local Content = readfile(AutoloadPath)
            if Content ~= "" then
                Library:LoadConfig(Content)
            end
        end
    end
end

getgenv().Library = Library
return Library
