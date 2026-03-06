-- main.lua
local autoUpdate = require("lib/autoupdate")
local version    = require("version")

autoUpdate(
    version,
    "MarkinoTeck/GTNH-AE2-CPU-TRACKING",
    "ComputerCode"
)

local Config = require("lib/config")
local Setup  = require("src/setup")
local Loop   = require("src/loop")

local DEFAULTS = {
    mondoId = nil,
    url     = nil,
}

local conf = Config.new("/etc/config.cfg", DEFAULTS)

-- init configs
Setup.run(conf)

-- loop
Loop.init(conf)
Loop.run()
