#!/usr/bin/env bash
# Position and scale the monitors depending on the Samsung CRG9's state
# (PBP half mode vs full panel).
#
# Usage: handle-monitors.sh [saved|auto|full|half]
#   saved: (default) apply the branch recorded in the state file, or auto if
#          none. Config reloads re-apply the static rules in files/monitors.lua
#          and clobber runtime changes; monitors.lua re-runs this with "saved"
#          on the config.reloaded event so the runtime state survives.
#   auto:  ask Hyprland for the Samsung's preferred (native) mode and branch
#          on its width. Can misread transitional monitor states.
#   full:  whole panel, 5120x1440@120 at scale 1.25. Persists to the state file.
#   half:  PBP: highest-refresh 2560x1440 the monitor exposes, scale 4/3.
#          Persists to the state file.
#
# "prefer"/"preferred" is only used as a probe: picking by refresh rate can
# land on non-native modes (e.g. 3840x1080@120) that the monitor upscales and
# look fuzzy. Applications retry: at boot the Samsung (DP) can take a moment to
# expose its full mode list, and a failed hl.monitor() is silently ignored,
# leaving the monitor auto-placed and wrongly scaled.
#
# Dynamic config changes use `hyprctl eval` (Lua): `hyprctl keyword` is dead
# in Hyprland 0.57. hl.monitor() applies directly; dispatchers (workspace.move
# etc.) need hl.dispatch().
set -euo pipefail

MODE="${1:-saved}"

SAMSUNG='desc:Samsung Electric Company C49RG9x'
PHILIPS='desc:Philips Consumer Electronics Company PHL27E1N1100A UHB2620021431'
STATE_FILE="${XDG_STATE_HOME:-$HOME/.local/state}/hypr-monitors-mode"

# apply <output> <mode> <position> <scale>
apply() {
	hyprctl eval "hl.monitor({ output = \"$1\", mode = \"$2\", position = \"$3\", scale = \"$4\" })" >/dev/null
}

mode_now() {
	hyprctl monitors -j | jq -r '.[] | select(.description | contains("C49RG9x")) | "\(.width)x\(.height)"'
}

width_now() {
	hyprctl monitors -j | jq -r '.[] | select(.description | contains("C49RG9x")) | "\(.width)"'
}

# apply_set <samsung_mode> <want_width> <scale> <philips_x> — apply the Philips
# once, then apply and verify the Samsung by width, retrying up to 10 times
# with 2s sleeps. After a config reload the Samsung stays busy retraining the
# DP link for several seconds and short retry windows lose the race.
apply_set() {
	local want="$1" want_w="$2" scale="$3" px="$4"
	apply "$PHILIPS" "1920x1080@120" "${px}x0" "1"
	for _ in 1 2 3 4 5 6 7 8 9 10; do
		apply "$SAMSUNG" "$want" "0x1080" "$scale"
		sleep 2
		[ "$(width_now)" = "$want_w" ] && return 0
	done
	echo "handle-monitors: could not set $want on the Samsung" >&2
	return 1
}

if [ "$MODE" = "saved" ] && [ -r "$STATE_FILE" ]; then
	MODE=$(cat "$STATE_FILE")
fi

if [ "$MODE" = "auto" ] || [ "$MODE" = "saved" ]; then
	# Re-state the preferred (native) mode, then read the resulting width.
	apply "$SAMSUNG" preferred "0x1080" "1"
	width=$(hyprctl monitors -j | jq -r '.[] | select(.description | contains("C49RG9x")) | .width')
	[ -n "${width:-}" ] || exit 0
	if [ "$width" -ge 5120 ]; then MODE=full; else MODE=half; fi
fi

mkdir -p "$(dirname "$STATE_FILE")"
echo "$MODE" >"$STATE_FILE"

if [ "$MODE" = "full" ]; then
	# Full panel: native 5120x1440@120 at scale 1.25 -> 4096 logical px.
	# Philips centered at (4096 - 1920) / 2 = 1088.
	apply_set "5120x1440@119.97" "5120" "1.25" "1088"
else
	# PBP half: pin the highest-refresh 2560x1440 mode the monitor exposes
	# (99.946 in the classic PBP state, 59.95 in others; Hyprland falls back
	# gracefully if the exact refresh is missing).
	# Scale 4/3 gives 1920 logical px = 595mm * 3.227 px/mm, close to the
	# Philips' 3.2 px/mm density, so cursor crossings land on the same
	# physical point on both screens. The Philips' center sits physically
	# over the panel's center (the RIGHT edge of this PC's half), so its
	# left edge projects at 295mm * 3.227 = ~952.
	best=$(hyprctl monitors -j | jq -r '
		.[] | select(.description | contains("C49RG9x"))
		| .availableModes[] | select(startswith("2560x1440@"))
		| split("@")[1] | rtrimstr("Hz") | tonumber' | sort -n | tail -1)
	[ -n "${best:-}" ] || best=59.95
	apply_set "2560x1440@${best}" "2560" "1.3333" "952"
fi
