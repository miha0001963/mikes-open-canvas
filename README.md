# Mike's Open Canvas

A spatial whiteboard workspace for development — infinite pan/zoom canvas with terminal tiles, file tiles, and AI agent integration.

## Installation

### macOS (Apple Silicon)

Download the latest DMG from the [Releases](../../releases/latest) page, or run:

```bash
curl -fsSL https://raw.githubusercontent.com/miha0001963/mikes-open-canvas/main/install.sh | bash
```

## Features

- Infinite pan/zoom canvas with dot grid
- Terminal tiles with tmux-backed session persistence
- File-backed note, code, image, video, PDF, and spreadsheet tiles
- Claude Code and Codex agent integration
- Iframe embeds for YouTube, Figma, remote PDFs, and webpages

## Requirements

- macOS 11.0+
- Apple Silicon (arm64)
- `tmux` installed (`brew install tmux`)
- Claude Code installed (`claude` on PATH)
