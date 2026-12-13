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

-- Distinct ability and ambient pools for all existing voice profiles.
local racialHunts = {
    Dwarf = {CALL_PET={"Come along. The road is long and provisions have not run out yet.", "*pats the provision pouch and whistles a familiar call.*"}, AIMED_SHOT={"A good shot can withstand scrutiny at the anvil.", "*plants the boots firmly and takes aim with a smith's composure.*"}, MEND_PET={"You have watched my back often. Now it is my turn.", "*takes a clean bandage from a leather pouch and tends the companion.*"}, PET={"A loyal companion deserves a share. And sometimes mine as well.", "*opens the provision pouch and waits with a patient grin.*"}},
    Human = {CALL_PET={"Come back. Our patrol is not finished yet.", "*gives a clear call signal and looks down the road.*"}, AIMED_SHOT={"Practice at the range pays off today.", "*aligns the ranged weapon with a practised stance.*"}, MEND_PET={"No member of the patrol goes untended.", "*kneels calmly beside the companion and checks the injuries.*"}, PET={"A fine watchkeeper and a fine friend. Both deserve respect.", "*rests a hand on the pouch and waits for the companion.*"}},
    NightElf = {CALL_PET={"The grove calls us onward, my companion.", "*gives a quiet familiar call among the trees.*"}, AIMED_SHOT={"A quiet moment between two leaves is enough.", "*waits motionless until the movement of the forest settles.*"}, MEND_PET={"May Elune grant us time to tend the wound.", "*lowers gently beside the animal and speaks softly.*"}, PET={"A free companion is a gift, not a possession.", "*gives the animal space and watches it approach of its own accord.*"}},
    Orc = {CALL_PET={"Come, companion. The clan counts on us both.", "*raises a fist in the familiar signal and waits.*"}, AIMED_SHOT={"A sure hit is worth more than a loud cry.", "*plants the feet and aligns the weapon without haste.*"}, MEND_PET={"You are part of my clan. Those are no empty words.", "*bends resolutely toward the companion and tends the wounds.*"}, PET={"Loyalty is measured in shared burdens.", "*shares the ration and waits until the companion is ready.*"}},
    Tauren = {CALL_PET={"The earth carries us onward. Come, we travel together.", "*lowers the head and calls the animal in a calm voice.*"}, AIMED_SHOT={"The plains teach us to wait for the right moment.", "*feels the earth beneath the hooves and takes calm aim.*"}, MEND_PET={"May the Earth Mother lend you strength while I tend you.", "*kneels beside the companion with gentle movements.*"}, PET={"Our steps differ, but we belong to the same circle.", "*offers an open hand to the animal and waits quietly.*"}},
    Troll = {CALL_PET={"Hey, come back. The loa have another road for us.", "*whistles a short rhythm and listens for a response.*"}, AIMED_SHOT={"The right moment has its own drumbeat.", "*steadies the weapon and waits for an imagined beat.*"}, MEND_PET={"The loa did not bring us both this far for nothing.", "*murmurs a quiet wish and tends the companion.*"}, PET={"Some companions know the rhythm better than I do.", "*hums a brief tune and watches the animal with amusement.*"}},
    SkyborneHighOrder = {CALL_PET={"Our journey is not in order until we are both here.", "*traces a precise calling signal in the air and waits.*"}, AIMED_SHOT={"The wind supplies the question. A steady stance supplies the answer.", "*adjusts the stance in a calm balanced motion.*"}, MEND_PET={"Responsibility for a companion begins with attention.", "*arranges the bandages neatly and tends the companion gently.*"}, PET={"Trust grows through constancy, not regulations.", "*sets the equipment aside and gives the animal undivided attention.*"}},
    SkyborneWindshaper = {CALL_PET={"Come, the next wind will not wait for us.", "*whistles into the breeze and looks for the companion.*"}, AIMED_SHOT={"A gust is an invitation to choose the moment anew.", "*waits for the gust to ease and smoothly aligns the weapon.*"}, MEND_PET={"Many open roads await us. First you must recover.", "*lets the breeze brush the hands and turns toward the companion.*"}, PET={"A companion who stays freely is the finest kind of freedom.", "*waits with an open stance while the animal explores.*"}},
    Skyborne = {CALL_PET={"Under the same sky we find each other again.", "*raises a hand in a familiar signal against the sky.*"}, AIMED_SHOT={"A clear horizon and a calm breath.", "*looks across the open expanse and takes careful aim.*"}, MEND_PET={"The sky remains even if we must rest a while.", "*kneels beside the companion and works with steady hands.*"}, PET={"Some journeys are beautiful precisely because of the company.", "*glances at the sky and gives the animal a quiet moment.*"}},
}
for race, voices in pairs(racialHunts) do
    root.racial[race] = root.racial[race] or {}
    for _,key in ipairs({"CALL_PET","AIMED_SHOT","MEND_PET"}) do
        local entry = root.racial[race][key] or {gruppe={}}
        root.racial[race][key] = entry
        append(entry.gruppe,voices[key])
    end
    local pool = (root.ambientRacial[race] or {}).PET or assert(root.ambientRacialExtra[race].PET,race)
    append(pool,voices.PET)
