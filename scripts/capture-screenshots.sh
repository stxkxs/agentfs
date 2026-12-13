#!/usr/bin/env bash
#
# Recapture the README terminal screenshots.
#
#   task screenshots
#
# Builds nothing: task screenshots compiles first. This script fills
# /tmp/agentfs-demo with scripts/demo-agents.sh, waits until the researcher
# has a full run ring, and runs docs/assets/screenshots.tape through vhs.

set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cd "$root"

ws=/tmp/agentfs-demo
tape=docs/assets/screenshots.tape
binary=dist/agentfs

if [[ ! -x $binary ]]; then
  printf '%s is missing; run task build first\n' "$binary" >&2
  exit 1
fi
if ! command -v vhs >/dev/null; then
  printf 'vhs is required; see https://github.com/charmbracelet/vhs\n' >&2
  exit 1
fi

rm -rf "$ws"
mkdir -p "$ws"

# The tape wants six researcher runs on screen. The shipped demo rewrites every
# two seconds, which is eight seconds per archived run. A quarter-second tick
# fills the ring without changing what is written.
demo=$(mktemp)
trap 'rm -f "$demo"; kill "$demo_pid" 2>/dev/null || true' EXIT
sed 's/^readonly TICK=2$/readonly TICK=0.25/' scripts/demo-agents.sh >"$demo"

bash "$demo" "$ws" >/tmp/agentfs-demo.log 2>&1 &
demo_pid=$!

runs="$ws/agent-researcher/runs"
ready=0
for _ in $(seq 1 80); do
  if [[ -d $runs ]]; then
    n=$(find "$runs" -mindepth 1 -maxdepth 1 -type d -name 'run-*' | wc -l | tr -d ' ')
    if [[ $n -ge 6 ]]; then
      ready=1
      break
    fi
  fi
  if ! kill -0 "$demo_pid" 2>/dev/null; then
    printf 'demo-agents.sh exited before the run ring filled; log:\n' >&2
    cat /tmp/agentfs-demo.log >&2
    exit 1
  fi
  sleep 0.5
done

if [[ $ready -ne 1 ]]; then
  printf 'researcher run ring did not fill in time; log:\n' >&2
  cat /tmp/agentfs-demo.log >&2
  exit 1
fi

# Switch to the shipped tick so the activity feed records a few seconds of
# ordinary writes rather than the fill rate used to complete the run ring.
kill "$demo_pid" 2>/dev/null || true
wait "$demo_pid" 2>/dev/null || true
bash scripts/demo-agents.sh "$ws" >/tmp/agentfs-demo.log 2>&1 &
demo_pid=$!
sleep 2

vhs "$tape"
vhs docs/assets/budgets.tape

kill "$demo_pid" 2>/dev/null || true
wait "$demo_pid" 2>/dev/null || true
demo_pid=
