for _, quality in pairs(data.raw.quality) do
    data.raw["electric-energy-interface-equipment"]["h3-magneto-gauntlets-equipment"].custom_tooltip_fields[1].quality_values[quality.name] =
    {
        "h3-equipment.plus-unit-value",
        tostring(settings.startup["h3-magneto-gauntlets-equipment-reach"].value + (settings.startup["h3-magneto-gauntlets-equipment-reach-quality"].value * quality.level)),
    }
    data.raw["electric-energy-interface-equipment"]["h3-portable-assembler-equipment"].custom_tooltip_fields[1].quality_values[quality.name] =
    {
        "h3-equipment.plus-percent-value",
        tostring(settings.startup["h3-portable-assembler-equipment-crafting"].value + (settings.startup["h3-portable-assembler-equipment-crafting-quality"].value * quality.level)),
    }
    data.raw["electric-energy-interface-equipment"]["h3-neurotoxin-injector-equipment"].custom_tooltip_fields[1].quality_values[quality.name] =
    {
        "h3-equipment.plus-unit-value",
        tostring(settings.startup["h3-neurotoxin-injector-equipment-damage"].value + (settings.startup["h3-neurotoxin-injector-equipment-damage-quality"].value * quality.level)),
    }
end