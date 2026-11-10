local look = require("../lib/look")

local BUNDLE = "com.tinyspeck.slackmacgap"
local GLYPH = "\u{F04B1}"
local FONT = "FiraCode Nerd Font Propo"
local WORKSPACE = "9"

-- Slack's Dock badge is a count for mentions and DMs, or "•" for other unread messages.
function render(ctx)
    local badge = (ctx.data.badges or {})[BUNDLE]
    local unread = badge ~= nil and badge ~= ""
    local props = {
        onClick = "switch-workspace " .. WORKSPACE,
        help = if unread then "Slack: " .. badge .. " sin leer" else "Slack: nada sin leer",
        look.text{ text = GLYPH, font = FONT, size = look.px(ctx, "workspaceIcon"),
            color = if unread then "foreground" else "mutedForeground" },
    }
    if unread then
        props[#props + 1] = look.text{ text = badge, size = look.px(ctx, "text"), weight = "semibold", color = "badge" }
    end
    return look.bar(ctx, props)
end
