local messages = {}

function messages.verbose_tip(version)
    return "\n💡 Tip: Run with LUA_VERBOSE=1 for more details."
end

function messages.see(anchor)
    return "\n📖 See: https://github.com/username/mise-lua#" .. anchor
end

function messages.error(msg)
    return "\27[91mError:\27[0m " .. msg .. "\n"
end

function messages.warning(msg)
    return "\27[93mWarning:\27[0m " .. msg .. "\n"
end

function messages.info(msg)
    return "\27[96mInfo:\27[0m " .. msg .. "\n"
end

return messages