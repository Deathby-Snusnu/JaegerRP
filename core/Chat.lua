-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L

-- Diese Kanaele gelten nur fuer gesprochene Texte.
-- Mit *...* markierte Texte werden immer als EMOTE (/me) gesendet.
addon.channels = {
    AUTO = true,
    SAY = true,
    YELL = true,
    PARTY = true,
    RAID = true,
    INSTANCE_CHAT = true,
}

local racialLanguageIDs = {
    Human = 7,
    Dwarf = 6,
    Gnome = 13,
    NightElf = 2,
    Skyborne = 2,
    Draenei = 35,
    Orc = 1,
    Troll = 14,
    Undead = 33,
    Scourge = 33,
    BloodElf = 10,
    Tauren = 3,
}

function addon.GetChatChannel()
    local channel = addon.db.chatChannel

    if channel == "AUTO" then
        if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
            return "INSTANCE_CHAT"
        elseif IsInRaid() then
            return "RAID"
        elseif IsInGroup() then
            return "PARTY"
        end
        return "SAY"
    end

    if not addon.channels[channel] then
        addon.Notify(L("Ungültiger Sprachkanal. Nutzt /jrp channel.", "Invalid channel. Use /jrp channel.", "Canal invalide. Utilisez /jrp channel."))
        return nil
    end

    if channel == "PARTY" and not IsInGroup()
        or channel == "RAID" and not IsInRaid()
        or channel == "INSTANCE_CHAT" and not IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then
        addon.Notify(L("Der eingestellte Sprachkanal ist hier nicht verfügbar. Nutzt /jrp channel AUTO.", "The selected channel is unavailable here. Use /jrp channel AUTO.", "Canal choisi indisponible ici. Utilisez /jrp channel AUTO."))
        return nil
    end

    return channel
end

local function GetRacialLanguageID()
    local _, race = UnitRace("player")
    local wanted = racialLanguageIDs[race]
    if not wanted then
        return nil
    end

    for index = 1, GetNumLanguages() do
        local _, languageID = GetLanguageByIndex(index)
        if languageID == wanted then
            return languageID
        end
    end

    return nil
end

local function PrepareText(text)
    local startsWithStar = text:sub(1, 1) == "*"
    local endsWithStar = text:sub(-1) == "*"

    if startsWithStar ~= endsWithStar then
        addon.Notify(L("Text nicht gesendet: fehlerhafte Emote-Markierung.", "Text not sent: invalid emote markup.", "Texte non envoyé : balisage d’emote incorrect."))
        return nil, nil
    end

    if startsWithStar and endsWithStar then
        local emoteText = text:sub(2, -2):match("^%s*(.-)%s*$")
        if not emoteText or emoteText == "" then
            addon.Notify(L("Text nicht gesendet: leeres Emote.", "Text not sent: empty emote.", "Texte non envoyé : emote vide."))
            return nil, nil
        end
        return emoteText, true
    end

    return text, false
end

function addon.SendText(text)
    if type(text) ~= "string" or text == "" then
        addon.Notify(L("Kein nutzbarer Text vorhanden.", "No usable text available.", "Aucun texte utilisable."))
        return false
    end

    local message, isEmote = PrepareText(text)
    if not message then
        return false
    end

    if #message > 255 or message:find("[\r\n]") or message:find("|", 1, true) then
        addon.Notify(L("Text nicht gesendet: maximal 255 Bytes, keine Zeilenumbrüche oder Chat-Markierungen.", "Text not sent: maximum 255 bytes, no line breaks or chat markup.", "Texte non envoyé : 255 octets maximum, sans saut de ligne ni balisage de chat."), "error")
        return false
    end

    local channel = isEmote and "EMOTE" or addon.GetChatChannel()
    if not channel then
        return false
    end

    if not C_ChatInfo or type(C_ChatInfo.SendChatMessage) ~= "function" then
        addon.Notify(L("Dieser Client stellt keine unterstützte Chat-API bereit.", "This client provides no supported chat API.", "Ce client ne fournit pas d’API de chat compatible."), "error")
        return false
    end

    local languageID
    if channel == "SAY" or channel == "YELL" then
        local rpChat = _G.RPChatMod
        if type(rpChat) == "table" and type(rpChat.GetChatLanguageID) == "function" then
            languageID = rpChat.GetChatLanguageID(channel)
        else
            languageID = GetRacialLanguageID()
        end
    end

    C_ChatInfo.SendChatMessage(message, channel, languageID)
    return true
end
