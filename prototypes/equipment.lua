data:extend
({
    {
        type = "electric-energy-interface-equipment",
        name = "h3-magneto-gauntlets-equipment",
        sprite =
        {
            filename = "__h3-equipment__/graphics/equipment/h3-magneto-gauntlets-equipment.png",
            width = 192,
            height = 64,
            priority = "medium",
            scale = 0.5
        },
        shape =
        {
            width = 3,
            height = 1,
            type = "full"
        },
        energy_source =
        {
            type = "electric",
            buffer_capacity = "120kJ",
            input_flow_limit = "240kW",
            usage_priority = "primary-input"
        },
        energy_usage = settings.startup["h3-magneto-gauntlets-equipment-power"].value,
        categories = { "armor" },
        show_power_usage_in_tooltip = true,
        show_stored_energy_in_tooltip = true,
        custom_tooltip_fields =
        {
            {
                name = "Reach distance",
                value = tostring(settings.startup["h3-magneto-gauntlets-equipment-reach"].value),
                quality_values = {}
            },
        },
    },
    {
        type = "electric-energy-interface-equipment",
        name = "h3-portable-assembler-equipment",
        sprite =
        {
            filename = "__h3-equipment__/graphics/equipment/h3-portable-assembler-equipment.png",
            width = 128,
            height = 128,
            priority = "medium",
            scale = 0.5
        },
        shape =
        {
            width = 2,
            height = 2,
            type = "full"
        },
        energy_source =
        {
            type = "electric",
            buffer_capacity = "120kJ",
            input_flow_limit = "240kW",
            usage_priority = "primary-input"
        },
        energy_usage = settings.startup["h3-portable-assembler-equipment-power"].value,
        categories = { "armor" },
        show_power_usage_in_tooltip = true,
        show_stored_energy_in_tooltip = true,
        custom_tooltip_fields =
        {
            {
                name = "Crafting speed",
                value = tostring(settings.startup["h3-portable-assembler-equipment-crafting"].value),
                quality_values = {}
            },
        },
    },
    {
        type = "electric-energy-interface-equipment",
        name = "h3-neurotoxin-injector-equipment",
        sprite =
        {
            filename = "__h3-equipment__/graphics/equipment/h3-neurotoxin-injector-equipment.png",
            width = 128,
            height = 192,
            priority = "medium",
            scale = 0.5
        },
        shape =
        {
            width = 2,
            height = 3,
            type = "full"
        },
        energy_source =
        {
            type = "electric",
            buffer_capacity = "120kJ",
            input_flow_limit = "240kW",
            usage_priority = "primary-input"
        },
        energy_usage = settings.startup["h3-neurotoxin-injector-equipment-power"].value,
        categories = { "armor" },
        show_power_usage_in_tooltip = true,
        show_stored_energy_in_tooltip = true,
        custom_tooltip_fields =
        {
            {
                name = "Poison damage",
                value = tostring(settings.startup["h3-neurotoxin-injector-equipment-damage"].value),
                quality_values = {}
            },
        },
    },
})