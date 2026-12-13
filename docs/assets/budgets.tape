# README response-time budget screenshot. The overlay is a short table, so
# this tape uses a shorter frame than screenshots.tape.
#
# Driven by scripts/capture-screenshots.sh after the watch and runs frames.

Require ttyd
Require ffmpeg

Output "/tmp/agentfs-budgets.gif"

Set Shell "bash"
Set FontFamily "Menlo"
Set FontSize 13
Set Width 1600
Set Height 330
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
Sleep 6s
Type "b"
Sleep 1s
Screenshot "docs/assets/budgets.png"
Escape
Sleep 200ms
Type "q"
Sleep 500ms
