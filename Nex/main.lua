local PlayerManager   = require("core.player_manager")
local PrayerFlicker   = require("core.prayer_flicker")
local RotationManager = require("core.rotation_manager")

local player = PlayerManager.new()
local prayer = PrayerFlicker.new()
local rotation = RotationManager.new({
    name = "Nex Rotation",
    rotation = {} -- fill later
})

function OnFrame()
    player:update()
    player:manageHealth()
    player:managePrayer()

    prayer:update()
    rotation:execute()
end
