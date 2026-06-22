PLUGIN = {
    name = "lua",
    version = "0.1.0",
    homepage = "https://github.com/killerdddd3/mise-lua",
    license = "MIT",
    description = "Lua version manager plugin for mise",
    minRuntimeVersion = "0.3.2",
    notes = {
        "Windows: Uses LuaDist prebuilt binaries from SourceForge",
        "Linux/macOS: Compiles from source with fallback to system package manager",
        "Versions: Fetched dynamically from lua.org/versions.html",
    },
}