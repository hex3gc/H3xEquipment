local magneto_gauntlets = require("scripts.magneto-gauntlets")
local portable_assembler = require("scripts.portable-assembler")
require ("scripts.neurotoxin-injector")

remote.add_interface("h3-equipment-control", 
{
    on_character_swapped = function(data)
        magneto_gauntlets.on_character_swapped(data)
        portable_assembler.on_character_swapped(data)
    end
})

script.on_nth_tick(30, function() -- Checked every second because uhhh idk sue me bro
    for _, player in pairs(game.connected_players) do
        if player.character then
            magneto_gauntlets.update(player.character)
            portable_assembler.update(player.character)
        end
    end
end)