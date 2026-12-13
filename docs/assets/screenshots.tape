# README terminal screenshots.
#
# Driven by scripts/capture-screenshots.sh (task screenshots). The workspace
# at /tmp/agentfs-demo is already filled by scripts/demo-agents.sh, including
# a full researcher run ring, before this tape starts.

Require ttyd
Require ffmpeg

Output "/tmp/agentfs-screenshots.gif"

Set Shell "bash"
Set FontFamily "Menlo"
Set FontSize 13
Set Width 1600
Set Height 640
Set Padding 8
Set WindowBar Colorful
Set CursorBlink false
Set TypingSpeed 1ms
Set Framerate 12
Set Theme { "name": "agentfs", "black": "#121212", "red": "#e06c75", "green": "#69d389", "yellow": "#e5c07b", "blue": "#61afef", "magenta": "#c678dd", "cyan": "#56b6c2", "white": "#d4d4d4", "brightBlack": "#6a6a6a", "brightRed": "#e06c75", "brightGreen": "#69d389", "brightYellow": "#e5c07b", "brightBlue": "#61afef", "brightMagenta": "#c678dd", "brightCyan": "#56b6c2", "brightWhite": "#ffffff", "background": "#121212", "foreground": "#d4d4d4", "selection": "#264f78", "cursor": "#d4d4d4" }

Hide
Type "./dist/agentfs /tmp/agentfs-demo"
Enter
Sleep 2s
Show

# Root listing is already open. Walk to agent-researcher, expand it, and rest
# the cursor on state.json so the preview holds the contract document.
Sleep 1s
Down@80ms 2
Sleep 200ms
Right
Sleep 800ms
Down@80ms 4
Sleep 1s
Screenshot "docs/assets/watch.png"

Type "R"
Sleep 1s
Screenshot "docs/assets/runs.png"

Escape
Sleep 200ms
Type "q"
Sleep 500ms
