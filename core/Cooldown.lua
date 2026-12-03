-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local lastRPText

function addon.CooldownReady()
    return not lastRPText or GetTime() - lastRPText >= addon.db.cooldown
end

function addon.StartCooldown()
    lastRPText = GetTime()
end

function addon.GetRemainingCooldown()
    return lastRPText and math.max(0, addon.db.cooldown - (GetTime() - lastRPText)) or 0
end
