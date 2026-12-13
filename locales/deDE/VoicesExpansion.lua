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

-- Distinct ability and ambient pools for all existing voice profiles.
local racialHunts = {
    Dwarf = {CALL_PET={"Komm her. Der Weg ist noch lang und der Proviant noch nicht alle.", "*klopft auf den Proviantbeutel und pfeift vertraut.*"}, AIMED_SHOT={"Ein guter Schuss hält auch einer Prüfung am Amboss stand.", "*setzt die Stiefel fest auf und legt mit der Ruhe einer Schmiedearbeit an.*"}, MEND_PET={"Du hast mir oft den Rücken freigehalten. Jetzt bin ich dran.", "*nimmt eine saubere Binde aus der Ledertasche und kümmert sich um den Gefährten.*"}, PET={"Ein treuer Gefährte verdient seinen Anteil. Und manchmal meinen dazu.", "*öffnet den Proviantbeutel und wartet mit einem geduldigen Grinsen.*"}},
    Human = {CALL_PET={"Komm zurück. Unsere Patrouille ist noch nicht beendet.", "*gibt ein klares Rufsignal und schaut den Weg entlang.*"}, AIMED_SHOT={"Die Übung auf dem Schießplatz zahlt sich heute aus.", "*richtet die Fernkampfwaffe mit eingeübter Haltung aus.*"}, MEND_PET={"Kein Mitglied der Patrouille bleibt unversorgt.", "*kniet ruhig neben dem Gefährten und prüft die Verletzungen.*"}, PET={"Ein guter Wachposten und ein guter Freund. Beides verdient Respekt.", "*legt eine Hand auf die Tasche und wartet auf den Gefährten.*"}},
    NightElf = {CALL_PET={"Der Hain ruft uns weiter, mein Gefährte.", "*gibt einen leisen, vertrauten Ruf zwischen den Bäumen ab.*"}, AIMED_SHOT={"Ein stiller Augenblick zwischen zwei Blättern genügt.", "*wartet reglos, bis sich die Bewegung des Waldes beruhigt.*"}, MEND_PET={"Möge Elune uns Zeit schenken, die Wunde zu versorgen.", "*senkt sich behutsam neben das Tier und spricht mit leiser Stimme.*"}, PET={"Ein freier Gefährte ist ein Geschenk, kein Besitz.", "*lässt dem Tier Raum und beobachtet seine freiwillige Annäherung.*"}},
    Orc = {CALL_PET={"Komm, Gefährte. Die Sippe zählt auf uns beide.", "*hebt die Faust zum vertrauten Zeichen und wartet.*"}, AIMED_SHOT={"Ein sicherer Treffer ist mehr wert als ein lauter Ruf.", "*stellt die Füße fest und richtet die Waffe ohne Hast aus.*"}, MEND_PET={"Du bist Teil meiner Sippe. Das ist keine leere Rede.", "*beugt sich entschlossen zum Gefährten und versorgt dessen Wunden.*"}, PET={"Treue misst man an gemeinsam getragenen Lasten.", "*teilt die Ration und wartet, bis der Gefährte bereit ist.*"}},
    Tauren = {CALL_PET={"Die Erde trägt uns weiter. Komm, wir gehen gemeinsam.", "*senkt den Kopf und ruft das Tier in ruhigem Ton.*"}, AIMED_SHOT={"Die Ebene lehrt uns, auf den richtigen Augenblick zu warten.", "*spürt den Boden unter den Hufen und legt ruhig an.*"}, MEND_PET={"Die Erdenmutter möge dir Kraft schenken, während ich mich kümmere.", "*kniet mit behutsamen Bewegungen neben dem Gefährten nieder.*"}, PET={"Wir gehen verschiedene Schritte, aber wir gehören zum selben Kreis.", "*hält dem Tier die offene Hand hin und wartet still.*"}},
    Troll = {CALL_PET={"Heh, komm zurück. Die Loa haben noch einen Weg für uns.", "*pfeift einen kurzen Rhythmus und lauscht auf die Antwort.*"}, AIMED_SHOT={"Der richtige Augenblick hat seinen eigenen Trommelschlag.", "*hält die Waffe ruhig und wartet einen gedachten Takt ab.*"}, MEND_PET={"Die Loa haben uns beide nicht umsonst so weit gebracht.", "*murmelt einen leisen Wunsch und versorgt den Gefährten.*"}, PET={"Manche Gefährten kennen den Rhythmus besser als ich.", "*summt eine kurze Tonfolge und schaut dem Tier vergnügt zu.*"}},
    SkyborneHighOrder = {CALL_PET={"Die Ordnung unseres Weges ist erst vollständig, wenn wir beide da sind.", "*zeichnet ein präzises Rufzeichen in die Luft und wartet.*"}, AIMED_SHOT={"Der Wind liefert die Frage. Die ruhige Haltung liefert die Antwort.", "*richtet die Haltung in einer ruhigen, ausgewogenen Bewegung aus.*"}, MEND_PET={"Verantwortung für einen Gefährten beginnt mit Aufmerksamkeit.", "*ordnet das Verbandszeug sorgfältig und versorgt den Gefährten behutsam.*"}, PET={"Vertrauen wächst nicht durch Vorschriften, sondern durch Beständigkeit.", "*legt die Ausrüstung beiseite und schenkt dem Tier ungeteilte Aufmerksamkeit.*"}},
    SkyborneWindshaper = {CALL_PET={"Komm, der nächste Wind wartet nicht auf uns.", "*pfeift in die Brise und sucht mit den Augen nach dem Gefährten.*"}, AIMED_SHOT={"Eine Böe ist eine Einladung, den Augenblick neu zu wählen.", "*wartet, bis die Böe nachlässt, und richtet die Waffe geschmeidig aus.*"}, MEND_PET={"Wir haben noch viele freie Wege vor uns. Erst wirst du wieder fit.", "*lässt die Brise über die Hände streichen und wendet sich dem Gefährten zu.*"}, PET={"Ein Gefährte, der freiwillig bleibt, ist die schönste Form von Freiheit.", "*wartet mit offener Haltung, während das Tier die Umgebung erkundet.*"}},
    Skyborne = {CALL_PET={"Unter demselben Himmel finden wir einander wieder.", "*hebt die Hand zu einem vertrauten Signal gegen den Himmel.*"}, AIMED_SHOT={"Ein klarer Horizont und ein ruhiger Atemzug.", "*richtet den Blick über die offene Weite und nimmt sorgfältig Maß.*"}, MEND_PET={"Der Himmel bleibt, auch wenn wir eine Weile rasten müssen.", "*kniet neben dem Gefährten und arbeitet mit ruhigen Händen.*"}, PET={"Manche Reisen sind gerade wegen ihrer Gesellschaft schön.", "*blickt kurz zum Himmel und schenkt dem Tier einen ruhigen Augenblick.*"}},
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
    SCARE_BEAST = {"Ein Warnruf genügt. Die Wildnis kennt ihre Grenzen.", "*richtet sich auf und gibt einen entschlossenen Warnruf von sich.*"},
    SUMMON_HAWK = {"Manche Wege versteht man erst, wenn man sie von oben betrachtet.", "*hebt den Arm zu einem lautlosen Gruß in Richtung Himmel.*"},
    TRANQUILIZING_SHOT = {"Weniger Aufregung. Mehr Vernunft. Das wäre auch für mich eine gute Regel.", "*richtet die Waffe mit besonderer Ruhe aus und beobachtet die Reaktion.*"},
    INTIMIDATION = {"Mein Gefährte braucht keine lange Vorstellung.", "*gibt dem Gefährten ein knappes Zeichen und bleibt aufmerksam.*"},
    ARCANE_SHOT = {"Heute übernimmt die Magie einen Teil der Jagdarbeit.", "*verfolgt den arkanen Lichtschein des Geschosses mit konzentriertem Blick.*"},
    CONCUSSIVE_SHOT = {"Ein kleiner Vorsprung kann einen langen Weg bedeuten.", "*setzt einen gezielten Schuss und beobachtet die folgende Bewegung.*"},
    DISTRACTING_SHOT = {"Hier spielt die Musik. Und ich übernehme den unangenehmen Teil.", "*macht mit einem auffälligen Schuss auf die eigene Position aufmerksam.*"},
    MULTI_SHOT = {"Heute gibt es mehr als eine offene Rechnung.", "*wechselt mit geübter Bewegung zwischen mehreren Zielen.*"},
    SCORPID_STING = {"Der Skorpid lehrt, dass ein kleiner Stich große Folgen haben kann.", "*lässt ein Geschoss fliegen und beobachtet aufmerksam die Reaktion.*"},
    TRUESHOT_AURA = {"Ruhige Hände und klare Augen. Wir kennen unser Handwerk.", "*blickt zu den Gefährten und richtet die eigene Waffe mit neuer Zuversicht aus.*"},
    FLARE = {"Die Dunkelheit hat heute ihre letzte Ausrede verbraucht.", "*verfolgt den hellen Schein, der die Umgebung ausleuchtet.*"},
    VIPER_STING = {"Manche Kräfte versiegen leiser als ein Bach im Sommer.", "*beobachtet nach dem Schuss wachsam die veränderte Haltung der Beute.*"},
    SNIPER_SHOT = {"Entfernung ist kein Grund zur Eile.", "*nimmt mit ruhigem Blick sorgfältig Maß und hält einen Augenblick inne.*"},
    VOLLEY = {"Heute bekommt die Luft eine ungewohnte Menge Gesellschaft.", "*richtet die Fernkampfwaffe auf das gewählte Gebiet und verfolgt die Geschosse.*"},
    SCATTER_SHOT = {"Ein wenig Unordnung verschafft mir Zeit zum Nachdenken.", "*setzt einen überraschenden Schuss und hält die nächste Bewegung bereit.*"},
    WING_CLIP = {"Der nächste Schritt wird wohl etwas länger dauern.", "*setzt einen kurzen Nahkampfhieb und gewinnt wieder Abstand.*"},
    MONGOOSE_BITE = {"Die kleine Manguste wartet nicht, bis der große Gegner fertig ist.", "*weicht flink aus und antwortet mit einer kurzen Gegenbewegung.*"},
    COUNTERATTACK = {"Danke für die Gelegenheit. Ich werde sie nicht verschwenden.", "*nutzt den kurzen freien Augenblick für einen entschlossenen Gegenhieb.*"},
    LACERATE = {"Auch im Nahkampf braucht die Jagd einen klaren Kopf.", "*führt die Nahkampfwaffe in einem kontrollierten Bogen.*"},
    STRIDER_KICK = {"Das war ein Gruß aus der Schule der Weitschreiter.", "*setzt einen raschen Tritt und findet sofort wieder festen Stand.*"},
}
for key,lines in pairs(remaining) do
    local entry = assert(root.texts[key],key)
    append(assert(entry.gruppe,key),lines)
    local meta = addon.hunterSpellbook[key]
    if entry.ziel and meta and (meta.mode == "ENEMY" or meta.mode == "PET" or meta.mode == "TARGET") then append(entry.ziel,lines) end
