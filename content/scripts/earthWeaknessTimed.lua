local Base = require("spells/timed")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script
function Script:convertBonuses(mechanics)
    local bonuses = Base.convertBonuses(self, mechanics)
    for _, bonus in pairs(bonuses) do
        bonus.sourceID = "ab-bad-ending-assets:abbe_earthWeak"
        bonus.sourceSecondaryID = 0
    end
    return bonuses
end
return Script
