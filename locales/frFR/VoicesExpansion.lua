-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.frFR
local function append(pool, additions, targetPool)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
    if targetPool then append(targetPool, additions) end
end
append(root.texts.MEND_PET.gruppe, { "Doucement, mon ami. D'abord la blessure, puis la prochaine piste.", "*s'agenouille près de son compagnon et examine doucement son pelage et ses pattes.*" }, root.texts.MEND_PET.ziel)
append(root.texts.CALL_PET.gruppe, { "Viens donc ! Les aventures ne se raconteront pas toutes seules.", "*siffle un bref air familier dans le vent.*" })
append(root.texts.SERPENT_STING.gruppe, { "Un tir net, et le temps fera le reste.", "*vérifie ses munitions et suit attentivement leur trajectoire.*" }, root.texts.SERPENT_STING.ziel)
append(root.texts.AUTO_SHOT.gruppe, { "Corde ou canon, l'essentiel reste la main sûre.", "*stabilise son arc ou son arme à feu en respirant calmement.*" }, root.texts.AUTO_SHOT.ziel)
append(root.texts.BESTIAL_WRATH.gruppe, { "Nous combattons ensemble. Montre-leur ce que tu sais faire !", "*lève la main pour donner le signal habituel d'une attaque commune.*" }, root.texts.BESTIAL_WRATH.ziel)
local petLines = { "Mon compagnon connaît la vérité sur moi. Il la raconte rarement.", "*tend la main à l'animal et attend patiemment sa réaction.*" }
append(root.ambient.PET, petLines)
for _, pools in ipairs({ root.ambientRacial, root.ambientRacialExtra }) do
    for _, race in pairs(pools) do append(race.PET, petLines) end
end
append(root.ambient.BOW, { "Une bonne corde ne chante que pour une main ferme.", "*vérifie les plumes et remet soigneusement sa flèche en place.*" })
append(root.ambient.FIREARM, { "Poudre sèche, mécanisme propre. L'aventure peut commencer.", "*vérifie la culasse et essuie la suie de son arme à feu.*" })
