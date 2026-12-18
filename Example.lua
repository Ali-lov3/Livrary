local Blossom = loadstring(readfile("Library.lua"))()

local Window = Blossom.new({ Title = "Blossom", Script = "blossom.lua", Build = "operation one" })

Window:Category("Combat")
local Rage = Window:Tab({ Name = "Rage", Icon = "crosshair" })
local Legit = Window:Tab({ Name = "Legit", Icon = "mouse-pointer-2" })

Window:Category("Visuals")
local Players = Window:Tab({ Name = "Players", Icon = "users" })
local World = Window:Tab({ Name = "World", Icon = "globe" })

Window:Category("Misc")
local Misc = Window:Tab({ Name = "Misc", Icon = "wrench" })

local Main = Rage:Section({ Name = "Main", Icon = "bot", Side = 1 })
Main:Toggle({ Name = "Enabled", Default = true, Keybind = Enum.KeyCode.C, Callback = print })

local Aim = Rage:Section({ Name = "Aim", Icon = "target", Side = 2 })
Aim:Slider({ Name = "FOV", Default = 90, Min = 0, Max = 180, Callback = print })

local Esp = Players:Section({ Name = "ESP", Icon = "eye", Side = 1 })
Esp:Toggle({ Name = "Boxes", Default = false, Callback = print })

local Sky = World:Section({ Name = "Sky", Icon = "cloud-sun", Side = 1 })
Sky:Toggle({ Name = "Custom Sky", Default = false, Callback = print })

local Tools = Misc:Section({ Name = "Tools", Icon = "hammer", Side = 1 })
Tools:Button({ Name = "Rejoin", Callback = function() print("rejoin") end })
