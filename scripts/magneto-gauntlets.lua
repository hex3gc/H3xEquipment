local reachBonus = settings.startup["h3-magneto-gauntlets-equipment-reach"].value
local reachBonusQuality = settings.startup["h3-magneto-gauntlets-equipment-reach-quality"].value

-- Tile bonus (8 = 8 tiles)
local function get_equipment_bonus(character)
    local inventory = character.get_inventory(defines.inventory.character_armor)
    if not inventory then return 0 end

    local armor = inventory[1]
    if not (armor and armor.valid_for_read and armor.grid) then return 0 end

    local bonus = 0
    for _, item in pairs(armor.grid.equipment) do
        if item.name == "h3-magneto-gauntlets-equipment" and item.energy > 0 and not item.to_be_removed then
            bonus = bonus + reachBonus + reachBonusQuality * item.quality.level
        end
    end
    return bonus
end

local magneto_gauntlets = {}

function magneto_gauntlets.update(character)
    storage.reachBonus = storage.reachBonus or {}

    local id = character.unit_number
    local old = storage.reachBonus[id] or 0
    local new = get_equipment_bonus(character)
    if new == old then return end

    for _, key in pairs
    ({
        "character_reach_distance_bonus",
        "character_build_distance_bonus",
        "character_item_drop_distance_bonus",
        "character_resource_reach_distance_bonus",
    }) do
        character[key] = math.max(character[key] + (new - old), 0)
    end

    storage.reachBonus[id] = new > 0 and new or nil
end

function magneto_gauntlets.on_character_swapped(data)
    if not (data.old_unit_number and data.new_unit_number) then return end
    storage.reachBonus = storage.reachBonus or {}

    local amount = storage.reachBonus[data.old_unit_number]
    if amount then
        storage.reachBonus[data.new_unit_number] = amount
        storage.reachBonus[data.old_unit_number] = nil
    end
end

return magneto_gauntlets