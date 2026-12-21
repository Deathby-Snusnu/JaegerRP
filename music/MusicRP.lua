-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Original music-inspired roleplay; no song lyrics reproduced.
local _, addon = ...
addon.musicRP = { deDE = {}, enUS = {}, frFR = {} }
addon.musicRPReferences = {}
addon.musicRPReferences.RAPID_FIRE = { artist = "Metallica", song = "Fuel" }
addon.musicRP.deDE.RAPID_FIRE = { "Mehr Tempo, ruhiger Atem! Jetzt zählt der Rhythmus!", "*prüft hastig die Munition und legt wieder an.*" }
addon.musicRP.enUS.RAPID_FIRE = { "More speed, steady breathing! Find the rhythm!", "*checks the ammunition and takes aim again.*" }
addon.musicRP.frFR.RAPID_FIRE = { "Plus de vitesse, un souffle calme ! Trouvons le rythme !", "*vérifie ses munitions et remet en joue.*" }
addon.musicRPReferences.HUNTERS_MARK = { artist = "Guns N' Roses", song = "Welcome to the Jungle" }
addon.musicRP.deDE.HUNTERS_MARK = { "Willkommen in meinem Revier. Ich verliere keine Fährte.", "*mustert die Spuren und hebt langsam die Waffe.*" }
addon.musicRP.enUS.HUNTERS_MARK = { "Welcome to my territory. I never lose a trail.", "*studies the tracks and slowly raises a weapon.*" }
addon.musicRP.frFR.HUNTERS_MARK = { "Bienvenue sur mon territoire. Je ne perds jamais une piste.", "*examine les traces et lève lentement son arme.*" }
addon.musicRPReferences.CALL_PET = { artist = "Amon Amarth", song = "Raise Your Horns" }
addon.musicRP.deDE.CALL_PET = { "Komm, Gefährte! Heute ziehen wir gemeinsam weiter.", "*klopft mit der Hand gegen die Seite und ruft den Begleiter.*" }
addon.musicRP.enUS.CALL_PET = { "Come, companion! Today we travel together.", "*pats a thigh and calls for the companion.*" }
addon.musicRP.frFR.CALL_PET = { "Viens, compagnon ! Aujourd'hui, nous avançons ensemble.", "*tape sur sa cuisse et appelle son compagnon.*" }
addon.musicRPReferences.TRACKING = { artist = "Metallica", song = "Wherever I May Roam" }
addon.musicRP.deDE.TRACKING = { "Ein Weg ist erst zu Ende, wenn niemand mehr eine Spur findet.", "*kniet nieder und prüft die Erde auf frische Abdrücke.*" }
addon.musicRP.enUS.TRACKING = { "A road only ends when no one can follow its tracks.", "*kneels and checks the soil for fresh tracks.*" }
addon.musicRP.frFR.TRACKING = { "Un chemin ne finit que lorsque toute trace disparaît.", "*s'agenouille et cherche des traces fraîches dans la terre.*" }
addon.musicRPReferences.FEED_PET = { artist = "Die Ärzte", song = "Junge" }
addon.musicRP.deDE.FEED_PET = { "Du sollst nicht die Stiefel fressen! Hier, etwas Anständiges.", "*zieht dem Begleiter einen Stiefel aus dem Maul und reicht Futter.*" }
addon.musicRP.enUS.FEED_PET = { "Stop eating the boots! Here, have something proper.", "*retrieves a boot from the companion's mouth and offers food.*" }
addon.musicRP.frFR.FEED_PET = { "Arrête de manger les bottes ! Tiens, un vrai repas.", "*retire une botte de la gueule du compagnon et lui donne à manger.*" }
addon.musicRPReferences.FEIGN_DEATH = { artist = "Guns N' Roses", song = "November Rain" }
addon.musicRP.deDE.FEIGN_DEATH = { "Wenn der Regen kommt, bleibe ich einen Augenblick liegen.", "*sinkt reglos nieder und späht durch halb geschlossene Lider.*" }
addon.musicRP.enUS.FEIGN_DEATH = { "When the rain comes, I shall lie still for a moment.", "*drops motionless and peeks through half-closed eyes.*" }
addon.musicRP.frFR.FEIGN_DEATH = { "Quand vient la pluie, je reste immobile un instant.", "*s'écroule sans bouger et observe entre ses paupières.*" }