end
local campVoices = {
    WEAPON = {"Gute Ausrüstung verlangt Pflege, nicht Bewunderung.", "*prüft die Befestigungen der Fernkampfwaffe und die Munition.*"},
    CAMP = {"Die beste Jagdgeschichte wird erst nach dem Essen erzählt.", "*setzt sich an den Rand des Lagerfeuers und zieht ein Stück Leder zur Reparatur hervor.*"},
    PROVISIONS = {"Eine sorgfältig gepackte Tasche ist ein sehr unterschätztes Talent.", "*ordnet die Vorräte und prüft die Nähte der Ledertasche.*"},
    TROPHY = {"Eine Trophäe soll an die Jagd erinnern, nicht die nächste ersetzen.", "*betrachtet ein Stück bearbeitetes Leder und glättet eine Kante.*"},
    TRACKING = {"Die Erde schreibt keine Berichte. Deshalb muss ich selbst hinsehen.", "*betrachtet die Spuren am Rand des Pfades mit nachdenklichem Blick.*"},
    WATCH = {"Wenn ich etwas höre, das ich nicht kenne, höre ich erst einmal weiter zu.", "*hält am Lagerrand inne und lauscht, ohne die anderen zu wecken.*"},
    WILDERNESS = {"Der Wald braucht mich nicht. Ich brauche den Wald.", "*tritt behutsam über einen gefallenen Ast und betrachtet die Umgebung.*"},
    TRAVEL = {"Die Karte verspricht einen kurzen Weg. Meine Füße haben dazu eine andere Meinung.", "*prüft die Lederriemen des Gepäcks und betrachtet die nächste Wegmarke.*"},
    WEATHER = {"Wetter ist das einzige Jagdtalent, das sich nicht beim Lehrer verbessern lässt.", "*zieht die Kapuze zurecht und betrachtet die Wolken.*"},
    BOW = {"Eine gute Sehne und ein ruhiger Kopf gehören zusammen.", "*betrachtet die Sehne und legt einen Pfeil sorgfältig zurück.*"},
    FIREARM = {"Der Lauf soll sauber sein. Die Jagdgeschichte darf ruhig etwas übertrieben werden.", "*wischt die Schusswaffe mit einem Tuch ab und prüft die Ausrüstung.*"},
}
for key,lines in pairs(campVoices) do append(assert(root.ambient[key],key),lines) end
