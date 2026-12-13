-- SPDX-License-Identifier: MPL-2.0
local addon = {}
for line in io.lines("JaegerRP.toc") do
    local path = line:gsub("\\","/")
    if path == "data/Spellbook.lua" or path:match("^locales/.*%.lua$") or path=="music/MusicRP.lua" then
        assert(loadfile(path))("JaegerRP",addon)
    end
end
local races={"Dwarf","Human","NightElf","Orc","Tauren","Troll","SkyborneHighOrder","SkyborneWindshaper","Skyborne"}
local categories={"PET","WEAPON","TRACKING","CAMP","WILDERNESS","WEATHER","PROVISIONS","TROPHY","BOW","FIREARM","WATCH","TRAVEL"}
local function valid(s)
    assert(type(s)=="string" and #s>0 and #s<=255 and not s:find("[%c|]"),s)
    assert(not s:find("%s",1,true) and not s:find("%p",1,true),s)
    assert((s:sub(1,1)=="*")==(s:sub(-1)=="*"),s)
end
local function pair(pool)
    assert(type(pool)=="table" and #pool>=2,"missing pair")
    local a,b=pool[#pool-1],pool[#pool]
    valid(a);valid(b)
    assert(a:sub(1,1)~="*" and b:sub(1,1)=="*",b)
    return a,b
end
for _,lang in ipairs({"deDE","enUS","frFR"}) do
    local d=addon.localeData[lang]
    local n=0
    local seen={}
    for key in pairs(addon.hunterSpellbook) do
        local entry=assert(d.texts[key],lang.."/"..key)
        local a,b=pair(entry.gruppe)
        assert(not seen[a] and not seen[b],lang.."/"..key)
        seen[a]=true;seen[b]=true;n=n+1
    end
    assert(n==58)
    for _,race in ipairs(races) do
        for _,key in ipairs({"CALL_PET","MEND_PET","AIMED_SHOT"}) do
            local a,b=pair(d.racial[race][key].gruppe)
            assert(not seen[a] and not seen[b],race.."/"..key)
            seen[a]=true;seen[b]=true
        end
        local p=(d.ambientRacial[race] or {}).PET or d.ambientRacialExtra[race].PET
        local a,b=pair(p)
        assert(not seen[a] and not seen[b],race.."/PET")
        seen[a]=true;seen[b]=true
        for _,s in ipairs(p) do assert(not s:find("OldSooty",1,true),s) end
    end
    for _,key in ipairs(categories) do pair(d.ambient[key]) end
    for key,lines in pairs(addon.musicRP[lang]) do
        assert(#lines>=4 and #lines%2==0,key)
        pair(lines)
    end
end
print("JaegerRP: 58 spellbook voices, nine racial profiles, 12 ambient categories and six MusicRP pools per locale")