-- Called after personal texts, before ordinary class/racial text selection.
-- Extra original spoken lines and actions for existing music-inspired keys.
table.insert(addon.musicRP.deDE.RAPID_FIRE, "Ein Vorrat an Munition ist kein Versprechen. Aber ein guter Anfang.")
table.insert(addon.musicRP.deDE.RAPID_FIRE, "*richtet die Fernkampfwaffe aus und atmet ruhig aus.*")
table.insert(addon.musicRP.enUS.RAPID_FIRE, "A stock of ammunition is no promise. But it is a good start.")
table.insert(addon.musicRP.enUS.RAPID_FIRE, "*aligns the ranged weapon and breathes out slowly.*")
table.insert(addon.musicRP.frFR.RAPID_FIRE, "Une réserve de munitions ne garantit rien. Mais c'est un bon début.")
table.insert(addon.musicRP.frFR.RAPID_FIRE, "*aligne son arme à distance et expire lentement.*")
table.insert(addon.musicRP.deDE.HUNTERS_MARK, "Manche Spuren verschwinden. Euer Schatten verrät Euch.")
table.insert(addon.musicRP.deDE.HUNTERS_MARK, "*zeichnet mit zwei Fingern eine Spur durch den Staub.*")
table.insert(addon.musicRP.enUS.HUNTERS_MARK, "Some tracks vanish. Your shadow tells the tale.")
table.insert(addon.musicRP.enUS.HUNTERS_MARK, "*draws a trail through the dust with two fingers.*")
table.insert(addon.musicRP.frFR.HUNTERS_MARK, "Certaines traces s'effacent. Votre ombre vous trahit.")
table.insert(addon.musicRP.frFR.HUNTERS_MARK, "*dessine une piste dans la poussière de deux doigts.*")

