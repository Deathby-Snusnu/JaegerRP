-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.enUS
local function append(pool, additions, targetPool)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
    if targetPool then append(targetPool, additions) end
end
append(root.texts.MEND_PET.gruppe, { "Easy, my friend. First the wound, then the next trail.", "*kneels beside the companion and gently checks fur and paws.*" }, root.texts.MEND_PET.ziel)
append(root.texts.CALL_PET.gruppe, { "Come along! Adventures cannot tell themselves.", "*whistles a short, familiar tune into the wind.*" })
append(root.texts.SERPENT_STING.gruppe, { "A clean hit, and time will do the rest.", "*checks the ammunition and follows its flight carefully.*" }, root.texts.SERPENT_STING.ziel)
append(root.texts.AUTO_SHOT.gruppe, { "Bowstring or barrel, the steady hand matters most.", "*steadies bow or firearm with measured breathing.*" }, root.texts.AUTO_SHOT.ziel)
append(root.texts.BESTIAL_WRATH.gruppe, { "We fight together. Show them what you can do!", "*raises a hand in the familiar signal for a joint attack.*" }, root.texts.BESTIAL_WRATH.ziel)
local petLines = { "My companion knows the truth about me. Rarely tells it, though.", "*offers a hand to the animal and patiently waits for a response.*" }
append(root.ambient.PET, petLines)
for _, pools in ipairs({ root.ambientRacial, root.ambientRacialExtra }) do
    for _, race in pairs(pools) do append(race.PET, petLines) end
end
append(root.ambient.BOW, { "A good bowstring sings only for a steady hand.", "*checks the fletching and carefully returns the arrow.*" })
append(root.ambient.FIREARM, { "Keep powder dry and the mechanism clean. Then adventure can begin.", "*checks the breech and wipes soot from the firearm.*" })

-- Distinct original hunting voices. No new spell keys or target placeholders.
local individual = {
    CALL_PET = {"There you are. Without you I would have lived the best stories alone.", "*whistles a familiar signal and watches for movement.*"},
    MEND_PET = {"A good companion deserves more than a passing pat.", "*examines the injuries gently and takes time to tend them.*"},
    REVIVE_PET = {"The world is large enough for both of us. Come back.", "*stays beside the companion and awaits a familiar sign of life.*"},
    FEED_PET = {"I am happy to share, but you need not eat the bag as well.", "*takes out a suitable portion of food and holds it within reach.*"},
    DISMISS_PET = {"Go your own way for a while. We shall meet again.", "*lowers a hand and dismisses the companion with a calm signal.*"},
    TAME_BEAST = {"Trust is not quarry you simply carry home.", "*sets the weapon aside and waits without crowding the animal.*"},
    BEAST_TRAINING = {"We both learn. I am merely better at pretending I know everything.", "*repeats a hand signal and patiently waits for a response.*"},
    BEAST_LORE = {"Not every animal standing still is relaxed.", "*observes the animal's posture, breathing and movements from a respectful distance.*"},
    EYES_OF_THE_BEAST = {"A familiar road suddenly looks strange from another perspective.", "*pauses with eyes closed and focuses on the companion.*"},
    EAGLE_EYE = {"Beyond the next hill lies the real question.", "*directs the gaze into the distance and remains perfectly still.*"},
    BESTIAL_WRATH = {"We are not property and commands. We are a team.", "*gives the companion a familiar signal and adjusts the stance.*"},
    HUNTERS_MARK = {"A trail is only lost when I stop looking.", "*memorizes the direction and distinguishing features of the quarry.*"},
    AUTO_SHOT = {"Patience is my second weapon.", "*steadies the ranged weapon and follows the movement with the eyes.*"},
    AIMED_SHOT = {"A good hit begins long before the shot.", "*waits for one calm breath and carefully aligns the weapon.*"},
    SERPENT_STING = {"The serpent taught me patience. Today the lesson pays off.", "*follows the projectile attentively and lowers the ranged weapon.*"},
    RAPID_FIRE = {"The pace rises. The breath stays steady.", "*keeps the ranged weapon ready and finds a quicker rhythm.*"},
    RAPTOR_STRIKE = {"Not every encounter can be fought at a distance.", "*delivers a resolute strike with the melee weapon.*"},
    FREEZING_TRAP = {"A longer pause is scheduled before the next move.", "*watches the cold shimmer on the ground with a satisfied nod.*"},
    FROST_TRAP = {"Winter arrives in a very small package today.", "*watches frost spread over the terrain.*"},
    IMMOLATION_TRAP = {"The ember has more patience than some hunting guests.", "*watches the brief flare of fire from a little distance.*"},
    EXPLOSIVE_TRAP = {"A loud objection to careless footsteps.", "*briefly turns the gaze away from the bright flash.*"},
    TRACK_BEASTS = {"The wilds write stories with paws, hooves and claws.", "*studies different prints and looks for a coherent trail.*"},
    TRACK_HUMANOIDS = {"Boots reveal a surprising amount about the haste of their wearers.", "*studies a line of bootprints and checks their direction.*"},
    TRACK_UNDEAD = {"Even those who no longer breathe leave tracks.", "*pauses briefly and examines unusual marks beside the path.*"},
    TRACK_HIDDEN = {"The most conspicuous thing here is what is missing.", "*lets the gaze travel over the seemingly undisturbed surroundings.*"},
    TRACK_ELEMENTALS = {"Not every trail needs feet.", "*observes the unusual disturbances in dust and air.*"},
    TRACK_DEMONS = {"An unfamiliar restlessness hangs in the air.", "*surveys the surroundings with a vigilant gaze and pauses.*"},
    TRACK_GIANTS = {"The footprints are practically landmarks of their own.", "*studies the enormous prints with raised eyebrows.*"},
    TRACK_DRAGONKIN = {"Great wings do not mean the earth falls silent.", "*looks back and forth between the traces on the ground and the sky.*"},
    ASPECT_HAWK = {"The horizon is closer than usual today.", "*raises the gaze and brings the distance into focus.*"},
    ASPECT_CHEETAH = {"Whoever arrives first can prepare the fire for the others.", "*loosens the shoulders and settles into a springing stride.*"},
    ASPECT_MONKEY = {"A little agility saves a remarkable number of bruises.", "*shifts weight lightly and loosens the knees.*"},
    ASPECT_BEAST = {"The wilds are no costume. They are a way of paying attention.", "*pauses and listens with heightened senses.*"},
    ASPECT_PACK = {"We travel together. Nobody has to trail behind alone.", "*looks over the group and adjusts the pace.*"},
    ASPECT_WILD = {"The forest teaches us to endure as well as hunt.", "*breathes deeply and braces against the surroundings.*"},
    FEIGN_DEATH = {"I am temporarily unavailable.", "*drops motionless to the ground and keeps the eyelids almost closed.*"},
    DISENGAGE = {"A step back is sometimes the wisest step of the day.", "*steps away swiftly and gains distance.*"},
    DETERRENCE = {"Today I need not prove how hard my skull is.", "*angles the weapon defensively and holds a ready stance.*"},
}
for key, lines in pairs(individual) do
    local entry = assert(root.texts[key],key)
    append(assert(entry.gruppe,key),lines)
    local meta = addon.hunterSpellbook[key]
    if entry.ziel and meta and (meta.mode == "ENEMY" or meta.mode == "PET" or meta.mode == "TARGET") then
        append(entry.ziel,lines)
    end
end
