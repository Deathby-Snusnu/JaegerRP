-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.deDE
local function append(pool, additions, targetPool)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
    if targetPool then append(targetPool, additions) end
end
append(root.texts.MEND_PET.gruppe, { "Ruhig, mein Freund. Erst die Wunde, dann die nächste Fährte.", "*kniet neben dem Begleiter und prüft behutsam Fell und Pfoten.*" }, root.texts.MEND_PET.ziel)
append(root.texts.CALL_PET.gruppe, { "Komm her! Die Abenteuer erzählen sich schließlich nicht von allein.", "*pfeift eine kurze, vertraute Tonfolge in den Wind.*" })
append(root.texts.SERPENT_STING.gruppe, { "Ein sauberer Treffer, und die Zeit arbeitet für mich.", "*prüft den Sitz der Munition und verfolgt die Flugbahn aufmerksam.*" }, root.texts.SERPENT_STING.ziel)
append(root.texts.AUTO_SHOT.gruppe, { "Ob Sehne oder Lauf: Entscheidend ist die ruhige Hand.", "*richtet Bogen oder Schusswaffe mit gleichmäßigem Atem aus.*" }, root.texts.AUTO_SHOT.ziel)
append(root.texts.BESTIAL_WRATH.gruppe, { "Wir kämpfen zusammen. Zeig ihnen, was in dir steckt!", "*hebt die Hand zum vertrauten Zeichen für den gemeinsamen Angriff.*" }, root.texts.BESTIAL_WRATH.ziel)
local petLines = { "Mein Gefährte kennt die Wahrheit über mich. Er erzählt sie nur selten.", "*reicht dem Tier die Hand und wartet geduldig auf seine Reaktion.*" }
append(root.ambient.PET, petLines)
for _, pools in ipairs({ root.ambientRacial, root.ambientRacialExtra }) do
    for _, race in pairs(pools) do append(race.PET, petLines) end
end
append(root.ambient.BOW, { "Eine gute Sehne singt nur, wenn die Hand nicht zittert.", "*prüft die Befiederung und legt den Pfeil behutsam zurück.*" })
append(root.ambient.FIREARM, { "Pulver trocken, Mechanik sauber. Dann kann das Abenteuer beginnen.", "*kontrolliert den Verschluss und wischt Ruß von der Schusswaffe.*" })

