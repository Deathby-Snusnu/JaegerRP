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

-- Distinct ability and ambient pools for all existing voice profiles.
local racialHunts = {
    Dwarf = {CALL_PET={"Viens. La route est longue et les provisions ne sont pas épuisées.", "*tapote sa sacoche de provisions et siffle un appel familier.*"}, AIMED_SHOT={"Un bon tir résiste même à l'examen de l'enclume.", "*ancre ses bottes et vise avec le calme du travail de forge.*"}, MEND_PET={"Tu m'as souvent protégé. À mon tour maintenant.", "*sort une bande propre d'une sacoche de cuir et soigne le compagnon.*"}, PET={"Un compagnon fidèle mérite sa part. Parfois aussi la mienne.", "*ouvre la sacoche de provisions et attend avec un sourire patient.*"}},
    Human = {CALL_PET={"Reviens. Notre patrouille n'est pas terminée.", "*lance un signal clair et regarde le long du chemin.*"}, AIMED_SHOT={"L'entraînement au tir porte ses fruits aujourd'hui.", "*aligne son arme à distance dans une posture exercée.*"}, MEND_PET={"Aucun membre de la patrouille ne reste sans soins.", "*s'agenouille calmement près du compagnon et examine les blessures.*"}, PET={"Une bonne sentinelle et un bon ami. Tous deux méritent le respect.", "*pose une main sur sa sacoche et attend le compagnon.*"}},
    NightElf = {CALL_PET={"Le bosquet nous appelle à poursuivre, mon compagnon.", "*lance un appel familier et discret entre les arbres.*"}, AIMED_SHOT={"Un instant paisible entre deux feuilles suffit.", "*attend sans bouger que les mouvements de la forêt s'apaisent.*"}, MEND_PET={"Qu'Élune nous accorde le temps de soigner la blessure.", "*se baisse délicatement près de l'animal et parle à voix basse.*"}, PET={"Un compagnon libre est un don, non une possession.", "*laisse de l'espace à l'animal et observe son approche volontaire.*"}},
    Orc = {CALL_PET={"Viens, compagnon. Le clan compte sur nous deux.", "*lève le poing en un signal familier et attend.*"}, AIMED_SHOT={"Un tir sûr vaut mieux qu'un cri retentissant.", "*ancre ses pieds et aligne son arme sans hâte.*"}, MEND_PET={"Tu fais partie de mon clan. Ce ne sont pas des paroles creuses.", "*se penche résolument vers le compagnon et soigne ses blessures.*"}, PET={"La loyauté se mesure aux fardeaux partagés.", "*partage la ration et attend que le compagnon soit prêt.*"}},
    Tauren = {CALL_PET={"La terre nous porte plus loin. Viens, avançons ensemble.", "*incline la tête et appelle l'animal d'une voix calme.*"}, AIMED_SHOT={"La plaine nous apprend à attendre le bon instant.", "*sent la terre sous ses sabots et vise calmement.*"}, MEND_PET={"Que la Terre-Mère te prête sa force pendant que je te soigne.", "*s'agenouille près du compagnon avec des gestes délicats.*"}, PET={"Nos pas diffèrent, mais nous appartenons au même cercle.", "*tend une main ouverte à l'animal et attend en silence.*"}},
    Troll = {CALL_PET={"Hé, reviens. Les loas nous réservent encore un chemin.", "*siffle un bref rythme et écoute la réponse.*"}, AIMED_SHOT={"Le bon instant a son propre coup de tambour.", "*stabilise son arme et attend un temps imaginaire.*"}, MEND_PET={"Les loas ne nous ont pas conduits si loin pour rien.", "*murmure un souhait discret et soigne le compagnon.*"}, PET={"Certains compagnons connaissent mieux le rythme que moi.", "*fredonne un bref air et regarde l'animal avec amusement.*"}},
    SkyborneHighOrder = {CALL_PET={"L'ordre de notre voyage n'est complet que lorsque nous sommes tous deux présents.", "*trace un signal d'appel précis dans l'air et attend.*"}, AIMED_SHOT={"Le vent pose la question. Une posture stable apporte la réponse.", "*ajuste sa posture d'un mouvement calme et équilibré.*"}, MEND_PET={"La responsabilité envers un compagnon commence par l'attention.", "*dispose soigneusement les bandes et soigne le compagnon avec douceur.*"}, PET={"La confiance grandit par la constance, non par les règlements.", "*pose son équipement et accorde toute son attention à l'animal.*"}},
    SkyborneWindshaper = {CALL_PET={"Viens, le prochain vent ne nous attendra pas.", "*siffle dans la brise et cherche le compagnon du regard.*"}, AIMED_SHOT={"Une rafale invite à choisir un nouvel instant.", "*attend que la rafale faiblisse et aligne son arme avec souplesse.*"}, MEND_PET={"Bien des routes libres nous attendent. D'abord, remets-toi.", "*laisse la brise effleurer ses mains et se tourne vers le compagnon.*"}, PET={"Un compagnon qui reste librement est la plus belle forme de liberté.", "*attend dans une posture ouverte pendant que l'animal explore les environs.*"}},
    Skyborne = {CALL_PET={"Sous le même ciel, nous nous retrouvons.", "*lève la main en un signal familier vers le ciel.*"}, AIMED_SHOT={"Un horizon dégagé et un souffle calme.", "*regarde l'étendue dégagée et vise soigneusement.*"}, MEND_PET={"Le ciel demeure même si nous devons nous reposer un moment.", "*s'agenouille près du compagnon et travaille de mains calmes.*"}, PET={"Certains voyages sont beaux précisément grâce à la compagnie.", "*jette un regard au ciel et offre à l'animal un instant paisible.*"}},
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
    SCARE_BEAST = {"Un avertissement suffit. La nature connaît ses limites.", "*se redresse et pousse un cri d'avertissement résolu.*"},
    SUMMON_HAWK = {"Certains chemins ne prennent sens que vus d'en haut.", "*lève le bras en un salut silencieux vers le ciel.*"},
    TRANQUILIZING_SHOT = {"Moins d'agitation, plus de raison. Une bonne règle pour moi aussi.", "*aligne son arme avec un calme particulier et observe la réaction.*"},
    INTIMIDATION = {"Mon compagnon n'a pas besoin d'une longue présentation.", "*adresse un bref signe au compagnon et reste aux aguets.*"},
    ARCANE_SHOT = {"Aujourd'hui la magie prend en charge une part de la chasse.", "*suit du regard la lueur arcanique du projectile.*"},
    CONCUSSIVE_SHOT = {"Une petite avance peut faire une grande différence.", "*place un tir mesuré et observe le mouvement qui suit.*"},
    DISTRACTING_SHOT = {"Le spectacle est par ici. Je me charge de la partie désagréable.", "*attire l'attention sur sa position par un tir voyant.*"},
    MULTI_SHOT = {"Aujourd'hui, il y a plus d'un compte à régler.", "*passe d'une cible à l'autre d'un mouvement exercé.*"},
    SCORPID_STING = {"Le scorpide enseigne qu'une petite piqûre peut avoir de grandes conséquences.", "*lance un projectile et observe attentivement la réaction.*"},
    TRUESHOT_AURA = {"Des mains sûres et un regard clair. Nous connaissons notre métier.", "*regarde les compagnons et aligne son arme avec une confiance renouvelée.*"},
    FLARE = {"Les ténèbres ont épuisé leur dernière excuse aujourd'hui.", "*suit la vive lueur qui éclaire les alentours.*"},
    VIPER_STING = {"Certaines forces tarissent plus discrètement qu'un ruisseau en été.", "*observe après le tir la posture changeante de la proie.*"},
    SNIPER_SHOT = {"La distance n'est pas une raison de se hâter.", "*vise soigneusement d'un regard calme et marque une pause.*"},
    VOLLEY = {"Aujourd'hui l'air reçoit une compagnie inhabituelle.", "*dirige son arme à distance vers la zone choisie et suit les projectiles.*"},
    SCATTER_SHOT = {"Un peu de désordre me donne le temps de réfléchir.", "*porte un tir surprenant et prépare le mouvement suivant.*"},
    WING_CLIP = {"Le prochain pas prendra sans doute un peu plus de temps.", "*porte un bref coup de mêlée et reprend de la distance.*"},
    MONGOOSE_BITE = {"La petite mangouste n'attend pas que le grand adversaire ait terminé.", "*esquive vivement et répond par un bref contre-mouvement.*"},
    COUNTERATTACK = {"Merci pour l'occasion. Je ne la gaspillerai pas.", "*profite de la brève ouverture pour porter une riposte résolue.*"},
    LACERATE = {"Même au corps à corps, la chasse exige un esprit clair.", "*guide son arme de mêlée dans un arc maîtrisé.*"},
    STRIDER_KICK = {"C'était un salut de l'école des trotteurs.", "*donne un coup de pied rapide et retrouve aussitôt ses appuis.*"},
}
for key,lines in pairs(remaining) do
    local entry = assert(root.texts[key],key)
    append(assert(entry.gruppe,key),lines)
    local meta = addon.hunterSpellbook[key]
    if entry.ziel and meta and (meta.mode == "ENEMY" or meta.mode == "PET" or meta.mode == "TARGET") then append(entry.ziel,lines) end
