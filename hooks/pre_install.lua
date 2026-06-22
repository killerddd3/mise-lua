local env = require("lib/env")
local prebuilt = require("lib/prebuilt")
local source_lua = require("lib/source_lua")
local tools = require("lib/tools")

local SKIP_DEPS = env.SKIP_DEPS

local function shell_quote(value)
    return "'" .. tostring(value):gsub("'", "'\"'\"'") .. "'"
end

function PLUGIN:PreInstall(ctx)
    local version = ctx.version
    local releases = self:Available(ctx)

    if not releases or #releases == 0 then
        error("No releases available.")
    end

    if version == "latest" or version == "" then
        version = releases[1].version
    end

    local release = nil
    for _, r in ipairs(releases) do
        if r.version == version then
            release = r
            break
        end
    end

    if not release then
        error("Version not found: " .. version)
    end

    if RUNTIME.osType == "windows" then
        return {
            version = release.version,
        }
    else
        if not SKIP_DEPS then
            install_dependencies()
        end
        return {
            version = release.version,
            url = "https://www.lua.org/ftp/lua-" .. release.version .. ".tar.gz",
        }
    end
end

function install_dependencies()
    if RUNTIME.osType == "darwin" then
        local xcode_select = os.execute("xcode-select -p > /dev/null 2>&1")
        if xcode_select ~= 0 and xcode_select ~= true then
            tools.print_warning("Xcode Command Line Tools not found. Installing...")
            os.execute("xcode-select --install")
        end
    elseif RUNTIME.osType == "linux" then
        tools.print_info("Installing build dependencies...")
        local install_script = RUNTIME.pluginDirPath .. "/bin/install-dependencies.sh"
        local f = io.open(install_script, "r")
        if f then
            f:close()
            os.execute("chmod +x " .. shell_quote(install_script))
            local status = os.execute("sh " .. shell_quote(install_script))
            if status ~= 0 and status ~= true then
                tools.print_warning("Dependency installation failed, but continuing...")
            end
        end
    end
end
