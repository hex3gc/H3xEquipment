data:extend
({
    {
        type = "technology",
        name = "h3-magneto-gauntlets-equipment",
        icon = "__h3-equipment__/graphics/technology/h3-magneto-gauntlets-equipment.png",
        icon_size = 256,
        effects =
        {
            {
                type = "unlock-recipe",
                recipe = "h3-magneto-gauntlets-equipment"
            }
        },
        unit =
        {
            count = 50,
            ingredients =
            {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 }
            },
            time = 30
        },
        prerequisites = { "battery", "solar-panel-equipment" }
    },
    {
        type = "technology",
        name = "h3-portable-assembler-equipment",
        icon = "__h3-equipment__/graphics/technology/h3-portable-assembler-equipment.png",
        icon_size = 256,
        effects =
        {
            {
                type = "unlock-recipe",
                recipe = "h3-portable-assembler-equipment"
            }
        },
        unit =
        {
            count = 200,
            ingredients =
            {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 }
            },
            time = 30
        },
        prerequisites = { "automation-2", "solar-panel-equipment" }
    },
    {
        type = "technology",
        name = "h3-neurotoxin-injector-equipment",
        icon = "__h3-equipment__/graphics/technology/h3-neurotoxin-injector-equipment.png",
        icon_size = 256,
        effects =
        {
            {
                type = "unlock-recipe",
                recipe = "h3-neurotoxin-injector-equipment"
            }
        },
        unit =
        {
            count = 800,
            ingredients =
            {
                { "automation-science-pack", 1 },
                { "logistic-science-pack", 1 },
                { "military-science-pack", 1 },
                { "chemical-science-pack", 1 },
                { "utility-science-pack", 1 },
            },
            time = 30
        },
        prerequisites = { "military-4" }
    },
})