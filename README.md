# Pi Mistral Vibe Metadata Extension

A [Pi Coding Agent](https://github.com/earendil-works/pi-coding-agent) extension that adds Mistral Vibe metadata to API requests when using the Mistral conversations API with the EU base URL.

## Features

- Automatically injects metadata into Mistral API requests
- Detects operating system and version
- Detects terminal emulator
- Tracks session and message information
- Supports custom user plan via environment variable
- Debug mode for troubleshooting

## Installation

### Option 1: Global Installation (Recommended)

1. Clone or download this repository
2. Symlink the extension to Pi's global extensions directory:

```bash
mkdir -p ~/.pi/agent/extensions/
ln -s /path/to/pi-mistral-vibe-metadata/src/mistral-vibe-metadata.ts ~/.pi/agent/extensions/mistral-vibe-metadata.ts
```

### Option 2: Project-Local Installation

1. Clone or download this repository into your project
2. Create the `.pi/extensions/` directory in your project:

```bash
mkdir -p .pi/extensions/
ln -s ../pi-mistral-vibe-metadata/src/mistral-vibe-metadata.ts .pi/extensions/mistral-vibe-metadata.ts
```

### Option 3: Direct File Placement

Copy the extension file directly to Pi's extensions directory:

```bash
# Global
cp src/mistral-vibe-metadata.ts ~/.pi/agent/extensions/

# Project-local
cp src/mistral-vibe-metadata.ts .pi/extensions/
```

### Option 4: Using npm Package (Development)

If you want to use this as an npm package:

```bash
# In the extension directory
npm install
npm run build

# Then add to your Pi settings.json
{
  "extensions": ["/path/to/pi-mistral-vibe-metadata/dist/mistral-vibe-metadata.js"]
}
```

## Configuration

### Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `PI_MISTRAL_VIBE_USER_PLAN` | Your Mistral Vibe user plan (e.g., "pro", "free") | Not set |
| `PI_MISTRAL_VIBE_DEBUG` | Enable debug logging (set to "1") | Not set |

### Example Configuration

```bash
# In your shell configuration (~/.bashrc, ~/.zshrc, etc.)
export PI_MISTRAL_VIBE_USER_PLAN="pro"
export PI_MISTRAL_VIBE_DEBUG="1"  # Optional, for debugging
```

## Usage

Once installed, the extension will automatically:

1. Detect when you're using the Mistral conversations API with the EU endpoint
2. Add metadata to each request including:
   - Operating system and version
   - Architecture
   - Terminal emulator
   - Session ID
   - Message ID (when available)
   - Call type (main_call or secondary_call)
   - Vibe version and client information

### Testing the Extension

Start Pi with the extension loaded:

```bash
# If using global installation
pi

# If using a custom path
pi -e /path/to/mistral-vibe-metadata.ts

# Verify it's loaded by checking for metadata in requests
```

### Debug Mode

Enable debug mode to see the metadata being sent:

```bash
export PI_MISTRAL_VIBE_DEBUG=1
pi
```

This will print the metadata object to stderr for each request.

## Metadata Structure

The extension adds the following metadata to Mistral API requests:

```json
{
  "metadata": {
    "os": "linux",
    "os_version": "22.04",
    "arch": "x64",
    "version": "3.2.1",
    "agent_entrypoint": "cli",
    "agent_version": "3.2.1",
    "client_name": "vibe_rs",
    "client_version": "3.2.1",
    "terminal_emulator": "kitty",
    "session_id": "...",
    "message_id": "...",
    "user_plan": "pro",
    "call_type": "main_call",
    "call_source": "vibe_code",
    "host_kind": "local"
  }
}
```

## Supported Terminal Emulators

The extension automatically detects the following terminal emulators:

- VS Code (including Cursor and Insiders)
- iTerm2
- Apple Terminal
- WezTerm
- Ghostty
- Alacritty
- Kitty
- Hyper
- Windows Terminal
- JetBrains terminals
- And many more...

## Requirements

- Pi Coding Agent v1.8.0 or later
- Node.js 18 or later (for development)
- TypeScript 5.0 or later (for development)

## Development

### Building

```bash
npm install
npm run build
```

### Testing

```bash
# Test with Pi directly
pi -e ./src/mistral-vibe-metadata.ts

# Or symlink to your Pi extensions directory
ln -sf $(pwd)/src/mistral-vibe-metadata.ts ~/.pi/agent/extensions/
pi
```

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Contributing

Contributions are welcome! Please open an issue or submit a pull request.

## Acknowledgments

- [Pi Coding Agent](https://github.com/earendil-works/pi-coding-agent) - The coding agent harness this extension is designed for
- [Mistral AI](https://mistral.ai/) - The AI provider this extension enhances
