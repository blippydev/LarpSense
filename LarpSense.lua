-- LarpSense client library. Importing this file only returns the API.
local Library = {Flags={},Controls={}}
local function build()
    local nodes = {}
    local function add(parentId, class, name, properties, attributes)
        local obj = Instance.new(class)
        obj.Name = name
        for key, value in properties do obj[key] = value end
        if attributes then
            for key, value in attributes do obj:SetAttribute(key, value) end
        end
        obj.Parent = nodes[parentId]
        nodes[#nodes+1] = obj
    end
    add(0, "ScreenGui", "LarpSense", {ResetOnSpawn=false, DisplayOrder=1000000, IgnoreGuiInset=true, ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets})
    add(1, "Frame", "Frame", {Size=UDim2.new(0,0,1,0), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0})
    add(2, "UIListLayout", "UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(2, "UIPadding", "UIPadding", {PaddingTop=UDim.new(0,30), PaddingBottom=UDim.new(0,8), PaddingLeft=UDim.new(0,8), PaddingRight=UDim.new(0,8)})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(5, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(5, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(5, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(5, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(10, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(10, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(10, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(10, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(15, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(15, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(15, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(15, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(20, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(20, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(20, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(20, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(25, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(25, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(25, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(25, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(30, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(30, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(30, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(30, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(35, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(35, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(35, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(35, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "SearchBackground", {Size=UDim2.new(0,120,0,20), Visible=false, ZIndex=7, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true})
    add(40, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(40, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(40, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(40, "TextBox", "SearchBox", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=9, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search"})
    add(1, "Frame", "MainFrame", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,485,0,520), BackgroundColor3=Color3.fromHex('171717'), BorderSizePixel=0})
    add(45, "TextButton", "TextButton", {Size=UDim2.new(0,2,1,0), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Position=UDim2.new(1,-2,0,0), Size=UDim2.new(0,2,1,0), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Size=UDim2.new(1,0,0,2), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Position=UDim2.new(0,0,1,-2), Size=UDim2.new(1,0,0,2), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Size=UDim2.new(0,6,0,6), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Position=UDim2.new(1,-6,0,0), Size=UDim2.new(0,6,0,6), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Position=UDim2.new(0,0,1,-6), Size=UDim2.new(0,6,0,6), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "TextButton", "TextButton", {Position=UDim2.new(1,-6,1,-6), Size=UDim2.new(0,6,0,6), ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(45, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(45, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(45, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('1e1e1e'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,2)})
    add(45, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0a0a0a'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,3)})
    add(45, "Frame", "AccentLine", {Size=UDim2.new(1,0,0,1), ZIndex=3, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(58, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(45, "Frame", "Pages", {Position=UDim2.new(0,6,0,33), Size=UDim2.new(1,-12,0,22), BackgroundTransparency=1, BorderSizePixel=0}, {["IdleBackground"]=Color3.fromHex('161616'), ["SelectedText"]=Color3.fromHex('b52037'), ["IdleText"]=Color3.fromHex('878787'), ["SelectedBackground"]=Color3.fromHex('232323')})
    add(60, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, SortOrder=Enum.SortOrder.LayoutOrder})
    add(60, "TextButton", "SettingsTab", {Size=UDim2.new(0.5,0,1,0), LayoutOrder=3, ZIndex=2, BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(62, "UIPadding", "UIPadding", {PaddingLeft=UDim.new(0,7), PaddingRight=UDim.new(0,7)})
    add(62, "UIGradient", "Shade", {Rotation=90})
    add(62, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, ZIndex=2, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), Text="Settings"})
    add(65, "UIStroke", "UIStroke", {})
    add(62, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(62, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(60, "TextButton", "PlayersTab", {Size=UDim2.new(0.5,0,1,0), LayoutOrder=1, ZIndex=2, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(69, "UIPadding", "UIPadding", {PaddingLeft=UDim.new(0,7), PaddingRight=UDim.new(0,7)})
    add(69, "UIGradient", "Shade", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('e2e2e2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(69, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, ZIndex=2, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('b52037'), Text="Players"})
    add(72, "UIStroke", "UIStroke", {})
    add(69, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(69, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(45, "Frame", "Content", {Position=UDim2.new(0,8,0,58), Size=UDim2.new(1,-16,1,-66), BackgroundColor3=Color3.fromHex('151515'), BorderSizePixel=0})
    add(76, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(76, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(76, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('1e1e1e'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,2)})
    add(76, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0a0a0a'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,3)})
    add(76, "Frame", "SettingsPage", {Size=UDim2.new(1,0,1,0), Visible=false, BackgroundTransparency=1, BorderSizePixel=0})
    add(81, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,2), HorizontalFlex=Enum.UIFlexAlignment.Fill})
    add(81, "ScrollingFrame", "LeftColumn", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollBarThickness=0, ScrollBarImageColor3=Color3.fromHex('b52037')})
    add(83, "UIPadding", "UIPadding", {PaddingTop=UDim.new(0,6), PaddingBottom=UDim.new(0,6), PaddingLeft=UDim.new(0,3), PaddingRight=UDim.new(0,3)})
    add(83, "UIListLayout", "UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,8)})
    add(83, "Frame", "Configuration", {Size=UDim2.new(1,0,0,35), AutomaticSize=Enum.AutomaticSize.Y, BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(86, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(86, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(86, "Frame", "Header", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(89, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(89, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(89, "TextLabel", "Text", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Configuration"})
    add(92, "UIStroke", "UIStroke", {})
    add(86, "ScrollingFrame", "Content", {Position=UDim2.new(0,4,0,30), Size=UDim2.new(1,-10,0,138), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=0, ElasticBehavior=Enum.ElasticBehavior.Never})
    add(94, "UIListLayout", "ContentLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,4)})
    add(94, "UIPadding", "ContentPadding", {PaddingBottom=UDim.new(0,4)})
    add(94, "Frame", "Configs", {Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, BorderSizePixel=0})
    add(97, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-1), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextYAlignment=Enum.TextYAlignment.Top, Text="Configs"})
    add(98, "UIStroke", "UIStroke", {})
    add(97, "TextButton", "RealDropdown", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,-2), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(100, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(100, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(100, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(100, "TextLabel", "Value", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-24,0,16), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="....."})
    add(104, "UIStroke", "UIStroke", {})
    add(100, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(106, "UIStroke", "UIStroke", {})
    add(94, "Frame", "Config Name:", {Size=UDim2.new(1,0,0,38), BackgroundTransparency=1, BorderSizePixel=0})
    add(108, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-2), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Config Name:"})
    add(109, "UIStroke", "UIStroke", {})
    add(108, "Frame", "Background", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,0), Size=UDim2.new(1,-4,0,22), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, ClipsDescendants=true, Active=true, Selectable=true})
    add(111, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(111, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(111, "TextBox", "Input", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), BackgroundTransparency=1, BorderSizePixel=0, Active=false, Selectable=false, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787')})
    add(114, "UIStroke", "UIStroke", {})
    add(94, "Frame", "Save", {Size=UDim2.new(1,0,0,46), BackgroundTransparency=1, BorderSizePixel=0})
    add(116, "UIGridLayout", "UIGridLayout", {SortOrder=Enum.SortOrder.LayoutOrder, CellPadding=UDim2.new(0,4,0,4), CellSize=UDim2.new(0.5,-2,0,22)})
    add(116, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(118, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(119, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(119, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(119, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(119, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Save"})
    add(123, "UIStroke", "UIStroke", {})
    add(116, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(125, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(126, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(126, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(126, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(126, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Load"})
    add(130, "UIStroke", "UIStroke", {})
    add(116, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(132, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(133, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(133, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(133, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(133, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Delete"})
    add(137, "UIStroke", "UIStroke", {})
    add(116, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(139, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(140, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(140, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(140, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(140, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Refresh"})
    add(144, "UIStroke", "UIStroke", {})
    add(86, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(86, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(147, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.400000006,Color3.fromHex('fcfcfc')),ColorSequenceKeypoint.new(0.449999988,Color3.fromHex('f3f3f3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dedede')),ColorSequenceKeypoint.new(0.550000012,Color3.fromHex('c8c8c8')),ColorSequenceKeypoint.new(0.600000024,Color3.fromHex('bababa')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(86, "UIPadding", "UIPadding", {PaddingBottom=UDim.new(0,6)})
    add(83, "Frame", "Script", {Size=UDim2.new(1,0,0,35), AutomaticSize=Enum.AutomaticSize.Y, BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(150, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(150, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(150, "Frame", "Header", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(153, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(153, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(153, "TextLabel", "Text", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Script"})
    add(156, "UIStroke", "UIStroke", {})
    add(150, "ScrollingFrame", "Content", {Position=UDim2.new(0,4,0,30), Size=UDim2.new(1,-10,0,24), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=0, ElasticBehavior=Enum.ElasticBehavior.Never})
    add(158, "UIListLayout", "ContentLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,4)})
    add(158, "UIPadding", "ContentPadding", {PaddingBottom=UDim.new(0,4)})
    add(158, "Frame", "Unload", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(161, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(162, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(162, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(162, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(162, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Unload"})
    add(166, "UIStroke", "UIStroke", {})
    add(150, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(150, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(169, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.400000006,Color3.fromHex('fcfcfc')),ColorSequenceKeypoint.new(0.449999988,Color3.fromHex('f3f3f3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dedede')),ColorSequenceKeypoint.new(0.550000012,Color3.fromHex('c8c8c8')),ColorSequenceKeypoint.new(0.600000024,Color3.fromHex('bababa')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(150, "UIPadding", "UIPadding", {PaddingBottom=UDim.new(0,6)})
    add(83, "Frame", "Menu", {Size=UDim2.new(1,0,0,35), AutomaticSize=Enum.AutomaticSize.Y, BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(172, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(172, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(172, "Frame", "Header", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(175, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(175, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(175, "TextLabel", "Text", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Menu"})
    add(178, "UIStroke", "UIStroke", {})
    add(172, "ScrollingFrame", "Content", {Position=UDim2.new(0,4,0,30), Size=UDim2.new(1,-10,0,188), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=0, ElasticBehavior=Enum.ElasticBehavior.Never})
    add(180, "UIListLayout", "ContentLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,4)})
    add(180, "UIPadding", "ContentPadding", {PaddingBottom=UDim.new(0,4)})
    add(180, "Frame", "Menu Bind", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(183, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Menu Bind"})
    add(184, "UIStroke", "UIStroke", {})
    add(183, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(186, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(186, "TextButton", "KeyButton", {Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=12, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Right, Text="[RightShift]", AutoButtonColor=false})
    add(188, "UIStroke", "UIStroke", {})
    add(188, "UIPadding", "UIPadding", {PaddingRight=UDim.new(0,-1)})
    add(180, "Frame", "Easing Style", {Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, BorderSizePixel=0})
    add(191, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-1), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextYAlignment=Enum.TextYAlignment.Top, Text="Easing Style"})
    add(192, "UIStroke", "UIStroke", {})
    add(191, "TextButton", "RealDropdown", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,-2), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(194, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(194, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(194, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(194, "TextLabel", "Value", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-24,0,16), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Exponential"})
    add(198, "UIStroke", "UIStroke", {})
    add(194, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(200, "UIStroke", "UIStroke", {})
    add(180, "Frame", "Easing Direction", {Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, BorderSizePixel=0})
    add(202, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-1), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextYAlignment=Enum.TextYAlignment.Top, Text="Easing Direction"})
    add(203, "UIStroke", "UIStroke", {})
    add(202, "TextButton", "RealDropdown", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,-2), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(205, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(205, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(205, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(205, "TextLabel", "Value", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-24,0,16), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Out"})
    add(209, "UIStroke", "UIStroke", {})
    add(205, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(211, "UIStroke", "UIStroke", {})
    add(180, "Frame", "Tweening Speed", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=1, BorderSizePixel=0})
    add(213, "Frame", "SliderShadow", {Position=UDim2.new(0,1,0,21), Size=UDim2.new(1,0,0,10), ZIndex=0, BackgroundColor3=Color3.fromHex('000000'), BackgroundTransparency=0.600000024, BorderSizePixel=0})
    add(213, "TextButton", "RealSlider", {Position=UDim2.new(0,0,0,20), Size=UDim2.new(1,0,0,10), BackgroundColor3=Color3.fromHex('181818'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(215, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('cdcdcd'))}), Rotation=90})
    add(215, "Frame", "Accent", {Size=UDim2.new(0.300000012,0,1,0), BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(217, "UIGradient", "AccentGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.430374235,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.4442994,Color3.fromHex('fbfbfb')),ColorSequenceKeypoint.new(0.458224535,Color3.fromHex('f5f5f5')),ColorSequenceKeypoint.new(0.4721497,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(0.486074835,Color3.fromHex('e3e3e3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('d9d9d9')),ColorSequenceKeypoint.new(0.513925135,Color3.fromHex('cfcfcf')),ColorSequenceKeypoint.new(0.52785033,Color3.fromHex('c6c6c6')),ColorSequenceKeypoint.new(0.541775465,Color3.fromHex('bebebe')),ColorSequenceKeypoint.new(0.5557006,Color3.fromHex('b7b7b7')),ColorSequenceKeypoint.new(0.569625735,Color3.fromHex('b2b2b2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b2b2b2'))})})
    add(213, "TextBox", "Value", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-2,0,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Right, Text="0.3", ClearTextOnFocus=false})
    add(219, "UIStroke", "UIStroke", {})
    add(213, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Tweening Speed"})
    add(221, "UIStroke", "UIStroke", {})
    add(180, "Frame", "Menu Name", {Size=UDim2.new(1,0,0,38), BackgroundTransparency=1, BorderSizePixel=0})
    add(223, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-2), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Menu Name"})
    add(224, "UIStroke", "UIStroke", {})
    add(223, "Frame", "Background", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,0), Size=UDim2.new(1,-4,0,22), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, ClipsDescendants=true, Active=true, Selectable=true})
    add(226, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(226, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(226, "TextBox", "Input", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), BackgroundTransparency=1, BorderSizePixel=0, Active=false, Selectable=false, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787')})
    add(229, "UIStroke", "UIStroke", {})
    add(172, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(172, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(232, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.400000006,Color3.fromHex('fcfcfc')),ColorSequenceKeypoint.new(0.449999988,Color3.fromHex('f3f3f3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dedede')),ColorSequenceKeypoint.new(0.550000012,Color3.fromHex('c8c8c8')),ColorSequenceKeypoint.new(0.600000024,Color3.fromHex('bababa')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(172, "UIPadding", "UIPadding", {PaddingBottom=UDim.new(0,6)})
    add(81, "ScrollingFrame", "RightColumn", {Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollBarThickness=0, ScrollBarImageColor3=Color3.fromHex('b52037')})
    add(235, "UIPadding", "UIPadding", {PaddingTop=UDim.new(0,6), PaddingBottom=UDim.new(0,6), PaddingLeft=UDim.new(0,3), PaddingRight=UDim.new(0,3)})
    add(235, "UIListLayout", "UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,8)})
    add(235, "Frame", "HUD", {Size=UDim2.new(1,0,0,35), AutomaticSize=Enum.AutomaticSize.Y, BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(238, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(238, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(238, "Frame", "Header", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(241, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(241, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(241, "TextLabel", "Text", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="HUD"})
    add(244, "UIStroke", "UIStroke", {})
    add(238, "ScrollingFrame", "Content", {Position=UDim2.new(0,4,0,30), Size=UDim2.new(1,-10,0,124), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=0, ElasticBehavior=Enum.ElasticBehavior.Never})
    add(246, "UIListLayout", "ContentLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,4)})
    add(246, "UIPadding", "ContentPadding", {PaddingBottom=UDim.new(0,4)})
    add(246, "TextButton", "Watermark", {Size=UDim2.new(1,0,0,18), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(249, "Frame", "Indicator", {Position=UDim2.new(0,2,0,4), Size=UDim2.new(0,10,0,10), BackgroundColor3=Color3.fromHex('151515'), BorderSizePixel=0})
    add(250, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(250, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(250, "Frame", "Inline", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(253, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('d7d7d7')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(249, "TextLabel", "Text", {Position=UDim2.new(0,20,0,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Watermark"})
    add(255, "UIStroke", "UIStroke", {})
    add(249, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-1,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(257, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(246, "Frame", "Options", {Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, BorderSizePixel=0})
    add(259, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-1), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextYAlignment=Enum.TextYAlignment.Top, Text="Options"})
    add(260, "UIStroke", "UIStroke", {})
    add(259, "TextButton", "RealDropdown", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,-2), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(262, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(262, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(262, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(262, "TextLabel", "Value", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-24,0,16), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Game, Fps, Ping"})
    add(266, "UIStroke", "UIStroke", {})
    add(262, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(268, "UIStroke", "UIStroke", {})
    add(246, "Frame", "Refresh Rate", {Size=UDim2.new(1,0,0,30), BackgroundTransparency=1, BorderSizePixel=0})
    add(270, "Frame", "SliderShadow", {Position=UDim2.new(0,1,0,21), Size=UDim2.new(1,0,0,10), ZIndex=0, BackgroundColor3=Color3.fromHex('000000'), BackgroundTransparency=0.600000024, BorderSizePixel=0})
    add(270, "TextButton", "RealSlider", {Position=UDim2.new(0,0,0,20), Size=UDim2.new(1,0,0,10), BackgroundColor3=Color3.fromHex('181818'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(272, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('cdcdcd'))}), Rotation=90})
    add(272, "Frame", "Accent", {Size=UDim2.new(0.0256410241,0,1,0), BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(274, "UIGradient", "AccentGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.00999999978,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.108000003,Color3.fromHex('fbfbfb')),ColorSequenceKeypoint.new(0.206,Color3.fromHex('f5f5f5')),ColorSequenceKeypoint.new(0.30399999,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(0.40200001,Color3.fromHex('e3e3e3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('d9d9d9')),ColorSequenceKeypoint.new(0.59799999,Color3.fromHex('cfcfcf')),ColorSequenceKeypoint.new(0.69599998,Color3.fromHex('c6c6c6')),ColorSequenceKeypoint.new(0.79400003,Color3.fromHex('bebebe')),ColorSequenceKeypoint.new(0.89200002,Color3.fromHex('b7b7b7')),ColorSequenceKeypoint.new(0.99000001,Color3.fromHex('b2b2b2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b2b2b2'))})})
    add(270, "TextBox", "Value", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-2,0,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Right, Text="0.1s", ClearTextOnFocus=false})
    add(276, "UIStroke", "UIStroke", {})
    add(270, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Refresh Rate"})
    add(278, "UIStroke", "UIStroke", {})
    add(246, "TextButton", "Keybind List", {Size=UDim2.new(1,0,0,18), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(280, "Frame", "Indicator", {Position=UDim2.new(0,2,0,4), Size=UDim2.new(0,10,0,10), BackgroundColor3=Color3.fromHex('151515'), BorderSizePixel=0})
    add(281, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(281, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(281, "Frame", "Inline", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(284, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('d7d7d7')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(280, "TextLabel", "Text", {Position=UDim2.new(0,20,0,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Keybind List"})
    add(286, "UIStroke", "UIStroke", {})
    add(280, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,-1,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(288, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(238, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(238, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(291, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.400000006,Color3.fromHex('fcfcfc')),ColorSequenceKeypoint.new(0.449999988,Color3.fromHex('f3f3f3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dedede')),ColorSequenceKeypoint.new(0.550000012,Color3.fromHex('c8c8c8')),ColorSequenceKeypoint.new(0.600000024,Color3.fromHex('bababa')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(238, "UIPadding", "UIPadding", {PaddingBottom=UDim.new(0,6)})
    add(235, "Frame", "Theming", {Size=UDim2.new(1,0,0,35), AutomaticSize=Enum.AutomaticSize.Y, BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(294, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(294, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(294, "Frame", "Header", {Size=UDim2.new(1,0,0,25), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(297, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(297, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(297, "TextLabel", "Text", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Theming"})
    add(300, "UIStroke", "UIStroke", {})
    add(294, "ScrollingFrame", "Content", {Position=UDim2.new(0,4,0,30), Size=UDim2.new(1,-10,0,240), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=3, ElasticBehavior=Enum.ElasticBehavior.Never})
    add(302, "UIListLayout", "ContentLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,4)})
    add(302, "UIPadding", "ContentPadding", {PaddingBottom=UDim.new(0,4)})
    add(302, "Frame", "Save", {Size=UDim2.new(1,0,0,46), BackgroundTransparency=1, BorderSizePixel=0})
    add(305, "UIGridLayout", "UIGridLayout", {SortOrder=Enum.SortOrder.LayoutOrder, CellPadding=UDim2.new(0,4,0,4), CellSize=UDim2.new(0.5,-2,0,22)})
    add(305, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(307, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(308, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(308, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(308, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(308, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Save"})
    add(312, "UIStroke", "UIStroke", {})
    add(305, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(314, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(315, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(315, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(315, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(315, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Load"})
    add(319, "UIStroke", "UIStroke", {})
    add(305, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(321, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(322, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(322, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(322, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(322, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Delete"})
    add(326, "UIStroke", "UIStroke", {})
    add(305, "Frame", "Button", {Size=UDim2.new(1,0,0,20), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, Active=true, Selectable=true})
    add(328, "TextButton", "RealButton", {Position=UDim2.new(0,2,0,0), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(329, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(329, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(329, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(329, "TextLabel", "Text", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Refresh"})
    add(333, "UIStroke", "UIStroke", {})
    add(302, "Frame", "Theme Name:", {Size=UDim2.new(1,0,0,38), BackgroundTransparency=1, BorderSizePixel=0})
    add(335, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-2), Size=UDim2.new(0,0,0,16), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="Theme Name:"})
    add(336, "UIStroke", "UIStroke", {})
    add(335, "Frame", "Background", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,0), Size=UDim2.new(1,-4,0,22), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, ClipsDescendants=true, Active=true, Selectable=true})
    add(338, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(338, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(338, "TextBox", "Input", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), BackgroundTransparency=1, BorderSizePixel=0, Active=false, Selectable=false, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Theme name here..."})
    add(341, "UIStroke", "UIStroke", {})
    add(302, "Frame", "Slider Track", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(343, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Slider Track"})
    add(344, "UIStroke", "UIStroke", {})
    add(343, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(346, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(346, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('181818'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(348, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(348, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(348, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Element", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(352, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Element"})
    add(353, "UIStroke", "UIStroke", {})
    add(352, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(355, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(355, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(357, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(357, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(357, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Section Box", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(361, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Section Box"})
    add(362, "UIStroke", "UIStroke", {})
    add(361, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(364, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(364, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(366, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(366, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(366, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Text", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(370, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Text"})
    add(371, "UIStroke", "UIStroke", {})
    add(370, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(373, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(373, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('c8c8c8'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(375, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(375, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(375, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Hovered Element", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(379, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Hovered Element"})
    add(380, "UIStroke", "UIStroke", {})
    add(379, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(382, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(382, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(384, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(384, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(384, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Inline", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(388, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Inline"})
    add(389, "UIStroke", "UIStroke", {})
    add(388, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(391, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(391, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(393, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(393, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(393, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Accent", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(397, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Accent"})
    add(398, "UIStroke", "UIStroke", {})
    add(397, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(400, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(400, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(402, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(402, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(402, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Outline 1", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(406, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Outline 1"})
    add(407, "UIStroke", "UIStroke", {})
    add(406, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(409, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(409, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(411, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(411, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(411, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Outline 3", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(415, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Outline 3"})
    add(416, "UIStroke", "UIStroke", {})
    add(415, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(418, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(418, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('0f0f0f'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(420, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(420, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(420, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Inactive Text", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(424, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Inactive Text"})
    add(425, "UIStroke", "UIStroke", {})
    add(424, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(427, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(427, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('878787'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(429, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(429, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(429, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Outline 2", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(433, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Outline 2"})
    add(434, "UIStroke", "UIStroke", {})
    add(433, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(436, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(436, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('1e1e1e'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(438, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(438, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(438, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Background", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(442, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Background"})
    add(443, "UIStroke", "UIStroke", {})
    add(442, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(445, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(445, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('171717'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(447, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(447, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(447, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Content", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(451, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Content"})
    add(452, "UIStroke", "UIStroke", {})
    add(451, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(454, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(454, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('151515'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(456, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(456, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(456, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Outline 4", {Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0})
    add(460, "TextLabel", "Text", {Position=UDim2.new(0,1,0,0), Size=UDim2.new(1,-2,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextWrapped=true, TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Top, Text="Outline 4"})
    add(461, "UIStroke", "UIStroke", {})
    add(460, "Frame", "SubElements", {AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,0), Size=UDim2.new(0,0,1,0), BackgroundTransparency=1, BorderSizePixel=0})
    add(463, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, HorizontalAlignment=Enum.HorizontalAlignment.Right, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,6)})
    add(463, "TextButton", "ColorpickerButton", {Size=UDim2.new(0,26,0,11), BackgroundColor3=Color3.fromHex('0a0a0a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(465, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('919191'))}), Rotation=45})
    add(465, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(465, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(302, "Frame", "Preset", {Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, BorderSizePixel=0})
    add(469, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-1), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextYAlignment=Enum.TextYAlignment.Top, Text="Preset"})
    add(470, "UIStroke", "UIStroke", {})
    add(469, "TextButton", "RealDropdown", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,-2), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(472, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(472, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(472, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(472, "TextLabel", "Value", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-24,0,16), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="LarpSense"})
    add(476, "UIStroke", "UIStroke", {})
    add(472, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(478, "UIStroke", "UIStroke", {})
    add(302, "Frame", "Themes", {Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, BorderSizePixel=0})
    add(480, "TextLabel", "Text", {Position=UDim2.new(0,1,0,-1), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextYAlignment=Enum.TextYAlignment.Top, Text="Themes"})
    add(481, "UIStroke", "UIStroke", {})
    add(480, "TextButton", "RealDropdown", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,2,1,-2), Size=UDim2.new(1,-4,0,20), BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('000000'), Text="", AutoButtonColor=false})
    add(483, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(483, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(483, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('ececec')),ColorSequenceKeypoint.new(1,Color3.fromHex('d0d0d0'))}), Rotation=90})
    add(483, "TextLabel", "Value", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-24,0,16), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="....."})
    add(487, "UIStroke", "UIStroke", {})
    add(483, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(489, "UIStroke", "UIStroke", {})
    add(294, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(294, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(492, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.400000006,Color3.fromHex('fcfcfc')),ColorSequenceKeypoint.new(0.449999988,Color3.fromHex('f3f3f3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dedede')),ColorSequenceKeypoint.new(0.550000012,Color3.fromHex('c8c8c8')),ColorSequenceKeypoint.new(0.600000024,Color3.fromHex('bababa')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(294, "UIPadding", "UIPadding", {PaddingBottom=UDim.new(0,6)})
    add(76, "Frame", "PlayersPage", {AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromHex('171717'), BackgroundTransparency=1, BorderSizePixel=0})
    add(495, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), Enabled=false, LineJoinMode=Enum.LineJoinMode.Miter})
    add(495, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), Enabled=false, LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(495, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('1e1e1e'), Enabled=false, LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,2)})
    add(495, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0a0a0a'), Enabled=false, LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,3)})
    add(495, "Frame", "AccentLine", {Size=UDim2.new(1,0,0,1), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(495, "Frame", "TitleBand", {Size=UDim2.new(1,0,0,30), Visible=false, BackgroundColor3=Color3.fromHex('181818'), BorderSizePixel=0})
    add(501, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b6b6b6'))}), Rotation=90})
    add(501, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), ZIndex=2, BackgroundColor3=Color3.fromHex('0f0f0f'), BorderSizePixel=0})
    add(495, "TextLabel", "ActualTitle", {Position=UDim2.new(0,8,0,9), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, Visible=false, ZIndex=2, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('b52037'), TextXAlignment=Enum.TextXAlignment.Left, Text="Players"})
    add(504, "UIStroke", "UIStroke", {})
    add(495, "TextButton", "TextButton", {Size=UDim2.new(0,2,1,0), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Position=UDim2.new(1,-2,0,0), Size=UDim2.new(0,2,1,0), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Size=UDim2.new(1,0,0,2), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Position=UDim2.new(0,0,1,-2), Size=UDim2.new(1,0,0,2), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Size=UDim2.new(0,6,0,6), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Position=UDim2.new(1,-6,0,0), Size=UDim2.new(0,6,0,6), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Position=UDim2.new(0,0,1,-6), Size=UDim2.new(0,6,0,6), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "TextButton", "TextButton", {Position=UDim2.new(1,-6,1,-6), Size=UDim2.new(0,6,0,6), Visible=false, ZIndex=99999, BackgroundColor3=Color3.fromHex('b52037'), BackgroundTransparency=1, BorderSizePixel=0, Text="", AutoButtonColor=false})
    add(495, "Frame", "PlayerBox", {Position=UDim2.new(0,4,0,5), Size=UDim2.new(1,-8,1,-161), BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(514, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(514, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(514, "Frame", "Frame", {Size=UDim2.new(1,0,0,25), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(517, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(517, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), ZIndex=3, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(517, "TextLabel", "TextLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(1,-14,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Player"})
    add(520, "UIStroke", "UIStroke", {})
    add(514, "TextButton", "SearchBackground", {Position=UDim2.new(0,6,0,31), Size=UDim2.new(1,-12,0,20), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(522, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(522, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(522, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(522, "TextBox", "Search", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,6,0.5,0), Size=UDim2.new(1,-12,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextXAlignment=Enum.TextXAlignment.Left, Text="", ClearTextOnFocus=false, PlaceholderColor3=Color3.fromHex('878787'), PlaceholderText="Search..."})
    add(514, "Frame", "Columns", {Position=UDim2.new(0,6,0,55), Size=UDim2.new(1,-12,0,18), BackgroundTransparency=1, BorderSizePixel=0})
    add(527, "TextLabel", "TextLabel", {Position=UDim2.new(0,2,0,1), Size=UDim2.new(0.449999988,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Player"})
    add(528, "UIStroke", "UIStroke", {})
    add(527, "TextLabel", "TextLabel", {Position=UDim2.new(0.449999988,0,0,1), Size=UDim2.new(0.270000011,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Team"})
    add(530, "UIStroke", "UIStroke", {})
    add(527, "TextLabel", "TextLabel", {Position=UDim2.new(0.720000029,0,0,1), Size=UDim2.new(0.280000001,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Priority"})
    add(532, "UIStroke", "UIStroke", {})
    add(527, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(514, "ScrollingFrame", "List", {Position=UDim2.new(0,6,0,75), Size=UDim2.new(1,-13,1,-80), BackgroundTransparency=1, BorderSizePixel=0, Active=true, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=0, ElasticBehavior=Enum.ElasticBehavior.Never})
    add(535, "UIListLayout", "UIListLayout", {SortOrder=Enum.SortOrder.LayoutOrder, Padding=UDim.new(0,1)})
    add(535, "TextButton", "SamplePlayer", {Size=UDim2.new(1,0,0,18), BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(537, "TextLabel", "TextLabel", {Position=UDim2.new(0,2,0,1), Size=UDim2.new(0.449999988,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="SamplePlayer"})
    add(538, "UIStroke", "UIStroke", {})
    add(537, "TextLabel", "TextLabel", {Position=UDim2.new(0.449999988,0,0,1), Size=UDim2.new(0.270000011,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="None"})
    add(540, "UIStroke", "UIStroke", {})
    add(537, "TextLabel", "TextLabel", {Position=UDim2.new(0.720000029,0,0,1), Size=UDim2.new(0.280000001,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Neutral"})
    add(542, "UIStroke", "UIStroke", {})
    add(535, "TextButton", "DemoUser", {Size=UDim2.new(1,0,0,18), BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(544, "TextLabel", "TextLabel", {Position=UDim2.new(0,2,0,1), Size=UDim2.new(0.449999988,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="DemoUser"})
    add(545, "UIStroke", "UIStroke", {})
    add(544, "TextLabel", "TextLabel", {Position=UDim2.new(0.449999988,0,0,1), Size=UDim2.new(0.270000011,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="None"})
    add(547, "UIStroke", "UIStroke", {})
    add(544, "TextLabel", "TextLabel", {Position=UDim2.new(0.720000029,0,0,1), Size=UDim2.new(0.280000001,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Neutral"})
    add(549, "UIStroke", "UIStroke", {})
    add(535, "TextButton", "Guest", {Size=UDim2.new(1,0,0,18), BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(551, "TextLabel", "TextLabel", {Position=UDim2.new(0,2,0,1), Size=UDim2.new(0.449999988,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Guest"})
    add(552, "UIStroke", "UIStroke", {})
    add(551, "TextLabel", "TextLabel", {Position=UDim2.new(0.449999988,0,0,1), Size=UDim2.new(0.270000011,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="None"})
    add(554, "UIStroke", "UIStroke", {})
    add(551, "TextLabel", "TextLabel", {Position=UDim2.new(0.720000029,0,0,1), Size=UDim2.new(0.280000001,-4,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Neutral"})
    add(556, "UIStroke", "UIStroke", {})
    add(514, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=3, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(514, "Frame", "Frame", {Size=UDim2.new(0,2,0,0), Visible=false, ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(559, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.400000006,Color3.fromHex('fcfcfc')),ColorSequenceKeypoint.new(0.449999988,Color3.fromHex('f3f3f3')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dedede')),ColorSequenceKeypoint.new(0.550000012,Color3.fromHex('c8c8c8')),ColorSequenceKeypoint.new(0.600000024,Color3.fromHex('bababa')),ColorSequenceKeypoint.new(1,Color3.fromHex('b4b4b4'))}), Rotation=90})
    add(495, "Frame", "SettingsBox", {Position=UDim2.new(0,4,1,-147), Size=UDim2.new(1,-8,0,142), BackgroundColor3=Color3.fromHex('121212'), BorderSizePixel=0, ClipsDescendants=true})
    add(561, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(561, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(561, "Frame", "Frame", {Size=UDim2.new(1,0,0,25), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(564, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(564, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), ZIndex=3, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(564, "TextLabel", "TextLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(1,-14,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Settings"})
    add(567, "UIStroke", "UIStroke", {})
    add(561, "ImageLabel", "Avatar", {Position=UDim2.new(0,8,0,33), Size=UDim2.new(0,64,0,64), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(569, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(561, "TextLabel", "NameLabel", {Position=UDim2.new(0,80,0,33), Size=UDim2.new(0.5,-80,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Name: --"})
    add(571, "UIStroke", "UIStroke", {})
    add(561, "TextLabel", "PriorityLabel", {Position=UDim2.new(0,80,0,51), Size=UDim2.new(0.5,-80,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Priority: --"})
    add(573, "UIStroke", "UIStroke", {})
    add(561, "TextLabel", "TeamLabel", {Position=UDim2.new(0,80,0,69), Size=UDim2.new(0.5,-80,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Team: --"})
    add(575, "UIStroke", "UIStroke", {})
    add(561, "TextLabel", "UserIdLabel", {Position=UDim2.new(0,80,0,87), Size=UDim2.new(0.5,-80,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="UserId: --"})
    add(577, "UIStroke", "UIStroke", {})
    add(561, "TextLabel", "TextLabel", {Position=UDim2.new(0.550000012,0,0,33), Size=UDim2.new(0.449999988,-10,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('878787'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="priority"})
    add(579, "UIStroke", "UIStroke", {})
    add(561, "TextButton", "PriorityDropdown", {Position=UDim2.new(0.550000012,0,0,51), Size=UDim2.new(0.449999988,-10,0,20), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(581, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(581, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(581, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(581, "TextLabel", "PriorityText", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,7,0.5,0), Size=UDim2.new(1,-22,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Neutral"})
    add(585, "UIStroke", "UIStroke", {})
    add(581, "TextLabel", "Arrow", {AnchorPoint=Vector2.new(1,0.5), Position=UDim2.new(1,-7,0.5,0), Size=UDim2.new(0,0,0,14), AutomaticSize=Enum.AutomaticSize.X, ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="▼"})
    add(561, "TextButton", "Teleport", {Position=UDim2.new(0.550000012,0,0,79), Size=UDim2.new(0.449999988,-10,0,20), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(588, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(588, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(588, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(588, "TextLabel", "TextLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,0,0.5,0), Size=UDim2.new(1,0,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, Text="Teleport"})
    add(592, "UIStroke", "UIStroke", {})
    add(561, "TextButton", "Print", {Position=UDim2.new(0.550000012,0,0,107), Size=UDim2.new(0.449999988,-10,0,20), ZIndex=2, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, ClipsDescendants=true, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, Text="", AutoButtonColor=false})
    add(594, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(594, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(594, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(594, "TextLabel", "TextLabel", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,0,0.5,0), Size=UDim2.new(1,0,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, Text="Print Priorities"})
    add(598, "UIStroke", "UIStroke", {})
    add(45, "Frame", "Title", {Position=UDim2.new(0,0,0,1), Size=UDim2.new(1,0,0,29), ZIndex=2, BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0})
    add(600, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), ZIndex=3, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0})
    add(600, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('e2e2e2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(600, "Frame", "Icon", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,9,0.5,0), Size=UDim2.new(0,16,0,16), ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0}, {["Logo"]="LarpSense"})
    add(603, "Frame", "Stem", {Position=UDim2.new(0,3,0,1), Size=UDim2.new(0,3,0,10), ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(604, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(603, "Frame", "Foot", {Position=UDim2.new(0,3,0,11), Size=UDim2.new(0,11,0,3), ZIndex=4, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(606, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(600, "Frame", "ActualTitle", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,30,0.5,0), Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0})
    add(608, "UIListLayout", "UIListLayout", {FillDirection=Enum.FillDirection.Horizontal, VerticalAlignment=Enum.VerticalAlignment.Center, SortOrder=Enum.SortOrder.LayoutOrder})
    add(608, "TextLabel", "TextLabel", {Size=UDim2.new(0,0,0,18), AutomaticSize=Enum.AutomaticSize.X, LayoutOrder=1, ZIndex=3, BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), RichText=true, Text="LarpSense"})
    add(610, "UIStroke", "UIStroke", {})
    add(1, "Folder", "HUD", {})
    add(612, "Frame", "Watermark", {AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,62), Size=UDim2.new(0,343,0,30), ZIndex=50, BackgroundColor3=Color3.fromHex('171717'), BorderSizePixel=0}, {["Theme"]="Background"})
    add(613, "UIStroke", "Border1", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter}, {["Theme"]="Outline 1"})
    add(613, "UIStroke", "Border2", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)}, {["Theme"]="Outline 3"})
    add(613, "UIStroke", "Border3", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('1e1e1e'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,2)}, {["Theme"]="Outline 2"})
    add(613, "UIStroke", "Border4", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0a0a0a'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,3)}, {["Theme"]="Outline 4"})
    add(613, "Frame", "AccentLine", {Size=UDim2.new(1,0,0,1), ZIndex=52, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(618, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(613, "TextLabel", "Brand", {Position=UDim2.new(0,31,0,6), Size=UDim2.new(0,132,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('b52037'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="LarpSense"}, {["Theme"]="Accent"})
    add(620, "UIStroke", "UIStroke", {})
    add(620, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(613, "TextLabel", "Stats", {Position=UDim2.new(0,106,0,6), Size=UDim2.new(0,320,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Place1 | 60 fps | 18 ms"}, {["Theme"]="Text"})
    add(623, "UIStroke", "UIStroke", {})
    add(613, "Frame", "TitleBand", {Position=UDim2.new(0,0,0,1), Size=UDim2.new(1,0,0,29), ZIndex=51, BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0}, {["Theme"]="Inline"})
    add(625, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), ZIndex=52, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0}, {["Theme"]="Outline 1"})
    add(625, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('e2e2e2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(625, "Frame", "Icon", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,9,0.5,0), Size=UDim2.new(0,16,0,16), ZIndex=52, BackgroundTransparency=1, BorderSizePixel=0}, {["Logo"]="LarpSense"})
    add(628, "Frame", "Stem", {Position=UDim2.new(0,3,0,1), Size=UDim2.new(0,3,0,10), ZIndex=53, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(629, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(628, "Frame", "Foot", {Position=UDim2.new(0,3,0,11), Size=UDim2.new(0,11,0,3), ZIndex=53, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(631, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(613, "Frame", "DragArea", {Size=UDim2.new(1,0,1,0), ZIndex=58, BackgroundTransparency=1, Active=true})
    add(613, "Frame", "Separator", {Position=UDim2.new(0,97,0,8), Size=UDim2.new(0,1,0,15), ZIndex=52, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0}, {["Theme"]="Outline 1"})
    add(612, "Frame", "Keybinds", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,20,0.5,0), Size=UDim2.new(0,208,0,62), ZIndex=50, BackgroundColor3=Color3.fromHex('171717'), BorderSizePixel=0}, {["Theme"]="Background"})
    add(635, "UIStroke", "Border1", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter}, {["Theme"]="Outline 1"})
    add(635, "UIStroke", "Border2", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)}, {["Theme"]="Outline 3"})
    add(635, "UIStroke", "Border3", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('1e1e1e'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,2)}, {["Theme"]="Outline 2"})
    add(635, "UIStroke", "Border4", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0a0a0a'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,3)}, {["Theme"]="Outline 4"})
    add(635, "Frame", "AccentLine", {Size=UDim2.new(1,0,0,1), ZIndex=52, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(640, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(635, "TextLabel", "Heading", {Position=UDim2.new(0,31,0,6), Size=UDim2.new(0,51,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('b52037'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Keybind"}, {["Theme"]="Accent"})
    add(642, "UIStroke", "UIStroke", {})
    add(642, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(635, "TextLabel", "Suffix", {Position=UDim2.new(0,81,0,6), Size=UDim2.new(0,50,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text=" List"}, {["Theme"]="Text"})
    add(645, "UIStroke", "UIStroke", {})
    add(635, "TextLabel", "Action", {Position=UDim2.new(0,11,0,35), Size=UDim2.new(0,82,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Toggle menu"}, {["Theme"]="Text"})
    add(647, "UIStroke", "UIStroke", {})
    add(635, "TextLabel", "KeyName", {Position=UDim2.new(0,94,0,35), Size=UDim2.new(0,103,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('b52037'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Right, Text="Right Shift"}, {["Theme"]="Accent"})
    add(649, "UIStroke", "UIStroke", {})
    add(649, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(635, "Frame", "TitleBand", {Position=UDim2.new(0,0,0,1), Size=UDim2.new(1,0,0,29), ZIndex=51, BackgroundColor3=Color3.fromHex('161616'), BorderSizePixel=0}, {["Theme"]="Inline"})
    add(652, "Frame", "Frame", {AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,0), Size=UDim2.new(1,0,0,1), ZIndex=52, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0}, {["Theme"]="Outline 1"})
    add(652, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('e2e2e2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(652, "Frame", "Icon", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,9,0.5,0), Size=UDim2.new(0,16,0,16), ZIndex=52, BackgroundTransparency=1, BorderSizePixel=0}, {["Logo"]="LarpSense"})
    add(655, "Frame", "Stem", {Position=UDim2.new(0,3,0,1), Size=UDim2.new(0,3,0,10), ZIndex=53, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(656, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(655, "Frame", "Foot", {Position=UDim2.new(0,3,0,11), Size=UDim2.new(0,11,0,3), ZIndex=53, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(658, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(635, "Frame", "DragArea", {Size=UDim2.new(1,0,1,0), ZIndex=58, BackgroundTransparency=1, Active=true})
    add(635, "Frame", "BindingRow", {Position=UDim2.new(0,5,0,34), Size=UDim2.new(0,198,0,23), ZIndex=51, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0}, {["Theme"]="Element"})
    add(661, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('dadada')),ColorSequenceKeypoint.new(1,Color3.fromHex('a7a7a7'))}), Rotation=90})
    add(661, "UIStroke", "UIStroke", {Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter}, {["Theme"]="Outline 1"})
    add(612, "Frame", "Notification", {AnchorPoint=Vector2.new(1,1), Position=UDim2.new(1,-18,1,-20), Size=UDim2.new(0,278,0,22), ZIndex=50, BackgroundColor3=Color3.fromHex('171717'), BorderSizePixel=0}, {["Theme"]="Background"})
    add(664, "UIStroke", "Border1", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter}, {["Theme"]="Outline 1"})
    add(664, "UIStroke", "Border2", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)}, {["Theme"]="Outline 3"})
    add(664, "Frame", "SideBar", {Size=UDim2.new(0,2,0,22), ZIndex=52, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(667, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))}), Rotation=90})
    add(664, "TextLabel", "Message", {Position=UDim2.new(0,9,0,1), Size=UDim2.new(0,261,0,20), ZIndex=54, BackgroundTransparency=1, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('c8c8c8'), TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left, Text="Menu ready • RightShift to toggle"}, {["Theme"]="Text"})
    add(669, "UIStroke", "UIStroke", {})
    add(664, "Frame", "Track", {Position=UDim2.new(0,2,0,21), Size=UDim2.new(0,276,0,1), ZIndex=52, BackgroundColor3=Color3.fromHex('232323'), BorderSizePixel=0}, {["Theme"]="Outline 1"})
    add(671, "Frame", "Remaining", {Size=UDim2.new(0,276,0,1), ZIndex=52, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0}, {["Theme"]="Accent"})
    add(672, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(1,Color3.fromHex('d2d2d2'))})})
    add(664, "TextButton", "Dismiss", {Size=UDim2.new(1,0,1,0), ZIndex=56, BackgroundTransparency=1, Text=""})
    add(1, "Frame", "ColorPicker", {Size=UDim2.new(0,246,0,262), Visible=false, ZIndex=100, BackgroundColor3=Color3.fromHex('171717'), BorderSizePixel=0, Active=true})
    add(675, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('232323'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0f0f0f'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,1)})
    add(675, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('1e1e1e'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,2)})
    add(675, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('0a0a0a'), LineJoinMode=Enum.LineJoinMode.Miter, BorderOffset=UDim.new(0,3)})
    add(675, "Frame", "Header", {Position=UDim2.new(0,0,0,1), Size=UDim2.new(0,246,0,25), ZIndex=101, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(680, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ffffff')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('e2e2e2')),ColorSequenceKeypoint.new(1,Color3.fromHex('b8b8b8'))}), Rotation=90})
    add(675, "Frame", "AccentLine", {Size=UDim2.new(0,246,0,1), ZIndex=103, BackgroundColor3=Color3.fromHex('b52037'), BorderSizePixel=0})
    add(675, "TextLabel", "Heading", {Position=UDim2.new(0,9,0,2), Size=UDim2.new(0,200,0,23), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), TextXAlignment=Enum.TextXAlignment.Left, Text="Accent"})
    add(675, "TextButton", "Close", {Position=UDim2.new(0,219,0,2), Size=UDim2.new(0,24,0,22), ZIndex=104, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="×"})
    add(675, "Frame", "Spectrum", {Position=UDim2.new(0,10,0,34), Size=UDim2.new(0,198,0,130), ZIndex=102, BackgroundColor3=Color3.fromHex('ff0000'), BorderSizePixel=0})
    add(685, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, LineJoinMode=Enum.LineJoinMode.Miter})
    add(685, "Frame", "White", {Size=UDim2.new(0,198,0,130), ZIndex=103, BackgroundColor3=Color3.fromHex('ffffff'), BorderSizePixel=0})
    add(687, "UIGradient", "UIGradient", {Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0,0),NumberSequenceKeypoint.new(1,1,0)})})
    add(685, "Frame", "Black", {Size=UDim2.new(0,198,0,130), ZIndex=104, BackgroundColor3=Color3.fromHex('000000'), BorderSizePixel=0})
    add(689, "UIGradient", "UIGradient", {Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0,0),NumberSequenceKeypoint.new(1,1,0)}), Rotation=-90})
    add(685, "Frame", "Cursor", {AnchorPoint=Vector2.new(0.5,0.5), Size=UDim2.new(0,8,0,8), ZIndex=106, BackgroundColor3=Color3.fromHex('ffffff'), BorderSizePixel=0})
    add(691, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, LineJoinMode=Enum.LineJoinMode.Miter})
    add(691, "Frame", "Fill", {Position=UDim2.new(0,1,0,1), Size=UDim2.new(0,6,0,6), ZIndex=107, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(685, "Frame", "DragArea", {Size=UDim2.new(0,198,0,130), ZIndex=108, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, Active=true})
    add(675, "Frame", "Hue", {Position=UDim2.new(0,218,0,34), Size=UDim2.new(0,18,0,130), ZIndex=102, BackgroundColor3=Color3.fromHex('ffffff'), BorderSizePixel=0})
    add(695, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, LineJoinMode=Enum.LineJoinMode.Miter})
    add(695, "UIGradient", "UIGradient", {Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromHex('ff0000')),ColorSequenceKeypoint.new(0.166666672,Color3.fromHex('ffff00')),ColorSequenceKeypoint.new(0.333333343,Color3.fromHex('00ff00')),ColorSequenceKeypoint.new(0.5,Color3.fromHex('00ffff')),ColorSequenceKeypoint.new(0.666666687,Color3.fromHex('0000ff')),ColorSequenceKeypoint.new(0.833333313,Color3.fromHex('ff00ff')),ColorSequenceKeypoint.new(1,Color3.fromHex('ff0000'))}), Rotation=90})
    add(695, "Frame", "Cursor", {AnchorPoint=Vector2.new(0,0.5), Position=UDim2.new(0,-2,0,0), Size=UDim2.new(0,22,0,2), ZIndex=106, BackgroundColor3=Color3.fromHex('ffffff'), BorderSizePixel=0})
    add(698, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, LineJoinMode=Enum.LineJoinMode.Miter})
    add(695, "Frame", "DragArea", {Size=UDim2.new(0,18,0,130), ZIndex=108, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, Active=true})
    add(675, "TextLabel", "RedLabel", {Position=UDim2.new(0,10,0,173), Size=UDim2.new(0,15,0,21), ZIndex=102, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="R"})
    add(675, "TextBox", "Red", {Position=UDim2.new(0,27,0,173), Size=UDim2.new(0,54,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="0", ClearTextOnFocus=false})
    add(702, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextLabel", "GreenLabel", {Position=UDim2.new(0,87,0,173), Size=UDim2.new(0,15,0,21), ZIndex=102, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="G"})
    add(675, "TextBox", "Green", {Position=UDim2.new(0,104,0,173), Size=UDim2.new(0,54,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="0", ClearTextOnFocus=false})
    add(705, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextLabel", "BlueLabel", {Position=UDim2.new(0,164,0,173), Size=UDim2.new(0,15,0,21), ZIndex=102, BackgroundColor3=Color3.fromHex('1a1a1a'), BackgroundTransparency=1, BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="B"})
    add(675, "TextBox", "Blue", {Position=UDim2.new(0,181,0,173), Size=UDim2.new(0,54,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="0", ClearTextOnFocus=false})
    add(708, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextBox", "Hex", {Position=UDim2.new(0,10,0,202), Size=UDim2.new(0,102,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="#B52037", ClearTextOnFocus=false})
    add(710, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextButton", "Previous", {Position=UDim2.new(0,122,0,202), Size=UDim2.new(0,56,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text=""})
    add(712, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "Frame", "Preview", {Position=UDim2.new(0,180,0,202), Size=UDim2.new(0,56,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0})
    add(714, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextButton", "Reset", {Position=UDim2.new(0,10,0,231), Size=UDim2.new(0,71,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="Default"})
    add(716, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextButton", "Undo", {Position=UDim2.new(0,87,0,231), Size=UDim2.new(0,71,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="Revert"})
    add(718, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    add(675, "TextButton", "Done", {Position=UDim2.new(0,164,0,231), Size=UDim2.new(0,72,0,21), ZIndex=103, BackgroundColor3=Color3.fromHex('1a1a1a'), BorderSizePixel=0, FontFace=Font.new("rbxasset://fonts/families/Inconsolata.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal), TextSize=14, TextColor3=Color3.fromHex('d6d6d6'), Text="Done"})
    add(720, "UIStroke", "UIStroke", {ApplyStrokeMode=Enum.ApplyStrokeMode.Border, Color=Color3.fromHex('363636'), LineJoinMode=Enum.LineJoinMode.Miter})
    local column = nodes[1].MainFrame.Content.SettingsPage.RightColumn
    local hudRows = column.HUD.Content
    local corner = hudRows.Options:Clone()
    corner.Name = "Notification Corner"
    corner.Text.Text = corner.Name
    corner.LayoutOrder = 10
    corner.Parent = hudRows
    local lifetime = hudRows["Refresh Rate"]:Clone()
    lifetime.Name = "Notification Duration"
    lifetime.Text.Text = lifetime.Name
    lifetime.Value.TextEditable = false
    lifetime.LayoutOrder = 11
    lifetime.Parent = hudRows
    local added = corner.Size.Y.Offset + lifetime.Size.Y.Offset + 2 * hudRows.ContentLayout.Padding.Offset
    hudRows.Size += UDim2.fromOffset(0, added)
    column.Theming.Content.Size -= UDim2.fromOffset(0, added)
    return nodes
end
local function hudDrag(gui)
    local listeners = {}
    local function listen(signal, fn)
        table.insert(listeners, signal:Connect(fn))
    end
    gui.Destroying:Connect(function()
        for _, c in listeners do
            c:Disconnect()
        end
    end)

    local input = game:GetService("UserInputService")
    local service = game:GetService("GuiService")
    local active
    local function point(i)
        return Vector2.new(i.Position.X, i.Position.Y)
    end
    local function place(panel, origin)
        local view = gui.AbsoluteSize
        if view.X < 1 or view.Y < 1 then
            return
        end
        local size = panel.AbsoluteSize
        local inset = service:GetGuiInset()
        local right = math.max(6, view.X - size.X - 6)
        local bottom = math.max(6, view.Y - size.Y - 6)
        local top = math.min(bottom, math.max(6, inset.Y + 6))
        local pos = Vector2.new(math.clamp(origin.X, 6, right), math.clamp(origin.Y, top, bottom))
        local anchor = pos + size * panel.AnchorPoint
        panel.Position = UDim2.fromScale(anchor.X / view.X, anchor.Y / view.Y)
    end
    for _, panel in { gui.HUD.Watermark, gui.HUD.Keybinds } do
        local function keepInside()
            local pos = panel.AbsolutePosition - gui.AbsolutePosition
            local size = panel.AbsoluteSize
            if
                pos.X < 5
                or pos.Y < math.max(5, service:GetGuiInset().Y + 5)
                or pos.X + size.X > gui.AbsoluteSize.X - 5
                or pos.Y + size.Y > gui.AbsoluteSize.Y - 5
            then
                place(panel, pos)
            end
        end
        panel.DragArea.InputBegan:Connect(function(i)
            if
                active
                or (
                    i.UserInputType ~= Enum.UserInputType.Touch
                    and i.UserInputType ~= Enum.UserInputType.MouseButton1
                )
            then
                return
            end
            active = { panel = panel, pointer = i, offset = point(i) - panel.AbsolutePosition }
        end)
        panel:GetPropertyChangedSignal("AbsoluteSize"):Connect(keepInside)
        gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            task.defer(keepInside)
        end)
        panel:GetPropertyChangedSignal("Visible"):Connect(function()
            if active and active.panel == panel then
                active = nil
            end
            task.defer(keepInside)
        end)
        task.defer(keepInside)
    end
    listen(input.InputChanged, function(i)
        if not active then
            return
        end
        if
            active.pointer == i
            or (
                active.pointer.UserInputType == Enum.UserInputType.MouseButton1
                and i.UserInputType == Enum.UserInputType.MouseMovement
            )
        then
            place(active.panel, point(i) - active.offset - gui.AbsolutePosition)
        end
    end)
    listen(input.InputEnded, function(i)
        if
            active
            and (
                i == active.pointer
                or (
                    i.UserInputType == Enum.UserInputType.MouseButton1
                    and active.pointer.UserInputType == i.UserInputType
                )
            )
        then
            active = nil
        end
    end)
    listen(input.WindowFocusReleased, function()
        active = nil
    end)
end
local function runtime(g, nodes, options)

    local m = g:WaitForChild("MainFrame")
    local players = game:GetService("Players")
    local me = players.LocalPlayer
    local input = game:GetService("UserInputService")
    local tween = game:GetService("TweenService")
    local p = m.Content.PlayersPage
    local box = p.PlayerBox
    local list = box.List
    local s = p.SettingsBox
    local search = box.SearchBackground.Search
    local state = {
        Watermark = true,
        ["Keybind List"] = true,
        Opacity = 80,
        ["Refresh Rate"] = 0.1,
        ["Notification Corner"] = "Top Right",
        ["Notification Duration"] = 5,
        ["Tweening Speed"] = 0.3,
        ["Easing Style"] = "Exponential",
        ["Easing Direction"] = "Out",
        ["Menu Name"] = "LarpSense",
        key = "RightShift",
        Options = "Game, Fps, Ping",
        Preset = "LarpSense",
        Theme = "Preset",
        Configs = "",
        Themes = "",
    }
    state["Menu Name"] = options.Name or "LarpSense"
    state.Watermark = options.Watermark ~= false
    state["Keybind List"] = options.KeybindList ~= false
    if options.Keybind then
        state.key = typeof(options.Keybind) == "EnumItem" and options.Keybind.Name or options.Keybind
    end
    local base = {
        ["Background"] = Color3.fromRGB(23, 23, 23),
        ["Inline"] = Color3.fromRGB(22, 22, 22),
        ["Content"] = Color3.fromRGB(21, 21, 21),
        ["Text"] = Color3.fromRGB(200, 200, 200),
        ["Outline 1"] = Color3.fromRGB(35, 35, 35),
        ["Outline 2"] = Color3.fromRGB(30, 30, 30),
        ["Outline 3"] = Color3.fromRGB(15, 15, 15),
        ["Outline 4"] = Color3.fromRGB(10, 10, 10),
        ["Inactive Text"] = Color3.fromRGB(135, 135, 135),
        ["Accent"] = Color3.fromRGB(181, 32, 55),
        ["Hovered Element"] = Color3.fromRGB(35, 35, 35),
        ["Slider Track"] = Color3.fromRGB(24, 24, 24),
        ["Section Box"] = Color3.fromRGB(18, 18, 18),
        ["Element"] = Color3.fromRGB(26, 26, 26),
    }
    local colors = table.clone(base)
    local hud = g:WaitForChild("HUD")
    local mark = hud.Watermark
    local keys = hud.Keybinds
    local template = hud.Notification
    template.Visible = false
    -- Build notification details after the shared GUI templates have been loaded.
    local textService = game:GetService("TextService")
    local toastWidth = 372
    local currentCorner
    local function positionTemplate()
        currentCorner = state["Notification Corner"]
        local left = currentCorner == "Top Left" or currentCorner == "Bottom Left"
        local bottom = currentCorner == "Bottom Left" or currentCorner == "Bottom Right"
        template.AnchorPoint = Vector2.new(left and 0 or 1, bottom and 1 or 0)
        template.Position = UDim2.new(
            template.AnchorPoint.X,
            left and 22 or -22,
            template.AnchorPoint.Y,
            bottom and -22 or 86
        )
    end
    positionTemplate()
    template.Size = UDim2.fromOffset(toastWidth, 84)
    template.SideBar.Size = UDim2.new(0, 3, 1, 0)
    template.Track.Position = UDim2.new(0, 3, 1, -3)
    template.Track.Size = UDim2.new(1, -3, 0, 3)
    template.Track.Remaining.Size = UDim2.fromScale(1, 1)
    template.Message.Position = UDim2.fromOffset(56, 34)
    template.Message.Size = UDim2.new(1, -76, 1, -46)
    template.Message.Font = Enum.Font.BuilderSansMedium
    template.Message.TextSize = 17
    template.Message.UIStroke.Transparency = 1
    template.Message.TextWrapped = true
    template.Message.TextYAlignment = Enum.TextYAlignment.Center
    local heading = template.Message:Clone()
    heading.Name = "Heading"
    heading.Position = UDim2.fromOffset(56, 12)
    heading.Size = UDim2.new(1, -96, 0, 20)
    heading.TextSize = 16
    heading.Font = Enum.Font.BuilderSansBold
    heading.TextWrapped = false
    heading.Text = "LarpSense"
    heading.Parent = template
    local badge = Instance.new("Frame")
    badge.Name = "Badge"
    badge.Position = UDim2.fromOffset(15, 14)
    badge.Size = UDim2.fromOffset(30, 30)
    badge.BorderSizePixel = 0
    badge.ZIndex = 52
    badge.Parent = template
    local badgeEdge = Instance.new("UIStroke")
    badgeEdge.LineJoinMode = Enum.LineJoinMode.Miter
    badgeEdge.Name = "Edge"
    badgeEdge.Parent = badge
    local logo = m.Title.Icon:Clone()
    logo.Position = UDim2.fromOffset(22, 29)
    logo.ZIndex = 53
    for _, part in logo:GetChildren() do
        if part:IsA("Frame") then
            part.ZIndex = 54
        end
    end
    logo.Parent = template
    local wash = Instance.new("UIGradient")
    wash.Name = "AccentWash"
    wash.Parent = template
    local cross = heading:Clone()
    cross.Name = "CloseMark"
    cross.Text = "×"
    cross.TextSize = 21
    cross.Position = UDim2.new(1, -33, 0, 10)
    cross.Size = UDim2.fromOffset(24, 22)
    cross.TextXAlignment = Enum.TextXAlignment.Center
    cross.Parent = template
    template.Dismiss.AutoButtonColor = false
    local function styleToast(item)
        local bright = colors.Accent:Lerp(Color3.new(1, 1, 1), 0.22)
        item.BackgroundTransparency = 0
        local surface = colors.Background:Lerp(Color3.fromRGB(17, 17, 20), 0.8)
        item.BackgroundColor3 = Color3.new(1, 1, 1)
        item.AccentWash.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, surface:Lerp(colors.Accent, 0.16)),
            ColorSequenceKeypoint.new(0.55, surface),
            ColorSequenceKeypoint.new(1, surface),
        })
        item.Badge.BackgroundColor3 = surface:Lerp(colors.Accent, 0.32)
        item.Badge.Edge.Color = surface:Lerp(bright, 0.6)
        item.SideBar.BackgroundColor3 = bright
        item.Track.Remaining.BackgroundColor3 = bright
        item.Heading.TextColor3 = bright:Lerp(Color3.new(1, 1, 1), 0.22)
        item.Message.TextColor3 = Color3.fromRGB(249, 249, 252)
        item.CloseMark.TextColor3 = Color3.fromRGB(184, 184, 192)
        item.Border1.Color = surface:Lerp(bright, 0.32)
        for _, part in item.Icon:GetChildren() do
            if part:IsA("Frame") then
                part.BackgroundColor3 = Color3.fromRGB(255, 246, 246)
            end
        end
    end
    local stack = {}
    local function fitHud()
        local size = g.AbsoluteSize
        for _, v in hud:GetChildren() do
            if v:IsA("Frame") then
                local scale = v:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", v)
                scale.Scale = math.min(1, math.max(0.5, (size.X - 36) / v.Size.X.Offset))
            end
        end
    end
    fitHud()
    g:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitHud)
    local function styleHud()
        for _, v in hud:GetChildren() do
            v.BackgroundColor3 = colors.Background
            v.BackgroundTransparency = math.clamp((100 - state.Opacity) / 100, 0, 0.85)
            for _, piece in v:GetDescendants() do
                local role = piece:GetAttribute("Theme")
                if role then
                    if piece:IsA("UIStroke") then
                        piece.Color = colors[role]
                    elseif piece:IsA("TextLabel") then
                        piece.TextColor3 = colors[role]
                    else
                        piece.BackgroundColor3 = colors[role]
                    end
                end
            end
            if v.Name == "Toast" or v == template then
                styleToast(v)
            end
        end
    end
    local function arrange()
        local offset = 0
        local direction = template.AnchorPoint.Y == 1 and -1 or 1
        for _, item in stack do
            item.AnchorPoint = template.AnchorPoint
            tween
                :Create(
                    item,
                    TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                    { Position = template.Position + UDim2.fromOffset(0, direction * offset) }
                )
                :Play()
            offset += math.ceil(item.Size.Y.Offset * item.UIScale.Scale) + 10
        end
    end
    g:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange)
    local function dismiss(item)
        local i = table.find(stack, item)
        if not i then
            return
        end
        table.remove(stack, i)
        item:Destroy()
        arrange()
    end
    local function notify(msg, duration, title)
        duration = math.max(0.1, tonumber(duration) or state["Notification Duration"])
        local item = template:Clone()
        item.Name = "Toast"
        item.Heading.Text = title or state["Menu Name"]
        item.Message.Text = tostring(msg)
        local bounds = textService:GetTextSize(
            item.Message.Text,
            item.Message.TextSize,
            item.Message.Font,
            Vector2.new(toastWidth - 80, 10000)
        )
        item.Size = UDim2.fromOffset(toastWidth, math.clamp(bounds.Y + 54, 84, 190))
        styleToast(item)
        local side = template.AnchorPoint.X == 0 and -1 or 1
        item.Position = template.Position + UDim2.fromOffset(side * (toastWidth + 32), 0)
        item.Visible = true
        item.Parent = hud
        item.Dismiss.Activated:Connect(function()
            dismiss(item)
        end)
        table.insert(stack, 1, item)
        if #stack > 3 then
            dismiss(stack[4])
        else
            arrange()
        end
        tween
            :Create(
                item.Track.Remaining,
                TweenInfo.new(duration, Enum.EasingStyle.Linear),
                { Size = UDim2.fromScale(0, 1) }
            )
            :Play()
        task.delay(duration, function()
            if hud.Parent then
                dismiss(item)
            end
        end)
        return item
    end
    local placeName = "Place " .. game.PlaceId
    task.spawn(function()
        local marketplace = game:GetService("MarketplaceService")
        for attempt = 1, 3 do
            if not g.Parent then
                return
            end
            local ok, info = pcall(function()
                return marketplace:GetProductInfoAsync(game.PlaceId, Enum.InfoType.Asset)
            end)
            if ok and info and type(info.Name) == "string" and info.Name ~= "" then
                placeName = info.Name
                return
            end
            if attempt < 3 then
                task.wait(attempt * 2)
            end
        end
    end)
    mark.Stats.TextTruncate = Enum.TextTruncate.None
    mark.Stats.Size = UDim2.fromOffset(0, 20)
    mark.Stats.AutomaticSize = Enum.AutomaticSize.X
    local function updateMark(fps, ping)
        mark.Brand.Text = state["Menu Name"]
        local parts = {}
        local values = { Game = placeName, Fps = fps .. " fps", Ping = ping .. " ms" }
        for _, name in { "Game", "Fps", "Ping" } do
            if state.Options:find(name, 1, true) then
                table.insert(parts, values[name])
            end
        end
        mark.Stats.Text = table.concat(parts, " | ")
        local start = 49 + math.min(132, mark.Brand.TextBounds.X)
        mark.Stats.Position = UDim2.fromOffset(start, 6)
        mark.Separator.Position = UDim2.fromOffset(start - 9, 8)
        mark.Separator.Visible = #parts > 0
        local width = start + math.ceil(mark.Stats.TextBounds.X) + 8
        if mark.Size.X.Offset ~= width then
            mark.Size = UDim2.fromOffset(width, 30)
            fitHud()
        end
    end
    local popup
    local capture
    local function cancelCapture()
        local previous = capture
        capture = nil
        if previous then
            previous:Draw()
        end
    end
    local function close()
        cancelCapture()
        if popup then
            popup:Destroy()
            popup = nil
        end
    end
    local function choose(button, options, callback, context)
        close()
        if #options == 0 then
            notify("No saved entries this session")
            return
        end
        local f = Instance.new("ScrollingFrame")
        popup = f
        f.Name = context and "KeybindMenu" or "Options"
        f.ZIndex = 90
        f.BackgroundColor3 = colors.Background
        f.BorderSizePixel = 0
        local size = g.AbsoluteSize
        local w = context and 174 or math.max(145, button.AbsoluteSize.X)
        local h = math.min(200, #options * 24)
        local pos = button.AbsolutePosition - g.AbsolutePosition
        f.Size = UDim2.fromOffset(w, h)
        f.Position = UDim2.fromOffset(
            math.clamp(pos.X, 0, math.max(0, size.X - w)),
            math.max(0, math.min(pos.Y + button.AbsoluteSize.Y, size.Y - h))
        )
        f.CanvasSize = UDim2.fromOffset(0, #options * 24)
        f.ScrollBarThickness = 3
        f.Parent = g
        if context then
            local border = Instance.new("UIStroke")
            border.Color = colors["Outline 1"]
            border.LineJoinMode = Enum.LineJoinMode.Miter
            border.Parent = f
        end
        for i, v in options do
            local b = Instance.new("TextButton")
            if context then
                b.Name = v:gsub(" .*", "") .. "Option"
                b.TextXAlignment = Enum.TextXAlignment.Left
            end
            b.Size = UDim2.new(1, -3, 0, 23)
            b.Position = UDim2.fromOffset(0, (i - 1) * 24)
            b.BackgroundColor3 = typeof(v) == "Color3" and v or colors.Element
            b.TextColor3 = colors.Text
            b.Font = Enum.Font.Code
            b.TextSize = 14
            b.BorderSizePixel = 0
            b.ZIndex = 91
            b.Text = typeof(v) == "Color3" and "#" .. v:ToHex() or v
            if context then
                b.Text = "  " .. v
                if v == context then
                    b.TextColor3 = colors.Accent
                end
            end
            b.Parent = f
            b.Activated:Connect(function()
                close()
                callback(v)
            end)
        end
    end
    local playerRowTemplate = list.SamplePlayer:Clone()
    for _, x in list:GetChildren() do
        if x:IsA("GuiButton") then
            x:Destroy()
        end
    end
    local rows, priorities = {}, {}
    local selected
    local function team(pl)
        return pl.Team and pl.Team.Name or "None"
    end
    local function priority(pl)
        return priorities[pl.UserId] or "Neutral"
    end
    local function details()
        local pl = selected
        s.NameLabel.Text = "Name: " .. (pl and pl.Name or "--")
        s.UserIdLabel.Text = "UserId: " .. (pl and tostring(pl.UserId) or "--")
        s.TeamLabel.Text = "Team: " .. (pl and team(pl) or "--")
        s.PriorityLabel.Text = "Priority: " .. (pl and priority(pl) or "--")
        s.PriorityDropdown.PriorityText.Text = pl and priority(pl) or "Neutral"
        for player, row in rows do
            row.BackgroundColor3 = player == pl and colors.Accent or colors.Element
            row.BackgroundTransparency = player == pl and 0.45 or 0.95
            row.Priority.Text = priority(player)
            row.Team.Text = team(player)
        end
    end
    local function selectPlayer(pl)
        selected = pl
        details()
        s.Avatar.Image = pl and "rbxthumb://type=AvatarHeadShot&id=" .. pl.UserId .. "&w=150&h=150" or ""
    end
    local function filter()
        local q = search.Text:lower()
        for pl, row in rows do
            row.Visible = (pl.Name .. " " .. pl.DisplayName):lower():find(q, 1, true) ~= nil
        end
    end
    local connections = {}
    local function watch(signal, fn)
        local c = signal:Connect(fn)
        table.insert(connections, c)
        return c
    end
    local teams = {}
    local function add(pl)
        if rows[pl] then
            return
        end
        local row = playerRowTemplate:Clone()
        row.Name = pl.Name
        for _, v in row:GetChildren() do
            if v:IsA("TextLabel") then
                v.Name = v.Position.X.Scale < 0.2 and "Username"
                    or v.Position.X.Scale < 0.6 and "Team"
                    or "Priority"
                v.TextTruncate = Enum.TextTruncate.AtEnd
                v.TextColor3 = colors.Text
            end
        end
        row.Username.Text = pl.Name
        row.Parent = list
        rows[pl] = row
        row.Activated:Connect(function()
            selectPlayer(pl)
        end)
        teams[pl] = pl:GetPropertyChangedSignal("Team"):Connect(details)
        filter()
        details()
    end
    watch(players.PlayerAdded, add)
    watch(players.PlayerRemoving, function(pl)
        if rows[pl] then
            rows[pl]:Destroy()
            rows[pl] = nil
            teams[pl]:Disconnect()
            teams[pl] = nil
        end
        if selected == pl then
            local remainingPlayer = next(rows)
            selectPlayer(remainingPlayer)
        end
    end)
    for _, pl in players:GetPlayers() do
        add(pl)
    end
    selectPlayer(me)
    search:GetPropertyChangedSignal("Text"):Connect(filter)
    s.PriorityDropdown.Activated:Connect(function()
        choose(s.PriorityDropdown, { "Neutral", "Friendly", "Enemy", "Ignored" }, function(v)
            if selected then
                priorities[selected.UserId] = v
                details()
            end
        end)
    end)
    s.Print.Activated:Connect(function()
        for pl in rows do
            print(pl.Name, priority(pl))
        end
        notify("Priorities printed to Output")
    end)
    s.Teleport.Activated:Connect(function()
        if not selected or selected == me then
            notify("Select another player")
            return
        end
        local a, b = me.Character, selected.Character
        if not a or not b then
            notify("Character unavailable")
            return
        end
        a:PivotTo(b:GetPivot() * CFrame.new(3, 0, 0))
    end)

    local bindings = {}
    local function bind(fn)
        table.insert(bindings, fn)
    end
    local key = m:FindFirstChild("KeyButton", true)
    local changing = false
    key.AutomaticSize = Enum.AutomaticSize.X
    key.Activated:Connect(function()
        close()
        changing = true
        key.Text = "[...]"
    end)
    local refreshKeyList
    local function render()
        if currentCorner ~= state["Notification Corner"] then
            positionTemplate()
            arrange()
        end
        for _, fn in bindings do
            fn()
        end
        mark.Visible = state.Watermark
        keys.Visible = state["Keybind List"]
        keys.KeyName.Text = state.key:gsub("(%l)(%u)", "%1 %2")
        key.Text = "[" .. state.key .. "]"
        m.Title.ActualTitle.TextLabel.Text = state["Menu Name"]
        m.BackgroundTransparency = 1 - state.Opacity / 100
        styleHud()
        if refreshKeyList then
            refreshKeyList()
        end
        m.Pages:SetAttribute("SelectedText", colors.Accent)
        m.Pages:SetAttribute("IdleText", colors["Inactive Text"])
        m.Pages:SetAttribute("SelectedBackground", colors["Hovered Element"])
        m.Pages:SetAttribute("IdleBackground", colors.Inline)
        details()
    end
    local profiles, themes = {}, {}
    local choices = {
        Theme = { "Preset", "Ocean", "Forest", "Custom" },
        Preset = { "LarpSense", "Ocean", "Forest" },
        ["Easing Style"] = {},
        ["Easing Direction"] = { "In", "Out", "InOut" },
        ["Notification Corner"] = { "Top Left", "Top Right", "Bottom Left", "Bottom Right" },
        Options = { "Game", "Fps", "Ping" },
    }
    local easingStyles: { [string]: Enum.EasingStyle } = {}
    for _, style in Enum.EasingStyle:GetEnumItems() do
        easingStyles[style.Name] = style
        table.insert(choices["Easing Style"], style.Name)
    end
    local easingDirections: { [string]: Enum.EasingDirection } = {
        In = Enum.EasingDirection.In,
        Out = Enum.EasingDirection.Out,
        InOut = Enum.EasingDirection.InOut,
    }
    local function names(bank)
        local t = {}
        for name in bank do
            table.insert(t, name)
        end
        table.sort(t)
        return t
    end
    local function preset(value)
        if value == "Custom" then
            state.Theme = value
            return
        end
        colors = table.clone(base)
        if value == "Ocean" then
            colors.Accent = Color3.fromRGB(48, 160, 238)
            colors.Background = Color3.fromRGB(16, 27, 40)
        elseif value == "Forest" then
            colors.Accent = Color3.fromRGB(52, 189, 127)
            colors.Background = Color3.fromRGB(16, 31, 26)
        end
        state.Theme = value == "LarpSense" and "Preset" or value
        state.Preset = value == "Preset" and "LarpSense" or value
    end
    local sliders = {
        ["Refresh Rate"] = { 0.1, 2, 0.1, "s" },
        ["Tweening Speed"] = { 0, 1, 0.05, "" },
        ["Notification Duration"] = { 1, 15, 0.5, "s" },
    }
    local drag, slide
    local function down(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1
            or i.UserInputType == Enum.UserInputType.Touch
    end
    local function bankAction(btn, action)
        local theme = btn:FindFirstAncestor("Theming") ~= nil
        local bank = theme and themes or profiles
        local k = theme and "Themes" or "Configs"
        local field = m:FindFirstChild(theme and "Theme Name:" or "Config Name:", true).Background.Input
        local name = field.Text:match("^%s*(.-)%s*$")
        if name == "" then
            name = state[k] ~= "" and state[k] or "Default"
        end
        if action:find("Save") then
            state[k] = name
            bank[name] = {
                flags = Library:GetConfig(),
                state = table.clone(state),
                colors = table.clone(colors),
                priorities = table.clone(priorities),
            }
            notify("Saved " .. name)
        elseif action == "Refresh" then
            notify(#names(bank) .. " saved entries")
        elseif not bank[name] then
            notify("No entry named " .. name)
            return
        elseif action == "Delete" then
            bank[name] = nil
            field.Text = ""
            state[k] = ""
            notify("Deleted " .. name)
        else
            colors = table.clone(bank[name].colors)
            if not theme then
                Library:LoadConfig(bank[name].flags)
                state = table.clone(bank[name].state)
                priorities = table.clone(bank[name].priorities)
            end
            state[k] = name
            notify("Loaded " .. name)
        end
        render()
    end
    local colorDrag
    watch(input.InputChanged, function(i)
        local d = colorDrag
        if
            d
            and d.panel == popup
            and (
                i == d.input
                or (
                    d.input.UserInputType == Enum.UserInputType.MouseButton1
                    and i.UserInputType == Enum.UserInputType.MouseMovement
                )
            )
        then
            d.move(i.Position)
        end
    end)
    watch(input.InputEnded, function(i)
        if
            colorDrag
            and (
                i == colorDrag.input
                or (
                    i.UserInputType == Enum.UserInputType.MouseButton1
                    and colorDrag.input.UserInputType == i.UserInputType
                )
            )
        then
            colorDrag = nil
        end
    end)
    watch(input.WindowFocusReleased, function()
        colorDrag = nil
    end)
    local function pickColor(button, name, control, defaultColor)
        close()
        local f = g.ColorPicker:Clone()
        f.Name = "ActivePicker"
        popup = f
        f.Parent = g
        local view = g.AbsoluteSize
        local scale = Instance.new("UIScale", f)
        scale.Scale = math.min(1, (view.X - 16) / 246, (view.Y - 16) / 262)
        local pos = button.AbsolutePosition - g.AbsolutePosition
        local width, height = 246 * scale.Scale, 262 * scale.Scale
        local x = pos.X - width - 10
        if x < 7 then
            x = pos.X + button.AbsoluteSize.X + 10
        end
        f.Position = UDim2.fromOffset(
            math.clamp(x, 7, math.max(7, view.X - width - 7)),
            math.clamp(pos.Y - height / 2, 7, math.max(7, view.Y - height - 7))
        )
        local original = control and control:Get() or colors[name]
        local h, s, v = original:ToHSV()
        f.Heading.Text = name
        f.Previous.BackgroundColor3 = original
        local function draw(apply)
            if popup ~= f then
                return
            end
            local c = Color3.fromHSV(h, s, v)
            if apply then
                if control then
                    control:Set(c)
                else
                    colors[name] = c
                    state.Theme = "Custom"
                    render()
                end
            end
            f.AccentLine.BackgroundColor3 = colors.Accent
            f.Spectrum.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
            f.Spectrum.Cursor.Position = UDim2.fromScale(s, 1 - v)
            f.Spectrum.Cursor.Fill.BackgroundColor3 = c
            f.Hue.Cursor.Position = UDim2.new(0, -2, h, 0)
            f.Preview.BackgroundColor3 = c
            f.Hex.Text = "#" .. c:ToHex():upper()
            for idx, field in { f.Red, f.Green, f.Blue } do
                field.Text = tostring(math.round(({ c.R, c.G, c.B })[idx] * 255))
            end
        end
        local function set(c)
            h, s, v = c:ToHSV()
            draw(true)
        end
        for _, area in { f.Spectrum, f.Hue } do
            area.DragArea.InputBegan:Connect(function(i)
                if not down(i) then
                    return
                end
                local function move(point)
                    local d = (Vector2.new(point.X, point.Y) - area.AbsolutePosition) / area.AbsoluteSize
                    if area == f.Hue then
                        h = math.clamp(d.Y, 0, 1)
                    else
                        s = math.clamp(d.X, 0, 1)
                        v = 1 - math.clamp(d.Y, 0, 1)
                    end
                    draw(true)
                end
                colorDrag = { panel = f, input = i, move = move }
                move(i.Position)
            end)
        end
        f.Hex.FocusLost:Connect(function()
            local hex = f.Hex.Text:match("^%s*#?(%x+)%s*$")
            if hex and (#hex == 6 or #hex == 3) then
                set(Color3.fromHex(hex))
            else
                draw(false)
            end
        end)
        for _, field in { f.Red, f.Green, f.Blue } do
            field.FocusLost:Connect(function()
                local function byte(t)
                    return math.clamp(math.round(tonumber(t.Text) or 0), 0, 255)
                end
                if tonumber(field.Text) then
                    set(Color3.fromRGB(byte(f.Red), byte(f.Green), byte(f.Blue)))
                else
                    draw(false)
                end
            end)
        end
        f.Previous.Activated:Connect(function()
            set(original)
        end)
        f.Undo.Activated:Connect(function()
            set(original)
        end)
        f.Reset.Activated:Connect(function()
            set(defaultColor or base[name])
        end)
        f.Done.Activated:Connect(close)
        f.Close.Activated:Connect(close)
        draw(false)
        f.Visible = true
    end
    local hudToggles = {}
    for _, x in m:GetDescendants() do
        local row = x.Parent
        local k = row.Name
        if x:IsA("GuiObject") or x:IsA("UIStroke") then
            local function link(prop)
                local c = x[prop]
                for n, v in base do
                    if c:ToHex() == v:ToHex() and (n ~= "Hovered Element" or not x:IsA("UIStroke")) then
                        bind(function()
                            x[prop] = colors[n]
                        end)
                        break
                    end
                end
            end
            if x:IsA("UIStroke") then
                link("Color")
            else
                link("BackgroundColor3")
                if x:IsA("TextLabel") or x:IsA("TextBox") then
                    link("TextColor3")
                end
            end
        end
        if x.Name == "Indicator" and row:IsA("GuiButton") then
            local name = k
            hudToggles[name] = row
            row.Activated:Connect(function()
                if row:GetAttribute("BindMode") == "Always" then
                    return
                end
                state[name] = not state[name]
                render()
            end)
            bind(function()
                x.Inline.Visible = state[name] == true
                x.Inline.BackgroundColor3 = colors.Accent
            end)
        elseif x.Name == "RealSlider" then
            local range = sliders[k]
            local function change(pos)
                local ratio = math.clamp((pos.X - x.AbsolutePosition.X) / x.AbsoluteSize.X, 0, 1)
                state[k] = math.round((range[1] + ratio * (range[2] - range[1])) / range[3]) * range[3]
                render()
            end
            x.InputBegan:Connect(function(i)
                if down(i) then
                    slide = change
                    change(i.Position)
                end
            end)
            bind(function()
                x.Accent.Size = UDim2.fromScale((state[k] - range[1]) / (range[2] - range[1]), 1)
                row.Value.Text = tostring(math.round(state[k] * 100) / 100) .. range[4]
            end)
        elseif x.Name == "RealDropdown" then
            bind(function()
                x.Value.Text = state[k] == "" and "....." or state[k]
            end)
            x.Activated:Connect(function()
                choose(x, choices[k] or names(k == "Configs" and profiles or themes), function(v)
                    if k == "Theme" or k == "Preset" then
                        preset(v)
                    elseif k == "Options" then
                        local a = state.Options == "" and {} or state.Options:split(", ")
                        local idx = table.find(a, v)
                        if idx then
                            table.remove(a, idx)
                        else
                            table.insert(a, v)
                        end
                        state.Options = table.concat(a, ", ")
                    else
                        state[k] = v
                        if k == "Configs" or k == "Themes" then
                            m:FindFirstChild(k == "Configs" and "Config Name:" or "Theme Name:", true).Background.Input.Text =
                                v
                        end
                    end
                    render()
                end)
            end)
        elseif x.Name == "ColorpickerButton" then
            local name = row.Parent.Name
            bind(function()
                x.BackgroundColor3 = colors[name]
            end)
            x.Activated:Connect(function()
                pickColor(x, name)
            end)
        elseif x.Name == "Input" and row.Parent.Name == "Menu Name" then
            x.FocusLost:Connect(function()
                state["Menu Name"] = x.Text ~= "" and x.Text or "LarpSense"
                render()
            end)
            bind(function()
                if not x:IsFocused() then
                    x.Text = state["Menu Name"]
                end
            end)
        elseif x.Name == "RealButton" then
            local action = x:FindFirstChild("Text").Text
            x.Activated:Connect(function()
                if action == "Unload" then
                    Library:Exit()
                else
                    bankAction(x, action)
                end
            end)
        end
    end

    local scale = Instance.new("UIScale")
    scale.Parent = m
    local function fit()
        scale.Scale = math.min(1, (g.AbsoluteSize.X - 8) / 485, (g.AbsoluteSize.Y - 8) / 520)
        m.Position = UDim2.fromScale(0.5, 0.5)
    end
    fit()
    g:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
    m.Title.Active = true
    m.Title.InputBegan:Connect(function(i)
        if down(i) then
            drag = { i.Position, m.AbsolutePosition + m.AbsoluteSize / 2 - g.AbsolutePosition }
        end
    end)
    watch(input.InputChanged, function(i)
        if
            i.UserInputType ~= Enum.UserInputType.MouseMovement
            and i.UserInputType ~= Enum.UserInputType.Touch
        then
            return
        end
        if slide then
            slide(i.Position)
        elseif drag then
            local d = i.Position - drag[1]
            local pos = drag[2] + Vector2.new(d.X, d.Y)
            local half = m.AbsoluteSize / 2
            m.Position = UDim2.fromOffset(
                math.clamp(pos.X, half.X, g.AbsoluteSize.X - half.X),
                math.clamp(pos.Y, half.Y, g.AbsoluteSize.Y - half.Y)
            )
        end
    end)
    watch(input.InputEnded, function(i)
        if down(i) then
            slide = nil
            drag = nil
        end
    end)
    local function toggle()
        close()
        m.Visible = not m.Visible
        if m.Visible then
            local target = scale.Scale
            scale.Scale = target * 0.96
            local style = easingStyles[state["Easing Style"]] or Enum.EasingStyle.Exponential
            local direction = easingDirections[state["Easing Direction"]] or Enum.EasingDirection.Out
            local info = TweenInfo.new(state["Tweening Speed"], style, direction)
            tween:Create(scale, info, { Scale = target }):Play()
        end
    end
    -- Reuse the original controls as visual templates; clones have independent state.
    local settings = m.Content.SettingsPage
    local tabTemplate = m.Pages.SettingsTab
    local spareTab = m.Pages.PlayersTab
    local prototypes = {
        Toggle = nodes[249],
        Slider = nodes[213],
        Dropdown = nodes[97],
        Button = nodes[161],
        Textbox = nodes[223],
        Label = nodes[183],
        Colorpicker = nodes[343],
        Keybind = nodes[183],
        Listbox = nodes[97],
    }
    local function shell(source)
        local copy = source:Clone()
        for _, child in copy:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end
        return copy
    end
    local function sectionShell()
        local frame = nodes[86]:Clone()
        for _, child in frame.Content:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end
        for _, child in frame:GetChildren() do
            if child:IsA("GuiObject") and child.Name ~= "Header" and child.Name ~= "Content" then
                child:Destroy()
            end
        end
        return frame
    end
    local window =
        { Instance = m, Gui = g, Pages = {}, Current = nil, Flags = Library.Flags, Name = state["Menu Name"] }
    local pages = window.Pages
    local function paintTabs()
        for _, page in pages do
            local active = page == window.Current
            page.Instance.Visible = active
            local button = page.Tab
            button:FindFirstChild("Text").TextColor3 = active and colors.Accent or colors["Inactive Text"]
            button.BackgroundColor3 = active and colors["Hovered Element"] or colors.Inline
            local last = active and 184 or 255
            button.Shade.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(226, 226, 226)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(last, last, last)),
            })
        end
    end
    bind(paintTabs)
    local function params(value)
        if type(value) == "string" then
            return { Name = value }
        end
        return value or {}
    end
    local Section = {}
    Section.__index = Section
    local function newSection(page, options, frame)
        local opts = params(options)
        local side = opts.Side == 2 or opts.Side == "Right" or opts.Side == "right"
        local column = side and page.Instance.RightColumn or page.Instance.LeftColumn
        local obj = frame or sectionShell()
        local name = opts.Name or "Section"
        obj.Name = name
        obj.Header.Text.Text = name
        obj.LayoutOrder = #column:GetChildren()
        obj.Parent = column
        local content = obj.Content
        local layout = content.ContentLayout
        local section = setmetatable(
            { Instance = obj, Content = content, Page = page, Name = name, Controls = {} },
            Section
        )
        local function layoutRows()
            if not g.Parent or not content.Parent or not scale.Parent then
                return
            end
            local max = opts.MaxHeight or 380
            local height = layout.AbsoluteContentSize.Y / math.max(0.01, scale.Scale) + 5
            if opts.FullHeight then
                height = 400
            else
                height = math.min(max, height)
            end
            content.Size = UDim2.new(1, -10, 0, math.ceil(height))
            content.ScrollBarThickness = layout.AbsoluteContentSize.Y > content.AbsoluteSize.Y and 3 or 0
        end
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(layoutRows)
        content:GetPropertyChangedSignal("AbsoluteSize"):Connect(layoutRows)
        layoutRows()
        return section
    end
    local function newMulti(page, options)
        local opts = params(options)
        local right = opts.Side == 2 or opts.Side == "Right" or opts.Side == "right"
        local column = right and page.Instance.RightColumn or page.Instance.LeftColumn
        local group = Instance.new("Frame")
        group.Name = opts.Name or "MultiSection"
        group.BackgroundTransparency = 1
        group.Size = UDim2.new(1, 0, 0, 0)
        group.AutomaticSize = Enum.AutomaticSize.Y
        group.LayoutOrder = #column:GetChildren()
        group.Parent = column
        local bar = shell(m.Pages)
        bar.Name = "Tabs"
        bar.Position = UDim2.fromOffset(0, 0)
        bar.Size = UDim2.new(1, 0, 0, 22)
        bar.Parent = group
        local multi = { Instance = group, Sections = {} }
        function multi:Select(index)
            local selected = self.Sections[index]
            if not selected then
                for _, item in self.Sections do
                    if item.Name == index then
                        selected = item
                        break
                    end
                end
            end
            assert(selected, "Unknown multi-section tab")
            self.Current = selected
            close()
            for _, item in self.Sections do
                item.Instance.Visible = item == selected
            end
            self:Paint()
            return selected
        end
        function multi:Paint()
            for _, item in self.Sections do
                item.Tab:FindFirstChild("Text").TextColor3 = item == self.Current and colors.Accent
                    or colors.Text
                item.Tab.BackgroundColor3 = item == self.Current and colors["Hovered Element"]
                    or colors.Inline
            end
        end
        bind(function()
            multi:Paint()
        end)
        function multi:Section(args)
            local sub = table.clone(params(args))
            sub.Side = opts.Side
            sub.MaxHeight = sub.MaxHeight or opts.MaxHeight or 350
            local section = newSection(page, sub)
            section.Instance.Parent = group
            section.Instance.Position = UDim2.fromOffset(0, 25)
            section.Instance.Header.Visible = false
            section.Content.Position = UDim2.fromOffset(4, 5)
            section.Instance.Size = UDim2.new(1, 0, 0, 10)
            local tab = tabTemplate:Clone()
            section.Tab = tab
            tab.Name = section.Name .. "Tab"
            tab:FindFirstChild("Text").Text = section.Name
            table.insert(self.Sections, section)
            local index = #self.Sections
            tab.LayoutOrder = index
            tab.Parent = bar
            for _, item in self.Sections do
                item.Tab.Size = UDim2.new(1 / index, 0, 1, 0)
            end
            tab.Activated:Connect(function()
                self:Select(index)
            end)
            function section:Turn()
                multi:Select(index)
            end
            section.Instance.Visible = index == 1
            if index == 1 then
                self.Current = section
            end
            self:Paint()
            return section
        end
        for _, spec in opts.Sections or opts.Tabs or {} do
            multi:Section(spec)
        end
        return multi
    end
    local function registerPage(name, frame, existing)
        local tab = existing or tabTemplate:Clone()
        local page = { Name = name, Tab = tab, Instance = frame, Window = window }
        -- Custom tabs stay in insertion order before the two built-in pages.
        if existing then
            table.insert(pages, page)
        else
            table.insert(pages, #pages - 1, page)
        end
        tab.Name = name .. "Tab"
        tab:FindFirstChild("Text").Text = name
        tab.Parent = m.Pages
        frame.Name = name .. "Page"
        frame.Parent = m.Content
        for index, item in pages do
            item.Tab.LayoutOrder = index
            item.Tab.Size = UDim2.new(1 / #pages, 0, 1, 0)
        end
        function page:Turn()
            close()
            window.Current = self
            paintTabs()
            return self
        end
        page.Select = page.Turn
        tab.Activated:Connect(function()
            page:Turn()
        end)
        if not window.Current then
            window.Current = page
        end
        paintTabs()
        return page
    end
    function window:Page(options)
        local frame = shell(settings)
        for _, source in { nodes[83], nodes[235] } do
            local column = shell(source)
            column.ScrollBarThickness = 2
            column.Parent = frame
        end
        local page = registerPage(params(options).Name or "Page", frame)
        page.Section = newSection
        page.MultiSection = newMulti
        return page
    end
    window.PlayersPage = registerPage("Players", p, spareTab)
    window.SettingsPage = registerPage("Settings", settings, tabTemplate)
    function window:InitSettings()
        return self.SettingsPage
    end
    window.Settings = window.InitSettings
    function window:PlayerList()
        return self.PlayersPage
    end
    function window:SetOpen(value)
        close()
        m.Visible = value
    end
    function window:Toggle()
        toggle()
    end
    function window:Exit()
        Library:Exit()
    end
    function window:Notification(opts)
        return Library:Notification(opts)
    end
    window.Notify = notify
    function window:Refresh()
        render()
    end
    function window:SetTheme(name, c)
        assert(colors[name] and typeof(c) == "Color3", "Expected a theme name and Color3")
        colors[name] = c
        render()
    end

    -- Each control owns its value. Defaults populate Flags without firing callbacks.
    local keybinds = {}
    local function call(fn, ...)
        if not fn then
            return
        end
        local ok, err = pcall(fn, ...)
        if not ok then
            warn("[LarpSense] " .. tostring(err))
        end
    end
    local function keyCode(value)
        if not value or value == "" or value == "None" then
            return Enum.KeyCode.Unknown
        end
        if typeof(value) == "EnumItem" then
            return value
        end
        return Enum.KeyCode[tostring(value):gsub("^Enum.KeyCode%.", "")]
    end
    local function copy(value)
        return type(value) == "table" and table.clone(value) or value
    end
    -- A toggle keeps its boolean flag. Its shortcut is a separate binding.
    local unknown = Enum.KeyCode.Unknown
    local modes = { "Hold", "Toggle", "Always" }
    local allowedModes = { Hold = true, Toggle = true, Always = true, Press = true }
    local function measure(label, width)
        return textService:GetTextSize(label.Text, label.TextSize, label.Font, Vector2.new(width, 10000))
    end
    local function makeIndicator(entry)
        local stripe = Instance.new("Frame")
        stripe.Name = "ActiveStripe"
        stripe.ZIndex = 53
        stripe.BorderSizePixel = 0
        stripe.Size = UDim2.new(0, 2, 1, 0)
        stripe.Parent = entry
        local status = keys.Action:Clone()
        status.Name = "Status"
        status:SetAttribute("Theme", nil)
        status.TextSize = 12
        status.TextXAlignment = Enum.TextXAlignment.Center
        status.AnchorPoint = Vector2.new(1, 0.5)
        status.Position = UDim2.new(1, -4, 0.5, 0)
        status.Size = UDim2.fromOffset(30, 18)
        status.Parent = entry
    end
    makeIndicator(keys.BindingRow)
    local function showActive(entry, active)
        entry.ActiveStripe.Visible = active
        entry.ActiveStripe.BackgroundColor3 = colors.Accent
        entry.Status.Text = active and "ON" or "OFF"
        entry.Status.TextColor3 = active and colors.Text or colors["Inactive Text"]
        entry.Status.BackgroundTransparency = active and 0.45 or 1
        entry.Status.BackgroundColor3 = colors.Accent
    end
    local function indicate(b)
        local on = b.Mode == "Always" or (b.Mode == "Press" and b.Flashing)
        if b.Mode ~= "Press" and b.Mode ~= "Always" then
            on = b.ReadActive()
        end
        showActive(b.Entry, on == true)
    end
    local function updateList()
        if not g.Parent then
            return
        end
        local actionWidth = measure(keys.Action, 10000).X
        local keyWidth = measure(keys.KeyName, 10000).X + 5
        for _, b in keybinds do
            local entry = b.Entry
            entry.Visible = b.Value ~= unknown or b.Mode == "Always"
            if entry.Visible then
                entry.KeyName.Text = b.Mode == "Always" and "Always" or b.Value.Name:gsub("(%l)(%u)", "%1 %2")
                entry.Action.Text = b.Name
                actionWidth = math.max(actionWidth, measure(entry.Action, 10000).X)
                keyWidth = math.max(keyWidth, measure(entry.KeyName, 10000).X + 5)
            end
        end
        -- Keep the shortcut and status columns aligned. Wrap unusually long actions.
        local width = math.clamp(actionWidth + keyWidth + 77, 208, math.max(300, g.AbsoluteSize.X - 40))
        local available = width - keyWidth - 70
        local top = 34
        local function position(entry, action, shortcut)
            local height = math.max(23, measure(action, available - 3).Y + 8)
            entry.Position = UDim2.fromOffset(5, top)
            entry.Size = UDim2.fromOffset(width - 10, height)
            local y = action.Parent == keys and top or 0
            local x = action.Parent == keys and 5 or 0
            action.TextWrapped = true
            action.Position = UDim2.fromOffset(x + 8, y)
            action.Size = UDim2.fromOffset(available, height)
            shortcut.Position = UDim2.fromOffset(x + width - keyWidth - 52, y)
            shortcut.Size = UDim2.fromOffset(keyWidth, height)
            top += height + 2
        end
        position(keys.BindingRow, keys.Action, keys.KeyName)
        showActive(keys.BindingRow, m.Visible)
        for _, b in keybinds do
            if b.Entry.Visible then
                position(b.Entry, b.Entry.Action, b.Entry.KeyName)
                indicate(b)
            end
        end
        keys.Size = UDim2.fromOffset(width, top + 3)
        fitHud()
    end
    refreshKeyList = updateList
    g:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateList)
    m:GetPropertyChangedSignal("Visible"):Connect(function()
        if g.Parent then
            showActive(keys.BindingRow, m.Visible)
        end
    end)
    local function binding(row, name, id, button, initial, mode, trigger, readActive, changeKey, owner)
        local entry = keys.BindingRow:Clone()
        entry.Name = "Bind_" .. id
        for _, source in { keys.Action, keys.KeyName } do
            local text = source:Clone()
            text.Position = UDim2.fromOffset(source == keys.Action and 6 or 115, 1)
            text.Size = UDim2.fromOffset(source == keys.Action and 108 or 77, 20)
            text.Parent = entry
        end
        entry.Parent = keys
        local b = {
            Name = name,
            Id = id,
            Entry = entry,
            Value = keyCode(initial),
            Mode = mode or "Toggle",
            Active = false,
            Flashing = false,
            Pulse = 0,
            ReadActive = readActive,
        }
        function b:Indicate(active)
            if self.Mode == "Press" and active then
                self.Pulse += 1
                local id = self.Pulse
                self.Flashing = true
                task.delay(0.4, function()
                    if self.Pulse == id and entry.Parent then
                        self.Flashing = false
                        indicate(self)
                    end
                end)
            end
            if entry.Parent then
                indicate(self)
            end
        end
        function b:Draw()
            local assigned = self.Value ~= unknown or self.Mode == "Always"
            button.Visible = changeKey ~= nil or capture == self or assigned
            local text = self.Value == unknown and "None" or self.Value.Name
            if self.Mode == "Always" then
                text = "Always"
            end
            button.Text = capture == self and "[...]" or "[" .. text .. "]"
            row:SetAttribute("BindMode", self.Mode)
            if owner then
                owner.Mode = self.Mode
            end
            updateList()
        end
        function b:Trigger(on, silent)
            self.Active = on
            trigger(on, silent)
            if not owner or silent then
                self:Indicate(on)
            end
        end
        function b:SetMode(nextMode: string, silent)
            assert(allowedModes[nextMode], "Unknown keybind mode")
            local previous = self.Mode
            self.Flashing = false
            self.Mode = nextMode
            self:Draw()
            if nextMode == "Always" then
                self:Trigger(true, silent)
            elseif previous == "Always" or nextMode == "Hold" or (previous == "Hold" and self.Active) then
                self:Trigger(false, silent)
            end
        end
        function b:Set(value, silent)
            local code = keyCode(value)
            if self.Mode == "Hold" and self.Active then
                self:Trigger(false, silent)
            end
            if code == unknown and self.Mode == "Always" then
                self:SetMode("Toggle", silent)
            end
            self.Value = code
            if changeKey then
                changeKey(code, silent)
            end
            self:Draw()
        end
        function b:Capture()
            close()
            changing = false
            key.Text = "[" .. state.key .. "]"
            capture = self
            self:Draw()
            notify("Press a key • Esc to cancel")
        end
        function b:Menu()
            local assigned = self.Value ~= unknown or self.Mode == "Always"
            local actions = assigned and { "Edit Keybind", "Change Mode", "Remove Keybind" }
                or { "Add Keybind" }
            choose(row, actions, function(action)
                if action == "Change Mode" then
                    choose(row, modes, function(value)
                        self:SetMode(value)
                    end, self.Mode)
                    for _, option in popup:GetChildren() do
                        if option:IsA("TextButton") and option.Name == self.Mode .. "Option" then
                            option.Text = option.Text .. "  •"
                        end
                    end
                elseif action == "Remove Keybind" then
                    self:Set(unknown)
                else
                    self:Capture()
                end
            end, true)
        end
        function b:Press()
            if self.Mode == "Always" then
                return
            end
            if self.Mode == "Press" then
                self:Trigger(true)
                self.Active = false
                if owner then
                    owner.Active = false
                end
            elseif self.Mode == "Hold" then
                self:Trigger(true)
            elseif readActive then
                self:Trigger(not readActive())
            else
                self:Trigger(not self.Active)
            end
        end
        table.insert(keybinds, b)
        if row:IsA("GuiButton") then
            row.MouseButton2Click:Connect(function()
                b:Menu()
            end)
        else
            row.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton2 then
                    b:Menu()
                end
            end)
        end
        button.MouseButton2Click:Connect(function()
            b:Menu()
        end)
        button.Activated:Connect(function()
            b:Capture()
        end)
        b:Draw()
        if b.Mode == "Always" then
            b:Trigger(true)
        end
        return b
    end
    local function toggleBinding(row, name, id, trigger, readActive)
        local button = key:Clone()
        button.Name = "Shortcut"
        button.ZIndex = row.ZIndex + 2
        button.Parent = row.SubElements
        return binding(row, name, id, button, unknown, "Toggle", trigger, readActive, nil, nil)
    end
    for name, row in hudToggles do
        toggleBinding(row, name, "hud:" .. name, function(on)
            state[name] = on
            render()
        end, function()
            return state[name]
        end)
    end
    function window:GetBindings()
        local result = {}
        for _, b in keybinds do
            result[b.Id] = { Key = b.Value, Mode = b.Mode }
        end
        return result
    end
    function window:LoadBindings(saved, silent)
        close()
        for _, b in keybinds do
            local item = saved[b.Id]
            if item then
                b:Set(item.Key, silent)
                b:SetMode(item.Mode, silent)
            end
        end
    end
    local function control(section, kind, args)
        local opts = params(args)
        local name = opts.Name or opts.Text or kind
        local flag = opts.Flag
        if not flag and kind ~= "Label" and kind ~= "Button" then
            flag = name
        end
        if flag then
            assert(not Library.Controls[flag], "Duplicate flag: " .. tostring(flag))
        end
        local row = prototypes[kind]:Clone()
        local inherited = row:FindFirstChild("Shortcut", true)
        if inherited then
            inherited:Destroy()
        end
        row.Name = name
        row.LayoutOrder = #section.Controls + 1
        local obj = { Instance = row, Name = name, Flag = flag, Type = kind, Value = nil, Binding = nil }
        local caption = row:FindFirstChild("Text")
        if kind == "Button" then
            caption = row.RealButton:FindFirstChild("Text")
        end
        caption.Text = name
        local initial = opts.Default
        local normalize = function(v)
            return v
        end
        local paint
        local function style(part)
            if part:IsA("GuiObject") or part:IsA("UIStroke") then
                local function track(prop)
                    local hex = part[prop]:ToHex()
                    for keyName, color in base do
                        if color:ToHex() == hex and keyName ~= "Hovered Element" then
                            bind(function()
                                part[prop] = colors[keyName]
                            end)
                            part[prop] = colors[keyName]
                            break
                        end
                    end
                end
                if part:IsA("UIStroke") then
                    track("Color")
                else
                    track("BackgroundColor3")
                    if part:IsA("TextLabel") or part:IsA("TextBox") or part:IsA("TextButton") then
                        track("TextColor3")
                    end
                end
            end
        end
        function obj:Set(value, silent)
            local nextValue = normalize(value)
            if kind == "Toggle" and row:GetAttribute("BindMode") == "Always" then
                nextValue = true
            end
            local changed = self.Value ~= nextValue
            self.Value = copy(nextValue)
            if flag then
                Library.Flags[flag] = copy(nextValue)
            end
            paint()
            if kind == "Toggle" and self.Binding then
                self.Binding:Indicate(self.Value)
            end
            if changed and not silent then
                if kind == "Keybind" then
                    call(opts.Changed or opts.OnChanged, nextValue)
                else
                    call(opts.Callback, copy(nextValue))
                end
            end
            return self
        end
        obj.SetValue = obj.Set
        function obj:Get()
            return copy(self.Value)
        end
        function obj:SetVisible(show)
            row.Visible = show
            return self
        end
        function obj:SetText(value)
            caption.Text = tostring(value)
            if self.Binding then
                self.Binding.Name = caption.Text
                updateList()
            end
            return self
        end
        if kind == "Toggle" then
            normalize = function(v)
                return v == true
            end
            paint = function()
                row.Indicator.Inline.Visible = obj.Value
                row.Indicator.Inline.BackgroundColor3 = colors.Accent
            end
            function obj:Toggle()
                return self:Set(not self.Value)
            end
            row.Activated:Connect(function()
                obj:Toggle()
            end)
        elseif kind == "Slider" then
            local lo, hi = opts.Min or 0, opts.Max or 100
            local step = opts.Step or 10 ^ -(opts.Decimals or 0)
            assert(hi > lo and step > 0, "Slider requires Max > Min and a positive Step")
            normalize = function(value)
                local v = math.clamp(tonumber(value) or lo, lo, hi)
                if v == hi then
                    return hi
                end
                return math.clamp(lo + math.round((v - lo) / step) * step, lo, hi)
            end
            paint = function()
                row.RealSlider.Accent.Size = UDim2.fromScale((obj.Value - lo) / (hi - lo), 1)
                row.Value.Text = string.format("%.9g", obj.Value) .. (opts.Suffix or "")
            end
            local function move(pos)
                local bar = row.RealSlider
                obj:Set(
                    lo
                        + (hi - lo)
                            * math.clamp(
                                (pos.X - bar.AbsolutePosition.X) / math.max(1, bar.AbsoluteSize.X),
                                0,
                                1
                            )
                )
            end
            row.RealSlider.InputBegan:Connect(function(i)
                if down(i) then
                    slide = move
                    move(i.Position)
                end
            end)
        elseif kind == "Button" then
            local button = row.RealButton
            local untilTime = 0
            function obj:Press()
                if opts.Confirm and os.clock() > untilTime then
                    untilTime = os.clock() + (opts.ConfirmTime or 3)
                    caption.Text = "Confirm?"
                    task.delay(opts.ConfirmTime or 3, function()
                        if caption.Parent and os.clock() >= untilTime then
                            caption.Text = name
                        end
                    end)
                    return
                end
                untilTime = 0
                caption.Text = name
                call(opts.Callback)
            end
            button.Activated:Connect(function()
                obj:Press()
            end)
            button.AutoButtonColor = true
            initial = name
            normalize = tostring
            paint = function()
                caption.Text = obj.Value
            end
        elseif kind == "Textbox" then
            local field = row.Background.Input
            field.PlaceholderText = opts.Placeholder or ""
            field.ClearTextOnFocus = false
            normalize = function(v)
                return tostring(v or "")
            end
            paint = function()
                if field.Text ~= obj.Value then
                    field.Text = obj.Value
                end
            end
            field.FocusLost:Connect(function()
                obj:Set(field.Text)
            end)
            if opts.Live then
                field:GetPropertyChangedSignal("Text"):Connect(function()
                    if field.Text ~= obj.Value then
                        obj:Set(field.Text)
                    end
                end)
            end
        elseif kind == "Label" then
            row.SubElements:Destroy()
            initial = initial or name
            normalize = tostring
            paint = function()
                caption.Text = obj.Value
            end
            obj.SetText = obj.Set
        elseif kind == "Colorpicker" then
            local button = row.SubElements.ColorpickerButton
            initial = initial or opts.Color or colors.Accent
            normalize = function(value)
                if type(value) == "string" then
                    value = Color3.fromHex(value)
                end
                assert(typeof(value) == "Color3", "Expected Color3 or hex")
                return value
            end
            initial = normalize(initial)
            paint = function()
                button.BackgroundColor3 = obj.Value
            end
            function obj:Open()
                pickColor(button, name, self, initial)
            end
            button.Activated:Connect(function()
                obj:Open()
            end)
        elseif kind == "Keybind" then
            local button = row.SubElements.KeyButton
            initial = initial or opts.Key
            normalize = keyCode
            obj.Active = false
            paint = function()
                if obj.Binding then
                    obj.Binding.Value = obj.Value
                    obj.Binding:Draw()
                end
            end
            function obj:Capture()
                obj.Binding:Capture()
            end
            function obj:Trigger(active)
                self.Active = active
                if self.Binding then
                    self.Binding:Indicate(active)
                end
                call(opts.Callback, active, self.Value)
            end
        elseif kind == "Listbox" or kind == "Dropdown" then
            local multi = opts.Multi == true
            local options = table.clone(opts.Items or opts.Values or {})
            local buttons = {}
            local panel
            normalize = function(value)
                if multi then
                    local result = {}
                    for _, item in type(value) == "table" and value or { value } do
                        if table.find(options, item) and not table.find(result, item) then
                            table.insert(result, item)
                        end
                    end
                    return result
                end
                return table.find(options, value) and value or ""
            end
            local function selectValue(v)
                if multi then
                    local values = obj:Get()
                    local index = table.find(values, v)
                    if index then
                        table.remove(values, index)
                    else
                        table.insert(values, v)
                    end
                    obj:Set(values)
                else
                    obj:Set(v)
                end
            end
            if kind == "Dropdown" then
                local button = row.RealDropdown
                function obj:Open()
                    if #options == 0 then
                        return
                    end
                    local labels = {}
                    for i, v in options do
                        local checked = multi and table.find(self.Value, v)
                        labels[i] = (checked and "✓ " or "") .. tostring(v)
                    end
                    choose(button, labels, function(v)
                        selectValue(options[table.find(labels, v)])
                    end)
                end
                button.Activated:Connect(function()
                    obj:Open()
                end)
                paint = function()
                    local value = multi and table.concat(obj.Value, ", ") or tostring(obj.Value)
                    button.Value.Text = value == "" and (opts.Placeholder or ".....") or value
                end
            else
                row.RealDropdown:Destroy()
                local height = opts.Height or 108
                row.Size = UDim2.new(1, 0, 0, height + 22)
                panel = Instance.new("ScrollingFrame")
                panel.Name = "Options"
                panel.BorderSizePixel = 0
                panel.ScrollBarThickness = 3
                panel.Position = UDim2.fromOffset(2, 20)
                panel.Size = UDim2.new(1, -4, 0, height)
                panel.Parent = row
                paint = function()
                    panel.BackgroundColor3 = colors.Content
                    for i, button in buttons do
                        local selected = multi and table.find(obj.Value, options[i])
                            or obj.Value == options[i]
                        button.TextColor3 = selected and colors.Accent or colors.Text
                        button.BackgroundColor3 = selected and colors["Hovered Element"] or colors.Element
                    end
                end
            end
            function obj:Refresh(items)
                if items then
                    options = table.clone(items)
                end
                self.Items = options
                if panel then
                    panel:ClearAllChildren()
                    table.clear(buttons)
                    for i, v in options do
                        local button = Instance.new("TextButton")
                        button.Text = tostring(v)
                        button.Font = Enum.Font.Code
                        button.TextSize = 14
                        button.BorderSizePixel = 0
                        button.Size = UDim2.new(1, -3, 0, 20)
                        button.Position = UDim2.fromOffset(0, (i - 1) * 21)
                        button.Parent = panel
                        buttons[i] = button
                        button.Activated:Connect(function()
                            selectValue(v)
                        end)
                    end
                    panel.CanvasSize = UDim2.fromOffset(0, #options * 21)
                end
                if self.Value ~= nil then
                    self:Set(self.Value, true)
                end
                return self
            end
            obj.SetItems = obj.Refresh
            obj:Refresh()
        end
        function obj:Draw()
            paint()
        end
        style(row)
        for _, part in row:GetDescendants() do
            style(part)
        end
        obj:Set(initial, true)
        if kind == "Toggle" then
            obj.Binding = toggleBinding(row, name, "toggle:" .. flag, function(on, silent)
                obj:Set(on, silent)
            end, function()
                return obj.Value
            end)
        elseif kind == "Keybind" then
            obj.Binding = binding(
                row,
                name,
                "key:" .. flag,
                row.SubElements.KeyButton,
                obj.Value,
                opts.Mode,
                function(on, silent)
                    if silent then
                        obj.Active = on
                    else
                        obj:Trigger(on)
                    end
                end,
                function()
                    return obj.Active
                end,
                function(code, silent)
                    obj:Set(code, silent)
                end,
                obj
            )
        end
        local default = obj:Get()
        function obj:Reset()
            return self:Set(default)
        end
        bind(paint)
        if flag then
            Library.Controls[flag] = obj
        end
        table.insert(section.Controls, obj)
        row.Parent = section.Content
        return obj
    end
    for _, kind in
        { "Toggle", "Slider", "Dropdown", "Button", "Textbox", "Label", "Colorpicker", "Keybind", "Listbox" }
    do
        Section[kind] = function(section, args)
            return control(section, kind, args)
        end
    end
    Section.ColorPicker = Section.Colorpicker
    Section.KeyBind = Section.Keybind
    Section.TextBox = Section.Textbox
    Section.ListBox = Section.Listbox
    watch(input.InputEnded, function(i)
        for _, b in keybinds do
            if b.Mode == "Hold" and b.Active and b.Value == i.KeyCode then
                b:Trigger(false)
            end
        end
    end)
    watch(input.WindowFocusReleased, function()
        cancelCapture()
        for _, b in keybinds do
            if b.Mode == "Hold" and b.Active then
                b:Trigger(false)
            end
        end
    end)

    watch(input.InputBegan, function(i)
        if down(i) then
            cancelCapture()
        end
        if (down(i) or i.UserInputType == Enum.UserInputType.MouseButton2) and popup then
            local d = Vector2.new(i.Position.X, i.Position.Y) - popup.AbsolutePosition
            if d.X < 0 or d.Y < 0 or d.X > popup.AbsoluteSize.X or d.Y > popup.AbsoluteSize.Y then
                close()
            end
        end
        if input:GetFocusedTextBox() or i.UserInputType ~= Enum.UserInputType.Keyboard then
            return
        end
        if capture then
            local target = capture
            capture = nil
            if i.KeyCode == Enum.KeyCode.Escape or i.KeyCode == Enum.KeyCode.Unknown then
                target:Draw()
            elseif i.KeyCode.Name == state.key then
                target:Draw()
                notify("That key opens the menu")
            elseif i.KeyCode == Enum.KeyCode.Backspace or i.KeyCode == Enum.KeyCode.Delete then
                target:Set(Enum.KeyCode.Unknown)
            else
                target:Set(i.KeyCode)
            end
            return
        end
        if not changing and i.KeyCode ~= Enum.KeyCode.Unknown then
            for _, b in keybinds do
                if b.Value == i.KeyCode then
                    b:Press()
                end
            end
        end
        if changing then
            if i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode ~= Enum.KeyCode.Unknown then
                state.key = i.KeyCode.Name
            end
            changing = false
            render()
        elseif i.KeyCode.Name == state.key then
            toggle()
        end
    end)
    local elapsed, frames = 0, 0
    watch(game:GetService("RunService").RenderStepped, function(dt)
        elapsed += dt
        frames += 1
        if elapsed < state["Refresh Rate"] then
            return
        end
        updateMark(math.round(frames / elapsed), math.round(me:GetNetworkPing() * 1000))
        elapsed = 0
        frames = 0
    end)
    g.Destroying:Connect(function()
        for _, c in connections do
            c:Disconnect()
        end
        for _, c in teams do
            c:Disconnect()
        end
    end)
    render()
    g:SetAttribute("Ready", true)
    return window
end

function Library:Exit()
    local old = self.Gui
    self.Gui = nil
    self.CurrentWindow = nil
    table.clear(self.Flags)
    table.clear(self.Controls)
    if old then
        old:Destroy()
    end
end

function Library:Window(options)
    if self.Gui and self.Gui.Parent then
        return self.CurrentWindow
    end
    options = type(options) == "string" and { Name = options } or options or {}
    local player = assert(game:GetService("Players").LocalPlayer, "LarpSense requires a client")
    local parent = options.Parent or assert(player:WaitForChild("PlayerGui", 15), "PlayerGui unavailable")
    local nodes = build()
    local gui = nodes[1]
    gui:SetAttribute("LarpSenseClient", true)
    table.clear(self.Flags)
    table.clear(self.Controls)
    local ok, window = pcall(function()
        gui.Enabled = false
        gui.Parent = parent
        hudDrag(gui)
        return runtime(gui, nodes, options)
    end)
    if not ok then
        gui:Destroy()
        error(window, 0)
    end
    for _, old in parent:GetChildren() do
        if old ~= gui and old.Name == "LarpSense" and old:GetAttribute("LarpSenseClient") then
            old:Destroy()
        end
    end
    self.Gui = gui
    self.CurrentWindow = window
    gui.Destroying:Connect(function()
        if self.Gui == gui then
            self.Gui = nil
            self.CurrentWindow = nil
            table.clear(self.Flags)
            table.clear(self.Controls)
        end
    end)
    gui.Enabled = true
    return window
end

function Library:SetVisible(value)
    assert(self.CurrentWindow, "Create a window first"):SetOpen(value)
end
function Library:Toggle()
    assert(self.CurrentWindow, "Create a window first"):Toggle()
end
function Library:Notification(opts)
    local win = assert(self.CurrentWindow, "Create a window first")
    if type(opts) == "string" then
        opts = { Name = opts }
    end
    return win.Notify(opts.Name or opts.Text or opts.Message or "", opts.Duration or opts.Time, opts.Title)
end
function Library:GetConfig()
    local values = {}
    for flag, obj in self.Controls do
        values[flag] = obj:Get()
    end
    if self.CurrentWindow then
        values.__LarpSenseBindings = self.CurrentWindow:GetBindings()
    end
    return values
end
function Library:LoadConfig(values, silent)
    if self.CurrentWindow and values.__LarpSenseBindings then
        self.CurrentWindow:LoadBindings(values.__LarpSenseBindings, silent)
    end
    for flag, value in values do
        local obj = self.Controls[flag]
        if obj then
            obj:Set(value, silent)
        end
    end
end
return Library
