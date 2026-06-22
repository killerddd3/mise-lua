function PLUGIN:EnvKeys(ctx)
    local sdkInfo = ctx.sdkInfo["lua"]
    local installDir = sdkInfo.path

    local envs = {}

    if RUNTIME.osType == "windows" then
        table.insert(envs, {
            key = "PATH",
            value = installDir,
        })
    else
        table.insert(envs, {
            key = "PATH",
            value = installDir .. "/bin",
        })
    end

    return envs
end