local env = require("lib/env")
local tools = require("lib/tools")
local messages = require("lib/messages")

local source_lua = {}

local VERBOSE = env.VERBOSE
local QUIET = env.QUIET

local function shell_quote(value)
    return "'" .. tostring(value):gsub("'", "'\"'\"'") .. "'"
end

function source_lua.install(sdkPath, version)
    tools.print_info("Building Lua " .. version .. " from source...")

    local configure_cmd = string.format(
        "./configure --prefix=%s",
        shell_quote(sdkPath)
    )

    tools.print_verbose("Running configure: " .. configure_cmd)
    local status = os.execute("cd " .. shell_quote(sdkPath) .. " && " .. configure_cmd .. QUIET)
    if status ~= 0 and status ~= true then
        error(
            "Failed to configure Lua.\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    tools.print_info("Compiling Lua (this may take a few minutes)...")
    local make_cmd = "make -j$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 2)"
    status = os.execute("cd " .. shell_quote(sdkPath) .. " && " .. make_cmd .. QUIET)
    if status ~= 0 and status ~= true then
        error(
            "Failed to build Lua.\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    tools.print_info("Installing Lua...")
    status = os.execute("cd " .. shell_quote(sdkPath) .. " && make install" .. QUIET)
    if status ~= 0 and status ~= true then
        error(
            "Failed to install Lua.\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    local lua_bin
    if RUNTIME.osType == "windows" then
        lua_bin = sdkPath .. "\\lua.exe"
    else
        lua_bin = sdkPath .. "\\bin\\lua"
    end

    if not tools.verify_executable(lua_bin, "-v") then
        error(
            "Lua installation verification failed.\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    tools.print_info("Lua installation complete!")
end

function source_lua.fallback_install(version)
    tools.print_info("Source build failed, trying system package manager...")

    local install_cmd
    if RUNTIME.osType == "darwin" then
        install_cmd = "brew install lua"
    else
        install_cmd = "apt-get install -y lua"
    end

    local status = os.execute(install_cmd)
    if status ~= 0 and status ~= true then
        error(
            "Failed to install Lua from system package manager.\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    tools.print_info("Lua installed via system package manager.")
end

return source_lua