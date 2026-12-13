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

-- Distinct original hunting voices. No new spell keys or target placeholders.
local individual = {
    CALL_PET = {"Te voilà. Sans toi, j'aurais vécu les meilleures histoires en solitaire.", "*siffle un signal familier et guette un mouvement.*"},
    MEND_PET = {"Un bon compagnon mérite mieux qu'une caresse distraite.", "*examine délicatement les blessures et prend le temps de les soigner.*"},
    REVIVE_PET = {"Le monde est assez grand pour nous deux. Reviens.", "*reste près du compagnon et attend un signe de vie familier.*"},
    FEED_PET = {"Je partage volontiers, mais inutile de manger aussi la sacoche.", "*sort une ration adaptée et la présente à portée.*"},
    DISMISS_PET = {"Va un peu de ton côté. Nous nous retrouverons.", "*abaisse la main et salue calmement le compagnon.*"},
    TAME_BEAST = {"La confiance n'est pas une proie que l'on rapporte chez soi.", "*pose son arme et attend sans presser l'animal.*"},
    BEAST_TRAINING = {"Nous apprenons tous deux. Je sais seulement mieux faire semblant de tout savoir.", "*répète un signe de la main et attend patiemment une réaction.*"},
    BEAST_LORE = {"Tout animal immobile n'est pas forcément détendu.", "*observe à distance respectueuse la posture, le souffle et les mouvements de l'animal.*"},
    EYES_OF_THE_BEAST = {"Un chemin familier paraît soudain étrange sous un autre regard.", "*reste les yeux fermés et se concentre sur le compagnon.*"},
    EAGLE_EYE = {"Au-delà de la prochaine colline commence la vraie question.", "*dirige son regard au loin et conserve une posture immobile.*"},
    BESTIAL_WRATH = {"Nous ne sommes ni possession ni ordre. Nous formons une équipe.", "*adresse au compagnon un signal familier et ajuste sa posture.*"},
    HUNTERS_MARK = {"Une piste n'est perdue que lorsque je cesse de regarder.", "*mémorise la direction et les signes distinctifs de la proie.*"},
    AUTO_SHOT = {"La patience est ma seconde arme.", "*stabilise son arme à distance et suit le mouvement du regard.*"},
    AIMED_SHOT = {"Un bon tir commence bien avant le départ du projectile.", "*attend un souffle calme et aligne soigneusement son arme.*"},
    SERPENT_STING = {"Le serpent m'a appris la patience. Aujourd'hui la leçon porte ses fruits.", "*suit attentivement le projectile et abaisse son arme à distance.*"},
    RAPID_FIRE = {"Le rythme accélère. Le souffle reste calme.", "*garde son arme à distance prête et trouve un rythme plus rapide.*"},
    RAPTOR_STRIKE = {"Toute rencontre ne se règle pas à distance.", "*porte un coup résolu avec son arme de mêlée.*"},
    FREEZING_TRAP = {"Une pause prolongée est prévue avant le prochain mouvement.", "*observe la lueur froide au sol avec un signe de tête satisfait.*"},
    FROST_TRAP = {"L'hiver arrive aujourd'hui dans un tout petit paquet.", "*observe le givre gagner le terrain.*"},
    IMMOLATION_TRAP = {"La braise a plus de patience que certains invités de chasse.", "*observe de loin la brève lueur des flammes.*"},
    EXPLOSIVE_TRAP = {"Une objection bruyante aux pas imprudents.", "*détourne brièvement le regard du vif éclair.*"},
    TRACK_BEASTS = {"La nature écrit ses histoires avec pattes, sabots et griffes.", "*examine les différentes empreintes et cherche une piste cohérente.*"},
    TRACK_HUMANOIDS = {"Les bottes révèlent étonnamment bien la hâte de ceux qui les portent.", "*examine une série de traces de bottes et vérifie leur direction.*"},
    TRACK_UNDEAD = {"Même ceux qui ne respirent plus laissent des traces.", "*s'arrête brièvement et examine les signes inhabituels au bord du chemin.*"},
    TRACK_HIDDEN = {"Le plus frappant ici, c'est ce qui manque.", "*laisse son regard parcourir les environs apparemment intacts.*"},
    TRACK_ELEMENTALS = {"Toute piste n'a pas besoin de pieds.", "*observe les perturbations inhabituelles dans la poussière et l'air.*"},
    TRACK_DEMONS = {"Une agitation étrangère flotte dans l'air.", "*examine les environs d'un regard vigilant et marque une pause.*"},
    TRACK_GIANTS = {"Ces empreintes sont presque des repères topographiques.", "*examine les empreintes gigantesques en haussant les sourcils.*"},
    TRACK_DRAGONKIN = {"De grandes ailes ne signifient pas que la terre se taise.", "*alterne son regard entre les traces au sol et le ciel.*"},
    ASPECT_HAWK = {"L'horizon est plus proche que d'habitude aujourd'hui.", "*lève les yeux et concentre son attention sur le lointain.*"},
    ASPECT_CHEETAH = {"Qui arrive en premier peut préparer le feu pour les autres.", "*détend les épaules et adopte une foulée souple.*"},
    ASPECT_MONKEY = {"Un peu d'agilité épargne un nombre étonnant de bleus.", "*déplace son poids avec légèreté et assouplit les genoux.*"},
    ASPECT_BEAST = {"La nature n'est pas un costume. C'est une manière d'être attentif.", "*s'immobilise et écoute avec les sens en éveil.*"},
    ASPECT_PACK = {"Nous avançons ensemble. Personne n'a à rester seul en arrière.", "*observe le groupe et adapte son allure.*"},
    ASPECT_WILD = {"La forêt nous apprend à endurer autant qu'à chasser.", "*respire profondément et affermit sa posture face aux éléments.*"},
    FEIGN_DEATH = {"Je suis momentanément indisponible.", "*s'affaisse sans bouger et garde les paupières presque closes.*"},
    DISENGAGE = {"Un pas en arrière est parfois le plus sage de la journée.", "*s'écarte d'un mouvement rapide et reprend de la distance.*"},
    DETERRENCE = {"Aujourd'hui, je n'ai pas à prouver la solidité de mon crâne.", "*oriente son arme en défense et garde une posture vigilante.*"},
}
for key, lines in pairs(individual) do
    local entry = assert(root.texts[key],key)
    append(assert(entry.gruppe,key),lines)
    local meta = addon.hunterSpellbook[key]
    if entry.ziel and meta and (meta.mode == "ENEMY" or meta.mode == "PET" or meta.mode == "TARGET") then
        append(entry.ziel,lines)
    end
end
