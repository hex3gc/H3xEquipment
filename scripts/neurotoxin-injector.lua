local damageBonus = settings.startup["h3-neurotoxin-injector-equipment-damage"].value
local damageBonusQuality = settings.startup["h3-neurotoxin-injector-equipment-damage-quality"].value

local function get_grid(entity)
    if entity.type == "character" then
        local inventory = entity.get_inventory(defines.inventory.character_armor)
        if not inventory then return nil end

        local armor = inventory[1]
        if not (armor and armor.valid_for_read) then return nil end
        return armor.grid
    end
    return entity.grid
end

local function get_equipment_bonus(entity)
    local grid = get_grid(entity)
    if not grid then return 0 end

    local bonus = 0
    for _, item in pairs(grid.equipment) do
        if item.name == "h3-neurotoxin-injector-equipment" and item.energy > 0 and not item.to_be_removed then
            bonus = bonus + damageBonus + damageBonusQuality * item.quality.level
        end
    end
    return bonus
end

local function on_entity_damaged(event)
    if event.damage_type.name == "poison" then return end

    local target, cause, force = event.entity, event.cause, event.force
    if not (cause and cause.valid and force) then return end
    if not (target.valid and event.final_health > 0) then return end
    if force == target.force then return end

    local bonus = get_equipment_bonus(cause)
    if bonus > 0 then
        target.damage(bonus, force, "poison", nil, cause)
    end
end

script.on_event(defines.events.on_entity_damaged, on_entity_damaged)
