-- Run this file in Real with LarpSense.lua in Real's workspace.
local loadLibrary, reason = loadstring(readfile("LarpSense.lua"), "LarpSense")
assert(loadLibrary, reason)
local Library = loadLibrary()
local window = Library:Window({ Name = "LarpSense" })
local showcase = window:Page({ Name = "Showcase" })
local workshop = window:Page({ Name = "Workshop" })

local main = showcase:Section({ Name = "Notification studio", Side = 1 })
local examples = showcase:Section({ Name = "Message templates", Side = 2 })
local inspector = showcase:MultiSection({ Name = "Inspector", Side = 2 })
local live = inspector:Section("Live values")
local help = inspector:Section("Shortcuts")

local status = live:Label("Preview enabled")
local category = live:Label("Category")
local length = live:Label("Length")
local function update()
    local flags = Library.Flags
    status:SetText(flags.enabled and "Preview enabled" or "Preview paused")
    category:SetText("Category   " .. flags.kind)
    length:SetText("Length     " .. tostring(utf8.len(flags.message) or #flags.message) .. " characters")
end

local enabled = main:Toggle({ Name = "Enable preview", Flag = "enabled", Default = true, Callback = update })
local kind = main:Dropdown({
    Name = "Category",
    Flag = "kind",
    Items = { "Info", "Success", "Reminder" },
    Default = "Info",
    Callback = update,
})
local message = main:Textbox({
    Name = "Message",
    Flag = "message",
    Placeholder = "Type a short message",
    Default = "Library ready",
    Live = true,
    Callback = update,
})
local function preview()
    if not enabled:Get() then
        window:Notification({ Name = "Enable preview first" })
        return
    end
    local body = message:Get()
    if body == "" then
        body = "Hello"
    end
    Library:Notification({ Title = "LarpSense • " .. kind:Get(), Message = body })
end
local shortcut = main:Keybind({
    Name = "Preview key",
    Flag = "previewKey",
    Default = Enum.KeyCode.K,
    Mode = "Press",
    Callback = function(active)
        if active then
            preview()
        end
    end,
})
local send = main:Button({ Name = "Show notification", Callback = preview })

local samples = {
    ["Welcome"] = { "Info", "Welcome back" },
    ["Task complete"] = { "Success", "Task complete" },
    ["Take a break"] = { "Reminder", "Take a break" },
    ["New message"] = { "Info", "New message" },
}
examples:Listbox({
    Name = "Select to fill the form",
    Flag = "template",
    Height = 85,
    Items = { "Welcome", "Task complete", "Take a break", "New message" },
    Callback = function(value)
        local sample = samples[value]
        if sample then
            kind:Set(sample[1])
            message:Set(sample[2])
            live:Turn()
        end
    end,
})

help:Label("Right-click a toggle")
help:Label("to add or edit its bind")
help:Label("Backspace    •  Clear key")
help:Label("Escape       •  Cancel")
help:Button({
    Name = "View live values",
    Callback = function()
        live:Turn()
    end,
})

local tools = workshop:Section({ Name = "Control methods", Side = 1 })
local extra = workshop:Section({ Name = "Category and list tools", Side = 2 })
local function button(parent, name, fn)
    return parent:Button({ Name = name, Callback = fn })
end
local function onShowcase(fn)
    showcase:Turn()
    inspector:Select("Live values")
    fn()
end
button(tools, "Toggle preview", function()
    onShowcase(function()
        enabled:Toggle()
    end)
end)
button(tools, "Open category menu", function()
    onShowcase(function()
        kind:Open()
    end)
end)
button(tools, "Rebind preview key", function()
    onShowcase(function()
        shortcut:Capture()
    end)
end)
button(tools, "Trigger preview key", function()
    shortcut:Trigger(true)
end)
button(tools, "Press preview button", function()
    send:Press()
end)

button(tools, "Show shortcuts", function()
    showcase:Select()
    help:Turn()
end)
local note = extra:TextBox({ Name = "Custom category", Flag = "custom", Placeholder = "Example: Update" })
local picks = extra:ListBox({
    Name = "Choose multiple",
    Flag = "picks",
    Multi = true,
    Height = 65,
    Items = { "Alpha", "Bravo", "Charlie" },
    Default = { "Alpha", "Charlie" },
})
extra:KeyBind({
    Name = "Hold for preview",
    Flag = "hold",
    Default = Enum.KeyCode.J,
    Mode = "Hold",
    Callback = function(active)
        if active then
            preview()
        end
    end,
})
button(extra, "Add category", function()
    local value = note:Get():match("^%s*(.-)%s*$")
    if value == "" then
        window.Notify("Enter a category first")
        return
    end
    local items = table.clone(kind.Items)
    if not table.find(items, value) then
        table.insert(items, value)
    end
    kind:SetItems(items)
    kind:Set(value)
    onShowcase(function()
        kind:Open()
    end)
end)
button(extra, "Rotate list order", function()
    local items = table.clone(picks.Items)
    table.insert(items, table.remove(items, 1))
    picks:Refresh(items)
end)

showcase:Turn()
inspector:Select(1)
update()
Library:Notification({ Message = "Showcase ready. Press K to preview." })
return Library
