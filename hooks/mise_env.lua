local options = require("lib/options")

local function set_env(env_vars, key, value)
    local str_value = tostring(value)
    env.setenv(key, str_value)
    table.insert(env_vars, { key = key, value = str_value })
end

function PLUGIN:MiseEnv(ctx)
    local env_vars = {}

    if options.enabled(options.get(ctx, "skip_deps")) then
        set_env(env_vars, "LUA_SKIP_DEPS", 1)
    end

    if options.enabled(options.get(ctx, "verbose")) then
        set_env(env_vars, "LUA_VERBOSE", 1)
    end

    return env_vars
end