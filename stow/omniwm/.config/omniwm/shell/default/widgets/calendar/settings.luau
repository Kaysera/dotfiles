-- SPDX-License-Identifier: GPL-2.0-only
-- Copyright (C) 2026 OmniNull — https://github.com/OmniNull/OmniWM

return {
    options = {
        agendaEvents = {
            type = "number",
            title = "Upcoming events shown",
            default = 6,
            min = 1,
            max = 12,
            step = 1,
        },
        maxWidth = {
            type = "number",
            title = "Maximum title width",
            default = 100,
            min = 40,
            max = 400,
            step = 10,
        },
        nextEventLead = {
            type = "number",
            title = "Show the next event this many minutes before it starts",
            default = 5,
            min = 0,
            max = 30,
            step = 1,
        },
    },
}
