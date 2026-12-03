local craftingSpeed = settings.startup["h3-portable-assembler-equipment-crafting"].value
local craftingSpeedQuality = settings.startup["h3-portable-assembler-equipment-crafting-quality"].value

-- Percent bonus (100 = 100% crafting speed)
local function get_equipment_bonus(character)
    local inventory = character.get_inventory(defines.inventory.character_armor)
    if not inventory then return 0 end

    local armor = inventory[1]
    if not (armor and armor.valid_for_read and armor.grid) then return 0 end

    local bonus = 0
    for _, item in pairs(armor.grid.equipment) do
        if item.name == "h3-portable-assembler-equipment" and item.energy > 0 and not item.to_be_removed then
            bonus = bonus + craftingSpeed + craftingSpeedQuality * item.quality.level
        end
    end
    return bonus
end

local portable_assembler = {}

function portable_assembler.update(character)
    storage.craftingBonus = storage.craftingBonus or {}

    local id = character.unit_number
    local old = storage.craftingBonus[id] or 0
    local new = get_equipment_bonus(character)
    if new == old then return end

    character.character_crafting_speed_modifier =
        math.max(character.character_crafting_speed_modifier + (new - old) / 100, 0)

    storage.craftingBonus[id] = new > 0 and new or nil
end

function portable_assembler.on_character_swapped(data)
    if not (data.old_unit_number and data.new_unit_number) then return end
    storage.craftingBonus = storage.craftingBonus or {}

    local amount = storage.craftingBonus[data.old_unit_number]
    if amount then
        storage.craftingBonus[data.new_unit_number] = amount
        storage.craftingBonus[data.old_unit_number] = nil
    end
end

return portable_assembler
