-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L

-- Dynamic text-key listing, including keys added through RP Text Studio.
-- "list": usable for this character; "list racial": racial keys for this race;
-- "list all": all races/classes, with source labels.
local function ShowDynamicList(mode, kind)
    if mode ~= "" and mode ~= "racial" and mode ~= "all" then
        addon.Notify(L("Benutzung: /", "Usage: /", "Utilisation : /") .. kind .. " list [racial|all]")
        return
    end
    local race = addon.GetPlayerRaceToken and addon.GetPlayerRaceToken() or select(2, UnitRace("player"))
    local _, class = UnitClass("player")
    local found = {}
    local function Add(key, source)
        if type(key) ~= "string" then return end
        if not found[key] then found[key] = {} end
        found[key][source] = true
    end
    local function Flat(pool, source)
        if type(pool) ~= "table" then return end
        for key, val in pairs(pool) do
            if type(val) == "table" then Add(key, source) end
        end
    end
    local function Racial(pool, source)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for raceKey, values in pairs(pool) do Flat(values, source .. ":" .. raceKey) end
        else
            Flat(pool[race], source .. ":" .. tostring(race))
        end
    end
    local function Class(pool, source)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for classKey, values in pairs(pool) do Flat(values, source .. ":" .. classKey) end
        else
            Flat(pool[class], source .. ":" .. tostring(class))
        end
    end
    local function RaceClass(pool)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for raceKey, classes in pairs(pool) do
                for classKey, values in pairs(classes) do
                    Flat(values, L("Rasse+Klasse:", "Race+Class:", "Race+Classe :") .. raceKey .. "/" .. classKey)
                end
            end
        else
            local classes = pool[race]
            if type(classes) == "table" then Flat(classes[class], L("Rasse+Klasse:", "Race+Class:", "Race+Classe :") .. tostring(race) .. "/" .. tostring(class)) end
        end
    end
    local lang = addon.GetOutputLanguage and addon.GetOutputLanguage() or "deDE"
    for _, locale in ipairs({lang, "deDE"}) do
        local data = addon.localeData and addon.localeData[locale]
        if type(data) == "table" then
            if mode ~= "racial" then
                if kind == "prp" then
                    for _, tableName in ipairs({"Blessings", "Auras", "Seals", "Abilities"}) do Flat(data[tableName], tableName) end
                    if type(data.GreaterBlessings) == "table" then
                        for key, val in pairs(data.GreaterBlessings) do
                            if type(val) == "table" then Add("GREATER_" .. key, "GreaterBlessings") end
                        end
                    end
                elseif kind == "rc" then
                    Flat(data.generalTexts, L("Allgemein", "General", "Général"))
                    Class(data.classTexts, L("Klasse", "Class", "Classe"))
                    RaceClass(data.raceClassTexts)
                else
                    Flat(data.texts, L("Allgemein", "General", "Général"))
                end
            end
            if kind == "prp" then Racial(data.Racial, L("Rasse", "Race", "Race"))
            elseif kind == "rc" then Racial(data.raceTexts, L("Rasse", "Race", "Race"))
            else Racial(data.racial, L("Rasse", "Race", "Race")) end
        end
    end
    if mode ~= "racial" and type(addon.db) == "table" then Flat(addon.db.personalTexts, L("Persönlich", "Personal", "Personnel")) end
    if mode ~= "racial" and addon.GetLocalizedPersonalTexts then Flat(addon.GetLocalizedPersonalTexts(), L("Persönlich", "Personal", "Personnel")) end
    local keys = {}
    for key in pairs(found) do keys[#keys + 1] = key end
    table.sort(keys)
    addon.Notify(L("Textschlüssel (", "Text keys (", "Clés de texte (") .. (mode == "" and L("aktuell", "current", "actuel") or mode) .. "): " .. #keys)
    if #keys == 0 then addon.Notify(L("Keine passenden Textschlüssel gefunden.", "No matching text keys found.", "Aucune clé de texte correspondante.")) end
    for _, key in ipairs(keys) do
        if mode == "all" then
            local sources = {}
            for source in pairs(found[key]) do sources[#sources + 1] = source end
            table.sort(sources)
            addon.Notify(key .. " [" .. table.concat(sources, ", ") .. "]")
        else
            addon.Notify(key)
        end
    end
end

local function ShowHelp()
    addon.CommandHelp("/jrp")
    addon.Notify("/jrp personal chance [0-100]")
    addon.Notify("/jrp help | list [racial|all] | status")
    addon.Notify("/jrp chance 0-100 | /jrp cooldown 0-3600")
    addon.Notify("/jrp channel [SAY | YELL | PARTY | RAID | INSTANCE_CHAT | AUTO]")
    addon.Notify("/jrp language deDE|enUS|frFR")
    addon.Notify(L("/jrp <textschlüssel> - keine automatische Ausgabe bei Aktionen.", "/jrp <key> - no automatic output on actions.", "/jrp <clé> - pas de sortie automatique lors des actions."))
    addon.Notify(L("*...* markiert /me-Emotes; normale Texte nutzen den eingestellten Sprachkanal.", "*...* marks /me emotes; normal texts use the selected chat channel.", "*...* marque les emotes /me ; les autres textes utilisent le canal choisi."))
end

local function HandleNumber(command, argument)
    local maximum = command == "chance" and 100 or 3600
    local value = tonumber(argument)

    if not argument:match("^%d+$") or not addon.ValidNumber(value, maximum) then
        addon.Notify(L("Benutzung: /jrp ", "Usage: /jrp ", "Utilisation : /jrp ") .. command .. L(" <ganze Zahl 0-", " <integer 0-", " <entier 0-") .. maximum .. ">")
        return
    end

    local key = command == "chance" and "textChance" or "cooldown"
    addon.db[key] = value
    addon.Notify(command .. ": " .. value)
end

local function HandleChannel(argument)
    if argument == "" then
        addon.Notify(L("Aktueller Sprachkanal: ", "Current chat channel: ", "Canal actuel : ") .. addon.db.chatChannel)
        return
    end

    local channel = argument:upper()
    if not addon.channels[channel] then
        addon.Notify(L("Sprachkanäle: AUTO, SAY, YELL, PARTY, RAID, INSTANCE_CHAT", "Channels: AUTO, SAY, YELL, PARTY, RAID, INSTANCE_CHAT", "Canaux : AUTO, SAY, YELL, PARTY, RAID, INSTANCE_CHAT"))
        addon.Notify(L("Emotes werden automatisch als /me ausgegeben.", "Emotes are sent as /me automatically.", "Les emotes sont envoyées automatiquement en /me."))
        return
    end

    addon.db.chatChannel = channel
    addon.Notify(L("Sprachkanal: ", "Chat channel: ", "Canal : ") .. channel)
end

local function HandleList()
    local found = {}

    for key in pairs(addon.texts) do
        found[key] = true
    end
    if addon.db then
        for key in pairs(addon.GetPersonalTextKeys()) do
            found[key] = true
        end
    end

    local keys = {}
    for key in pairs(found) do
        keys[#keys + 1] = key
    end

    table.sort(keys)
    for _, key in ipairs(keys) do
        addon.Notify(key)
    end
end


local function HandleLanguage(argument)
    if argument == "" then
        addon.Notify(L("Ausgabesprache: ", "Output language: ", "Langue de sortie : ") .. addon.GetOutputLanguage() .. " (deDE, enUS, frFR)")
        return
    end
    local aliases = { de = "deDE", dede = "deDE", deDE = "deDE", en = "enUS", enus = "enUS", enUS = "enUS", fr = "frFR", frfr = "frFR", frFR = "frFR" }
    local language = aliases[argument] or aliases[string.lower(argument or "")]
    if not language or not addon.outputLanguages[language] then
        addon.Notify(L("Sprachen: deDE, enUS, frFR", "Languages: deDE, enUS, frFR", "Langues : deDE, enUS, frFR"))
        return
    end
    local ok, reason = addon.SetOutputLanguage(language)
    if not ok then
        if reason == "not_loaded" then
            addon.Notify(L("Sprachdateien für ", "Language files for ", "Fichiers de langue pour ") .. language .. L(" wurden nicht geladen. Bitte AddOn-Dateien/TOC prüfen.", " were not loaded. Check addon files/TOC.", " non chargés. Vérifiez les fichiers/TOC."), "error")
        else
            addon.Notify(L("Sprache konnte nicht aktiviert werden.", "Language could not be activated.", "Impossible d’activer la langue."), "error")
        end
        return
    end
    addon.Notify(L("Ausgabesprache: ", "Output language: ", "Langue de sortie : ") .. language .. " (" .. addon.outputLanguageNames[language] .. ")")
end

local function HandleAmbient(argument)
    local cmd, rest = (argument or ""):match("^(%S+)%s*(.-)%s*$")
    cmd = cmd and cmd:lower() or "status"
    if cmd == "on" or cmd == "off" then
        addon.db.ambientEnabled = cmd == "on"
        addon.ResetAmbientTimer()
    elseif cmd == "chance" then
        local n = tonumber(rest)
        if not n or n%1~=0 or n<0 or n>100 then addon.Notify("ambient chance 0-100");return end
        addon.db.ambientChance=n
    elseif cmd == "interval" then
        local a,b=rest:match("^(%d+)%s+(%d+)$")
        a,b=tonumber(a),tonumber(b)
        if not a or not b or a<30 or b<a or a>3600 or b>7200 then addon.Notify("ambient interval MIN MAX (30..3600 / 30..7200)");return end
        addon.db.ambientMinInterval=a;addon.db.ambientMaxInterval=b;addon.ResetAmbientTimer()
    elseif cmd == "combat" then
        if rest ~= "on" and rest ~= "off" then addon.Notify("ambient combat on|off");return end
        addon.db.ambientInCombat = rest == "on"
    elseif cmd == "test" then
        local category=rest:upper()
        if category=="" then category=nil end
        if category and not addon.GetLocalePoolExact(addon.GetOutputLanguage(),"ambient",category) then addon.Notify(L("Unbekannte Kategorie: ", "Unknown category: ", "Catégorie inconnue : ")..category);return end
        if not addon.TryAmbient(category,true) then addon.Notify(L("Ambient derzeit nicht verfügbar (Klasse/Kampf/Cooldown/Aktivierung).", "Ambient currently unavailable (class/combat/cooldown/activation).", "Ambiance indisponible (classe/combat/recharge/activation).")); end
        return
    elseif cmd ~= "status" then
        addon.Notify(L("ambient on|off, chance N, interval MIN MAX, combat on|off, test [KATEGORIE], status", "ambient on|off, chance N, interval MIN MAX, combat on|off, test [CATEGORY], status", "ambient on|off, chance N, interval MIN MAX, combat on|off, test [CATÉGORIE], status"));return
    end
    addon.Notify(string.format(L("Ambient: %s | Chance: %d%% | Intervall: %d-%ds | Kampf: %s", "Ambient: %s | Chance: %d%% | Interval: %d-%ds | Combat: %s", "Ambiance : %s | Chance : %d%% | Intervalle : %d-%ds | Combat : %s"), addon.db.ambientEnabled and L("an", "on", "actif") or L("aus", "off", "inactif"), addon.db.ambientChance, addon.db.ambientMinInterval, addon.db.ambientMaxInterval, addon.db.ambientInCombat and L("an", "on", "actif") or L("aus", "off", "inactif")))
end

local function HandleMusic(argument)
    local action, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    action = (action or ""):lower()
    if action == "on" or action == "off" then
        addon.db.musicEnabled = action == "on"
    elseif action == "chance" then
        local n = tonumber(value)
        if not addon.ValidNumber(n, 100) then
            addon.Notify("music chance 0-100")
            return
        end
        addon.db.musicChance = n
    elseif action ~= "" and action ~= "status" then
        addon.Notify("music on|off|status|chance 0-100")
        return
    end
    addon.Notify(string.format(L("MusicRP: %s | Chance %d%%", "MusicRP: %s | Chance %d%%", "MusicRP : %s | Chance %d%%"), addon.db.musicEnabled and L("an", "on", "actif") or L("aus", "off", "inactif"), addon.db.musicChance))
end

function addon.HandleCommand(message)
    if not addon.ready then
        addon.Notify(L("Noch nicht geladen. Bitte wartet auf PLAYER_LOGIN.", "Not loaded yet. Wait for PLAYER_LOGIN.", "Pas encore chargé. Attendez PLAYER_LOGIN."))
        return
    end

    local command, argument = (message or ""):match("^%s*(%S+)%s*(.-)%s*$")
    command = command and command:lower() or "help"
    argument = argument or ""

    if command == "?" then command = "help" end
    if addon.HandlePersonalChanceCommand and addon.HandlePersonalChanceCommand(command, argument, "/jrp") then return end
    if addon.HandleCommandQuery(command, argument, "/jrp") then return end
    if command == "help" and argument == "" then
        ShowHelp()
    elseif command == "list" then
        ShowDynamicList(argument:lower(), "jrp")
    elseif command == "status" and argument == "" then
        addon.CommandStatus()
    elseif command == "debug" and argument == "" then
        addon.CommandDebug("HUNTER")
    elseif command == "chance" or command == "cooldown" then
        HandleNumber(command, argument)
    elseif command == "ambient" then
        HandleAmbient(argument)
    elseif command == "music" then
        HandleMusic(argument)
    elseif command == "channel" then
        HandleChannel(argument)
    elseif command == "language" or command == "lang" then
        HandleLanguage(argument)
    elseif argument ~= "" then
        addon.Notify(L("Benutzung: /jrp <textschlüssel>. /jrp help zeigt die Befehle.", "Usage: /jrp <key>. /jrp help lists commands.", "Utilisation : /jrp <clé>. /jrp help affiche les commandes."))
    else
        addon.TryText(command)
    end
end

SLASH_JAEGERRP1 = "/jrp"
SLASH_JAEGERRP2 = "/jaegerrp"
SlashCmdList.JAEGERRP = addon.HandleCommand