-- Additional original music-inspired pairs, with unchanged reference metadata.
table.insert(addon.musicRP.deDE.RAPID_FIRE, "Jetzt zählt der Rhythmus, nicht das Getöse.")
table.insert(addon.musicRP.deDE.RAPID_FIRE, "*findet mit ruhiger Atmung den Takt der Schüsse.*")
table.insert(addon.musicRP.deDE.HUNTERS_MARK, "Die Wildnis hat mehr Wege, als eure Karte verrät.")
table.insert(addon.musicRP.deDE.HUNTERS_MARK, "*verfolgt die Spur mit wachsamem Blick bis zum nächsten Horizont.*")
table.insert(addon.musicRP.deDE.CALL_PET, "Kein Abenteuer braucht einen einsamen Schluss.")
table.insert(addon.musicRP.deDE.CALL_PET, "*pfeift eine vertraute Melodie und wartet auf die Antwort.*")
table.insert(addon.musicRP.deDE.TRACKING, "Jede Fährte ist ein neuer Takt auf einer alten Straße.")
table.insert(addon.musicRP.deDE.TRACKING, "*hält an einer Wegmarke inne und blickt in die Ferne.*")
table.insert(addon.musicRP.deDE.FEED_PET, "Du bist ein furchtbarer Tischgast. Aber ein hervorragender Gefährte.")
table.insert(addon.musicRP.deDE.FEED_PET, "*teilt die Ration und rückt die Vorratstasche vorsichtshalber außer Reichweite.*")
table.insert(addon.musicRP.deDE.FEIGN_DEATH, "Die Welt darf kurz ohne mich weiterspielen.")
table.insert(addon.musicRP.deDE.FEIGN_DEATH, "*bleibt reglos liegen und zählt schweigend die verstrichenen Atemzüge.*")
table.insert(addon.musicRP.enUS.RAPID_FIRE, "Rhythm matters now, not the uproar.")
table.insert(addon.musicRP.enUS.RAPID_FIRE, "*finds the rhythm of the shots with calm breathing.*")
table.insert(addon.musicRP.enUS.HUNTERS_MARK, "The wilds have more paths than your map reveals.")
table.insert(addon.musicRP.enUS.HUNTERS_MARK, "*follows the trail with vigilant eyes toward the next horizon.*")
table.insert(addon.musicRP.enUS.CALL_PET, "No adventure needs a lonely ending.")
table.insert(addon.musicRP.enUS.CALL_PET, "*whistles a familiar melody and waits for the response.*")
table.insert(addon.musicRP.enUS.TRACKING, "Every trail is a new rhythm on an old road.")
table.insert(addon.musicRP.enUS.TRACKING, "*pauses at a waymark and looks into the distance.*")
table.insert(addon.musicRP.enUS.FEED_PET, "You are a terrible dinner guest but an excellent companion.")
table.insert(addon.musicRP.enUS.FEED_PET, "*shares the ration and moves the supply bag out of reach.*")
table.insert(addon.musicRP.enUS.FEIGN_DEATH, "The world may carry on without me for a moment.")
table.insert(addon.musicRP.enUS.FEIGN_DEATH, "*lies motionless and silently counts the passing breaths.*")
table.insert(addon.musicRP.frFR.RAPID_FIRE, "Le rythme compte maintenant, pas le vacarme.")
table.insert(addon.musicRP.frFR.RAPID_FIRE, "*trouve le rythme des tirs avec un souffle calme.*")
table.insert(addon.musicRP.frFR.HUNTERS_MARK, "La nature a plus de chemins que votre carte n'en révèle.")
table.insert(addon.musicRP.frFR.HUNTERS_MARK, "*suit la piste d'un regard vigilant vers l'horizon.*")
table.insert(addon.musicRP.frFR.CALL_PET, "Aucune aventure n'exige une fin solitaire.")
table.insert(addon.musicRP.frFR.CALL_PET, "*siffle une mélodie familière et attend la réponse.*")
table.insert(addon.musicRP.frFR.TRACKING, "Chaque piste est un nouveau rythme sur une ancienne route.")
table.insert(addon.musicRP.frFR.TRACKING, "*s'arrête près d'un repère et regarde au loin.*")
table.insert(addon.musicRP.frFR.FEED_PET, "Tu es un convive épouvantable, mais un excellent compagnon.")
table.insert(addon.musicRP.frFR.FEED_PET, "*partage la ration et éloigne par précaution la sacoche.*")
table.insert(addon.musicRP.frFR.FEIGN_DEATH, "Le monde peut continuer sans moi un instant.")
table.insert(addon.musicRP.frFR.FEIGN_DEATH, "*reste immobile et compte les souffles en silence.*")

function addon.ChooseMusicText(key)
    if not addon.db or not addon.db.musicEnabled then return nil end
    local chance = addon.db.musicChance or 0
    if chance <= 0 or math.random(100) > chance then return nil end
    local function personalText()
        -- Personal music is optional, uses the current character and locale, and obeys the same chance.
        if type(key) == "string" and type(addon.GetLocalizedPersonalText) == "function" then
            local personal = addon.GetLocalizedPersonalText("MUSIC_" .. key)
            if personal then return personal end
        end
    end
    local function standardText()
        local language = addon.GetOutputLanguage()
        local lines = addon.musicRP[language] and addon.musicRP[language][key]
        if not lines then lines = addon.musicRP.deDE[key] end
        if type(lines) ~= "table" or #lines == 0 then return nil end
        return lines[math.random(#lines)]
    end
    if addon.SelectPersonalOrStandard then
        return addon.SelectPersonalOrStandard(personalText, standardText)
    end
    return personalText() or standardText()
end
