local env = require("lib/env")
local messages = require("lib/messages")

local tools = {}

local VERBOSE = env.VERBOSE
local QUIET = env.QUIET

local PATH_SEP = package.config:sub(1, 1)

local function join_path(...)
    return table.concat({ ... }, PATH_SEP)
end

function tools.join_path(...)
    return join_path(...)
end

function tools.download_file(url, dest_path)
    local cmd
    if RUNTIME.osType == "windows" then
        cmd = string.format(
            'powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri %s -OutFile %s"',
            '"' .. url .. '"',
            '"' .. dest_path .. '"'
        )
    else
        cmd = string.format("curl -fsSL '%s' -o '%s'", url, dest_path)
    end

    local status = os.execute(cmd)
    if status ~= 0 and status ~= true then
        return nil
    end
    return dest_path
end

function tools.extract_zip(zip_path, dest_dir)
    if RUNTIME.osType == "windows" then
        local cmd = string.format(
            'powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path %s -DestinationPath %s -Force"',
            '"' .. zip_path .. '"',
            '"' .. dest_dir .. '"'
        )
        os.execute(cmd)
    else
        os.execute(string.format("unzip -q '%s' -d '%s'", zip_path, dest_dir))
    end
end

function tools.verify_executable(exe_path, version_arg)
    local cmd
    if RUNTIME.osType == "windows" then
        cmd = '"' .. exe_path .. '" ' .. version_arg .. ' > NUL 2>&1'
    else
        cmd = '"' .. exe_path .. '" ' .. version_arg .. ' > /dev/null 2>&1'
    end

    local ok, why, code = os.execute(cmd)
    if not ok or (why and (why ~= "exit" or code ~= 0)) or ok == nil then
        return false
    end
    return true
end

function tools.print_verbose(msg)
    if VERBOSE then
        print(msg)
    end
end

function tools.print_info(msg)
    print(messages.info(msg))
end

function tools.print_error(msg)
    io.stderr:write(messages.error(msg))
end

function tools.print_warning(msg)
    io.stderr:write(messages.warning(msg))
end

return tools