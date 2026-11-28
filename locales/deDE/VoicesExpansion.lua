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
