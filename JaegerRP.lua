-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

-- Login und globale oeffentliche API des AddOns.
local _, addon = ...
local L = addon.Console.L

JaegerRP = addon
addon.ready = false

function addon.TryText(key)
    if not addon.ready then
        addon.Notify(L("Noch nicht geladen. Bitte wartet auf PLAYER_LOGIN.", "Not loaded yet. Wait for PLAYER_LOGIN.", "Pas encore chargé. Attendez PLAYER_LOGIN."))
        return false
    end
    if not addon.isHunter then
        addon.Notify(L("RP-Texte sind nur für Jäger verfügbar.", "RP texts are only available for hunters.", "Textes RP réservés aux chasseurs."))
        return false
    end
    if type(key) ~= "string" or key == "" then
        addon.Notify(L("Benutzung: /jrp <textschlüssel>. /jrp list zeigt alle Texte.", "Usage: /jrp <key>. /jrp list lists all texts.", "Utilisation : /jrp <clé>. /jrp list affiche tous les textes."))
        return false
    end

    if addon.FlushPendingAmbient and addon.FlushPendingAmbient() then return true end
    key = key:upper()
    local text = addon.BuildText(key)
    if not text then
        addon.Notify(L("Kein nutzbarer Text für ", "No usable text for ", "Aucun texte utilisable pour ") .. key .. L(" vorhanden.", " available.", " disponible."))
        return false
    end
    if not addon.CooldownReady() then
        return false
    end
    if math.random(100) > addon.db.textChance then
        return false
    end
    if not addon.SendText(text) then
        return false
    end
    addon.StartCooldown()
    return true
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function()
    addon.InitializeDatabase()
    local _, class = UnitClass("player")
    addon.isHunter = class == "HUNTER"
    addon.ready = true
    addon.StartAmbientSystem()
    addon.Console.Login()
end)
