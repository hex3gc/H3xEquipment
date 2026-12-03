data:extend
({
    {
        type = "recipe",
        name = "h3-magneto-gauntlets-equipment",
        enabled = false,
        energy_required = 10,
        ingredients =
        {
            { type = "item", name = "battery", amount = 16 },
            { type = "item", name = "copper-cable", amount = 32 },
            { type = "item", name = "steel-plate", amount = 6 },
            { type = "item", name = "long-handed-inserter", amount = 2 }
        },
        results = { { type = "item", name = "h3-magneto-gauntlets-equipment", amount = 1 } }
    },
    {
        type = "recipe",
        name = "h3-portable-assembler-equipment",
        enabled = false,
        energy_required = 10,
        ingredients =
        {
            { type = "item", name = "assembling-machine-2", amount = 2 },
            { type = "item", name = "fast-inserter", amount = 1 },
            { type = "item", name = "advanced-circuit", amount = 10 },

        },
        results = { { type = "item", name = "h3-portable-assembler-equipment", amount = 1 } }
    },
    {
        type = "recipe",
        name = "h3-neurotoxin-injector-equipment",
        enabled = false,
        energy_required = 30,
        ingredients =
        {
            { type = "item", name = "low-density-structure", amount = 5 },
            { type = "item", name = "processing-unit", amount = 20 },
            -- { type = "item", name = "poison-capsule", amount = 16 },
        },
        results = { { type = "item", name = "h3-neurotoxin-injector-equipment", amount = 1 } }
    },
})