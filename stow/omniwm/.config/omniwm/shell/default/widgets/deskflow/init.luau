local look = require("../lib/look")

local HELP = {
    connected = "Deskflow: conectado",
    disconnected = "Deskflow: desconectado",
    off = "Deskflow: no está en marcha",
}

-- The state is pushed by ~/.config/omniwm/scripts/deskflow-status via `omniwmctl shell set`.
function render(ctx)
    local state = (ctx.data.vars or {}).deskflow or "off"
    local connected = state == "connected"
    return look.bar(ctx, {
        help = HELP[state] or ("Deskflow: " .. state),
        look.glyph{ name = if connected then "cable.connector" else "cable.connector.slash",
            size = 14 * look.scale(ctx), color = if connected then "foreground" else "mutedForeground" },
    })
end
