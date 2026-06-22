function PLUGIN:Available(ctx)
    local http = require("http")

    local resp, err = http.get({
        url = "https://www.lua.org/versions.html",
        headers = {
            ["User-Agent"] = "mise-lua",
        },
    })

    if err ~= nil or resp.status_code ~= 200 then
        error("Failed to fetch versions from lua.org: " .. tostring(err))
    end

    local result = {}
    for major, minor in resp.body:gmatch('<a href="#(%d+)%.(%d+)">%1%.%2</a>') do
        local version = major .. "." .. minor
        table.insert(result, { version = version })
    end

    return result
end
