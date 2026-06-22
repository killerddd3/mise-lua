local tools = require("lib/tools")
local messages = require("lib/messages")

local prebuilt = {}

function prebuilt.get_url(version)
    local url_template = "https://sourceforge.net/projects/luabinaries/files/%s/Tools%%20Executables/lua-%s_Win64_bin.zip"
    return string.format(url_template, version, version)
end

function prebuilt.get_mirror_url(version)
    local url_template = "https://zenlayer.dl.sourceforge.net/project/luabinaries/%s/Tools%%20Executables/lua-%s_Win64_bin.zip"
    return string.format(url_template, version, version)
end

function prebuilt.get_install_dir(version)
    return RUNTIME.installDir
end

function prebuilt.install(sdkPath, version)
    tools.print_info("Installing Lua " .. version .. " from LuaDist binaries...")

    local install_dir = prebuilt.get_install_dir(version)
    local temp_zip = install_dir .. "\\lua-" .. version .. "_Win64_bin.zip"

    local zip_url = prebuilt.get_url(version)
    tools.print_verbose("Downloading from: " .. zip_url)

    local zip_path = tools.download_file(zip_url, temp_zip)
    if not zip_path then
        tools.print_warning("Primary download failed, trying mirror...")
        zip_url = prebuilt.get_mirror_url(version)
        zip_path = tools.download_file(zip_url, temp_zip)
    end

    if not zip_path then
        error(
            "Failed to download LuaDist binary for version " .. version .. ".\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    tools.print_verbose("Extracting to: " .. install_dir)
    tools.extract_zip(zip_path, install_dir)

    local lua_exe = install_dir .. "\\lua.exe"
    if not tools.verify_executable(lua_exe, "--version") then
        error(
            "Lua installation verification failed.\n" ..
            messages.verbose_tip(version) ..
            messages.see("debugging")
        )
    end

    os.remove(temp_zip)
    tools.print_info("Lua installation complete!")
end

return prebuilt