end
local campVoices = {
    WEAPON = {"Un bon équipement exige de l'entretien, non de l'admiration.", "*vérifie les fixations de l'arme à distance et les munitions.*"},
    CAMP = {"La meilleure histoire de chasse se raconte après le repas.", "*s'assoit près du feu et sort un morceau de cuir à réparer.*"},
    PROVISIONS = {"Un sac soigneusement préparé est un talent très sous-estimé.", "*range les provisions et vérifie les coutures de la sacoche en cuir.*"},
    TROPHY = {"Un trophée doit rappeler la chasse, non remplacer la suivante.", "*examine un morceau de cuir travaillé et en lisse un bord.*"},
    TRACKING = {"La terre ne rédige aucun rapport. Je dois donc observer moi-même.", "*examine avec réflexion les traces au bord du sentier.*"},
    WATCH = {"Quand j'entends un bruit inconnu, je continue d'écouter un peu.", "*s'arrête au bord du camp et écoute sans réveiller les autres.*"},
    WILDERNESS = {"La forêt n'a pas besoin de moi. J'ai besoin d'elle.", "*enjambe délicatement une branche tombée et observe les environs.*"},
    TRAVEL = {"La carte promet un trajet court. Mes pieds ne sont pas du même avis.", "*vérifie les sangles de cuir du paquetage et observe le prochain repère.*"},
    WEATHER = {"Le temps est le seul talent de chasse qu'aucun maître ne peut améliorer.", "*rajuste sa capuche et observe les nuages.*"},
    BOW = {"Une bonne corde d'arc et un esprit calme vont de pair.", "*examine la corde et remet soigneusement une flèche en place.*"},
    FIREARM = {"Le canon doit être propre. L'histoire de chasse peut être enjolivée.", "*essuie l'arme à feu avec un chiffon et vérifie son équipement.*"},
}
for key,lines in pairs(campVoices) do append(assert(root.ambient[key],key),lines) end
