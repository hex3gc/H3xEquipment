if mods["space-age"] then
    data.raw["recipe"]["h3-neurotoxin-injector-equipment"].ingredients =
    {
        { type = "item", name = "carbon-fiber", amount = 5 },
        { type = "item", name = "processing-unit", amount = 20 },
        { type = "item", name = "bioflux", amount = 20 },
        -- { type = "item", name = "poison-capsule", amount = 16 },
    }
    data.raw["technology"]["h3-neurotoxin-injector-equipment"].prerequisites = { "military-4", "carbon-fiber" }
    data.raw["technology"]["h3-neurotoxin-injector-equipment"].unit =
    {
        count = 300,
        ingredients =
        {
            { "automation-science-pack",   1 },
            { "logistic-science-pack",     1 },
            { "military-science-pack",     1 },
            { "chemical-science-pack",     1 },
            { "space-science-pack",        1 },
            { "agricultural-science-pack", 1 }
        },
        time = 30
    }
end

if mods["MilitaryMK2SciencePack"] then
    data.raw["technology"]["h3-neurotoxin-injector-equipment"].prerequisites = { "military-mk2-science-pack", "carbon-fiber" }
    data.raw["technology"]["h3-neurotoxin-injector-equipment"].unit =
    {
        count = 300,
        ingredients =
        {
            { "automation-science-pack",   1 },
            { "logistic-science-pack",     1 },
            { "chemical-science-pack",     1 },
            { "space-science-pack",        1 },
            { "military-mk2-science-pack", 1 },
            { "agricultural-science-pack", 1 }
        },
        time = 30
    }
end

if mods["h3-poison-capsule-mk2"] then
    table.insert(data.raw["recipe"]["h3-neurotoxin-injector-equipment"].ingredients, { type = "item", name = "h3-poison-capsule-mk2", amount = 8 })
    table.insert(data.raw["technology"]["h3-neurotoxin-injector-equipment"].prerequisites, "h3-poison-capsule-mk2")
else
    table.insert(data.raw["recipe"]["h3-neurotoxin-injector-equipment"].ingredients, { type = "item", name = "poison-capsule", amount = 16 })
end