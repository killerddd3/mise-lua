# mise-lua

![mise-lua](https://github.com/user-attachments/assets/xxx)

`mise-lua` is a [jdx/mise](https://github.com/jdx/mise) plugin for installing and managing Lua on Linux, macOS, and Windows.

## Features

- **Cross-platform**: Works on Windows, Linux, and macOS
- **Windows**: Uses LuaDist prebuilt binaries for fast installation
- **Linux/macOS**: Compiles from source with fallback to system package manager
- **Version management**: Install multiple Lua versions side by side

## Installation

```sh
# Install the plugin
mise plugin install lua https://github.com/username/mise-lua

# Install a specific version
mise use lua@5.5
mise use lua@5.4
mise use lua@latest
```

## Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `LUA_VERBOSE` | Show detailed build output | false |
| `LUA_SKIP_DEPS` | Skip dependency installation | false |

### Plugin Options

```toml
[env]
_.lua = { verbose = true, skip_deps = false }
```

## Usage

```sh
# List available Lua versions
mise ls-remote lua

# List installed Lua versions
mise ls lua

# Install latest Lua
mise use lua@latest

# Install specific version
mise use lua@5.4.4

# Check current Lua version
lua -v
```

## Building from Source

On Linux and macOS, Lua is compiled from source. Required dependencies are installed automatically, or you can skip with `LUA_SKIP_DEPS=1`.

## Debugging

```sh
# Enable verbose output
LUA_VERBOSE=1 mise use lua@5.5

# Skip dependency installation
LUA_SKIP_DEPS=1 mise use lua@5.5
```

## License

MIT
