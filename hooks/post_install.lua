local env = require("lib/env")
local prebuilt = require("lib/prebuilt")
local source_lua = require("lib/source_lua")
local tools = require("lib/tools")
local messages = require("lib/messages")

function PLUGIN:PostInstall(ctx)
    local sdkInfo = ctx.sdkInfo["lua"]
    local version = sdkInfo.version
    local sdkPath = sdkInfo.path

    tools.print_verbose("PostInstall: version=" .. version .. ", path=" .. sdkPath)

    if RUNTIME.osType == "windows" then
        prebuilt.install(sdkPath, version)
    else
        local ok, err = pcall(function()
            source_lua.install(sdkPath, version)
        end)

        if not ok then
            tools.print_warning("Source build failed: " .. tostring(err))
            pcall(function()
                source_lua.fallback_install(version)
            end)
        end
    end
end