end

local remaining = {
    SCARE_BEAST = {"A warning call is enough. The wilds know their boundaries.", "*straightens and gives a resolute warning call.*"},
    SUMMON_HAWK = {"Some paths only make sense when viewed from above.", "*raises an arm in a silent greeting toward the sky.*"},
    TRANQUILIZING_SHOT = {"Less agitation. More sense. A good rule for me too.", "*aligns the weapon with particular calm and watches the reaction.*"},
    INTIMIDATION = {"My companion needs no lengthy introduction.", "*gives the companion a brief signal and stays alert.*"},
    ARCANE_SHOT = {"Today magic takes on part of the hunting work.", "*follows the projectile's arcane glow with a focused gaze.*"},
    CONCUSSIVE_SHOT = {"A little head start can mean a long road.", "*places a measured shot and watches the movement that follows.*"},
    DISTRACTING_SHOT = {"The performance is over here. I shall take the unpleasant part.", "*draws attention to the current position with a conspicuous shot.*"},
    MULTI_SHOT = {"Today there is more than one outstanding account.", "*shifts between several targets with a practised motion.*"},
    SCORPID_STING = {"The scorpid teaches that a small sting can have large consequences.", "*sends a projectile flying and watches the reaction carefully.*"},
    TRUESHOT_AURA = {"Steady hands and clear eyes. We know our craft.", "*looks to the companions and aligns the weapon with renewed confidence.*"},
    FLARE = {"Darkness has used up its last excuse today.", "*follows the bright glow illuminating the surroundings.*"},
    VIPER_STING = {"Some powers run dry more quietly than a stream in summer.", "*watches the quarry's changing posture after the shot.*"},
    SNIPER_SHOT = {"Distance is no reason to hurry.", "*takes careful aim with a calm gaze and pauses for a moment.*"},
    VOLLEY = {"Today the air is getting an unusual amount of company.", "*directs the ranged weapon toward the chosen area and follows the projectiles.*"},
    SCATTER_SHOT = {"A little disorder gives me time to think.", "*delivers a surprising shot and readies the next movement.*"},
    WING_CLIP = {"The next step will probably take a little longer.", "*delivers a brief melee strike and regains distance.*"},
    MONGOOSE_BITE = {"The little mongoose does not wait for the great foe to finish.", "*dodges nimbly and answers with a brief countermove.*"},
    COUNTERATTACK = {"Thank you for the opportunity. I shall not waste it.", "*uses the brief opening for a resolute counterstrike.*"},
    LACERATE = {"Even in close combat, the hunt needs a clear head.", "*guides the melee weapon through a controlled arc.*"},
    STRIDER_KICK = {"That was a greeting from the tallstrider school.", "*delivers a quick kick and immediately regains firm footing.*"},
}
for key,lines in pairs(remaining) do
    local entry = assert(root.texts[key],key)
    append(assert(entry.gruppe,key),lines)
    local meta = addon.hunterSpellbook[key]
    if entry.ziel and meta and (meta.mode == "ENEMY" or meta.mode == "PET" or meta.mode == "TARGET") then append(entry.ziel,lines) end
end
local campVoices = {
    WEAPON = {"Good equipment requires care, not admiration.", "*checks the ranged weapon's fittings and ammunition.*"},
    CAMP = {"The best hunting story is told after the meal.", "*sits beside the campfire and takes out a piece of leather to mend.*"},
    PROVISIONS = {"A carefully packed bag is a much underrated talent.", "*sorts the supplies and checks the seams of the leather pouch.*"},
    TROPHY = {"A trophy should recall the hunt, not replace the next one.", "*studies a piece of worked leather and smooths an edge.*"},
    TRACKING = {"The earth writes no reports. That is why I must look for myself.", "*studies the traces at the edge of the path thoughtfully.*"},
    WATCH = {"When I hear something unfamiliar, I listen a little longer.", "*pauses at the edge of camp and listens without waking the others.*"},
    WILDERNESS = {"The forest does not need me. I need the forest.", "*steps carefully over a fallen branch and surveys the surroundings.*"},
    TRAVEL = {"The map promises a short road. My feet disagree.", "*checks the leather straps on the pack and studies the next waymark.*"},
    WEATHER = {"Weather is the one hunting talent no trainer can improve.", "*adjusts the hood and studies the clouds.*"},
    BOW = {"A good bowstring and a calm mind go together.", "*examines the bowstring and carefully returns an arrow.*"},
    FIREARM = {"The barrel should be clean. The hunting story may be embellished.", "*wipes the firearm with a cloth and checks the equipment.*"},
}
for key,lines in pairs(campVoices) do append(assert(root.ambient[key],key),lines) end
