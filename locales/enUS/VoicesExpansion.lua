-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.enUS
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.MEND_PET.gruppe, { "Easy, my friend. First the wound, then the next trail.", "*kneels beside the companion and gently checks fur and paws.*" })
append(root.texts.CALL_PET.gruppe, { "Come along! Adventures cannot tell themselves.", "*whistles a short, familiar tune into the wind.*" })
append(root.texts.SERPENT_STING.gruppe, { "A clean hit, and time will do the rest.", "*checks the ammunition and follows its flight carefully.*" })
append(root.texts.AUTO_SHOT.gruppe, { "Bowstring or barrel, the steady hand matters most.", "*steadies bow or firearm with measured breathing.*" })
append(root.texts.BESTIAL_WRATH.gruppe, { "We fight together. Show them what you can do!", "*raises a hand in the familiar signal for a joint attack.*" })
append(root.ambient.PET, { "My companion knows the truth about me. Rarely tells it, though.", "*offers a hand to the animal and patiently waits for a response.*" })
append(root.ambient.BOW, { "A good bowstring sings only for a steady hand.", "*checks the fletching and carefully returns the arrow.*" })
append(root.ambient.FIREARM, { "Keep powder dry and the mechanism clean. Then adventure can begin.", "*checks the breech and wipes soot from the firearm.*" })