-- Distinct original hunting voices. No new spell keys or target placeholders.
local individual = {
    CALL_PET = {"Da bist du ja. Ohne dich hätte ich die besten Geschichten allein erlebt.", "*pfeift ein vertrautes Signal und hält nach einer Bewegung Ausschau.*"},
    MEND_PET = {"Ein guter Gefährte verdient mehr als ein flüchtiges Schulterklopfen.", "*untersucht die Verletzungen behutsam und nimmt sich Zeit für die Versorgung.*"},
    REVIVE_PET = {"Die Welt ist groß genug für uns beide. Komm zurück.", "*bleibt neben dem Gefährten und wartet auf ein vertrautes Lebenszeichen.*"},
    FEED_PET = {"Ich teile gern. Aber die Tasche musst du nicht gleich mitessen.", "*nimmt eine passende Futterportion hervor und hält sie in Reichweite.*"},
    DISMISS_PET = {"Geh ein wenig deiner Wege. Wir finden wieder zusammen.", "*senkt die Hand und verabschiedet den Gefährten mit einem ruhigen Zeichen.*"},
    TAME_BEAST = {"Vertrauen ist keine Beute, die man einfach mit nach Hause nimmt.", "*legt die Waffe beiseite und wartet, ohne das Tier zu bedrängen.*"},
    BEAST_TRAINING = {"Wir lernen beide. Ich bin nur besser darin, so zu tun, als wüsste ich schon alles.", "*wiederholt ein Handzeichen und wartet geduldig auf die Reaktion.*"},
    BEAST_LORE = {"Nicht jedes Tier, das stillhält, ist entspannt.", "*beobachtet Haltung, Atem und Bewegungen des Tieres aus respektvoller Entfernung.*"},
    EYES_OF_THE_BEAST = {"Ein vertrauter Weg sieht aus einer anderen Perspektive plötzlich fremd aus.", "*verharrt mit geschlossenen Augen und konzentriert sich auf den Gefährten.*"},
    EAGLE_EYE = {"Über den nächsten Hügel hinaus beginnt die eigentliche Frage.", "*richtet den Blick in die Ferne und hält die Haltung vollkommen ruhig.*"},
    BESTIAL_WRATH = {"Wir sind kein Besitz und kein Befehl. Wir sind ein Gespann.", "*gibt dem Gefährten ein vertrautes Zeichen und richtet die eigene Haltung aus.*"},
    HUNTERS_MARK = {"Eine Spur ist erst dann verloren, wenn ich aufhöre hinzusehen.", "*prägt sich die Richtung und die auffälligen Merkmale der Beute ein.*"},
    AUTO_SHOT = {"Geduld ist meine zweite Waffe.", "*hält die Fernkampfwaffe ruhig und folgt der Bewegung mit den Augen.*"},
    AIMED_SHOT = {"Ein guter Treffer beginnt lange vor dem Schuss.", "*wartet einen ruhigen Atemzug ab und richtet die Waffe sorgfältig aus.*"},
    SERPENT_STING = {"Die Schlange hat mir Geduld beigebracht. Heute zahlt sich die Lektion aus.", "*verfolgt das Geschoss aufmerksam und senkt die Fernkampfwaffe.*"},
    RAPID_FIRE = {"Das Tempo steigt. Der Atem bleibt ruhig.", "*hält die Fernkampfwaffe bereit und findet einen schnelleren Rhythmus.*"},
    RAPTOR_STRIKE = {"Nicht jede Begegnung lässt sich auf Distanz führen.", "*führt einen entschlossenen Hieb mit der Nahkampfwaffe aus.*"},
    FREEZING_TRAP = {"Für die nächste Bewegung ist eine längere Pause vorgesehen.", "*beobachtet den kalten Schimmer am Boden mit einem zufriedenen Nicken.*"},
    FROST_TRAP = {"Der Winter kommt heute in einem sehr kleinen Paket.", "*verfolgt, wie sich Reif über das Gelände ausbreitet.*"},
    IMMOLATION_TRAP = {"Die Glut hat mehr Geduld als mancher Jagdgast.", "*beobachtet den kurz aufflackernden Feuerschein aus einiger Entfernung.*"},
    EXPLOSIVE_TRAP = {"Ein lauter Einwand gegen unvorsichtige Schritte.", "*wendet den Blick kurz vom hellen Aufleuchten ab.*"},
    TRACK_BEASTS = {"Die Wildnis schreibt ihre Geschichten mit Pfoten, Hufen und Krallen.", "*betrachtet verschiedene Abdrücke und sucht nach einer zusammenhängenden Fährte.*"},
    TRACK_HUMANOIDS = {"Stiefel erzählen erstaunlich viel über die Eile ihrer Besitzer.", "*betrachtet die Abdrücke einer Reihe von Stiefeln und prüft ihre Richtung.*"},
    TRACK_UNDEAD = {"Auch wer keinen Atem mehr braucht, hinterlässt Spuren.", "*hält kurz inne und mustert die ungewöhnlichen Zeichen am Wegesrand.*"},
    TRACK_HIDDEN = {"Das Auffälligste an diesem Ort ist, was hier fehlt.", "*lässt den Blick über die scheinbar ungestörte Umgebung wandern.*"},
    TRACK_ELEMENTALS = {"Nicht jede Fährte braucht Füße.", "*beobachtet die auffälligen Veränderungen in Staub und Luft.*"},
    TRACK_DEMONS = {"Eine fremde Unruhe liegt in der Luft.", "*prüft die Umgebung mit wachsamem Blick und hält kurz inne.*"},
    TRACK_GIANTS = {"Die Fußspuren sind beinahe eigene Geländemerkmale.", "*betrachtet die gewaltigen Abdrücke mit hochgezogenen Brauen.*"},
    TRACK_DRAGONKIN = {"Große Schwingen bedeuten nicht, dass die Erde schweigt.", "*blickt zwischen den Spuren am Boden und dem Himmel hin und her.*"},
    ASPECT_HAWK = {"Der Horizont ist heute näher als sonst.", "*hebt den Blick und konzentriert sich auf die Ferne.*"},
    ASPECT_CHEETAH = {"Wer zuerst ankommt, kann den anderen schon das Feuer vorbereiten.", "*lockert die Schultern und nimmt einen federnden Schritt auf.*"},
    ASPECT_MONKEY = {"Ein bisschen Beweglichkeit erspart erstaunlich viele blaue Flecken.", "*verlagert leichtfüßig das Gewicht und lockert die Knie.*"},
    ASPECT_BEAST = {"Die Wildnis ist kein Kostüm. Sie ist eine Art, aufmerksam zu sein.", "*hält inne und lauscht mit geschärften Sinnen.*"},
    ASPECT_PACK = {"Wir gehen gemeinsam. Niemand muss allein hinterherlaufen.", "*blickt über die Gruppe und passt den eigenen Schritt an.*"},
    ASPECT_WILD = {"Der Wald lehrt uns nicht nur zu jagen, sondern auch auszuhalten.", "*atmet tief durch und richtet die Haltung gegen die Widerstände der Umgebung aus.*"},
    FEIGN_DEATH = {"Ich bin vorübergehend nicht zuständig.", "*sinkt reglos zu Boden und hält die Augenlider beinahe geschlossen.*"},
    DISENGAGE = {"Ein Rückschritt ist manchmal der klügste Schritt des Tages.", "*weicht mit einer schnellen Bewegung aus und gewinnt Abstand.*"},
    DETERRENCE = {"Heute muss ich niemandem beweisen, wie hart mein Kopf ist.", "*richtet die Waffe defensiv aus und bleibt in Bereitschaft.*"},
}
for key, lines in pairs(individual) do
    local entry = assert(root.texts[key],key)
    append(assert(entry.gruppe,key),lines)
    local meta = addon.hunterSpellbook[key]
    if entry.ziel and meta and (meta.mode == "ENEMY" or meta.mode == "PET" or meta.mode == "TARGET") then
        append(entry.ziel,lines)
    end
end
