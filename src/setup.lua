-- src/setup.lua
local io = require("io")

local Setup = {}

-- Prompt for a non-empty string
local function prompt(label, minLen)
    minLen = minLen or 1
    while true do
        io.write(label)
        local input = io.read("*l")
        if input and #input >= minLen then
            return input
        end
        print("Invalid input, please try again.")
    end
end

-- Prompt for a yes/no boolean
local function promptBool(label, default)
    while true do
        local hint = default and "[Y/n]" or "[y/N]"
        io.write(label .. " " .. hint .. ": ")
        local input = io.read("*l")
        if not input or input == "" then
            return default
        end
        input = input:lower()
        if input == "y" or input == "yes" then return true end
        if input == "n" or input == "no"  then return false end
        print("Please enter y or n.")
    end
end

function Setup.run(conf)
    local changed = false

    -- mondoId
    if not conf:get("mondoId") or conf:get("mondoId") == "" then
        print("=== ME CRAFTING MONITOR SETUP ===")
        local mondoId = prompt("Enter mondo/world ID: ")
        conf:set("mondoId", mondoId)
        changed = true
    end

    -- Server URL
    if not conf:get("serverUrl") or conf:get("serverUrl") == "" then
        local url = prompt("Enter server URL [leave blank for default]: ", 0)
        if url == "" then
            url = "https://convexapi-ae2-opencomputers.lookitsmark.com/api/update"
        end
        conf:set("serverUrl", url)
        changed = true
    end

    if changed then
        conf:save()
        print("Configuration saved.")
        print("========================")
    end

    -- Print config summary
    print("--- Current Configuration ---")
    print("Mondo ID:        " .. tostring(conf:get("mondoId")))
    print("Server URL:      " .. tostring(conf:get("serverUrl")))
    print("-----------------------------")
    os.sleep(5)
end

return Setup
