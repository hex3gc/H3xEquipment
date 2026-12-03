local item_sounds = require("__base__/prototypes/item_sounds")

data:extend
({
    {
        type = "item",
        name = "h3-magneto-gauntlets-equipment",
        icon = "__h3-equipment__/graphics/icons/h3-magneto-gauntlets-equipment.png",
        place_as_equipment_result = "h3-magneto-gauntlets-equipment",
        subgroup = "utility-equipment",
        order = "m[magneto-gauntlets]",
        inventory_move_sound = item_sounds.armor_small_inventory_move,
        pick_sound = item_sounds.armor_small_inventory_pickup,
        drop_sound = item_sounds.armor_small_inventory_move,
        stack_size = 20,
        weight = 50 * kg,
    },
    {
        type = "item",
        name = "h3-portable-assembler-equipment",
        icon = "__h3-equipment__/graphics/icons/h3-portable-assembler-equipment.png",
        place_as_equipment_result = "h3-portable-assembler-equipment",
        subgroup = "utility-equipment",
        order = "p[portable-assembler]",
        inventory_move_sound = item_sounds.armor_small_inventory_move,
        pick_sound = item_sounds.armor_small_inventory_pickup,
        drop_sound = item_sounds.armor_small_inventory_move,
        stack_size = 20,
        weight = 50 * kg,
    },
    {
        type = "item",
        name = "h3-neurotoxin-injector-equipment",
        icon = "__h3-equipment__/graphics/icons/h3-neurotoxin-injector-equipment.png",
        place_as_equipment_result = "h3-neurotoxin-injector-equipment",
        subgroup = "military-equipment",
        order = "n[neurotoxin-injector]",
        inventory_move_sound = item_sounds.armor_small_inventory_move,
        pick_sound = item_sounds.armor_small_inventory_pickup,
        drop_sound = item_sounds.armor_small_inventory_move,
        stack_size = 20,
        weight = 50 * kg,
    },
})