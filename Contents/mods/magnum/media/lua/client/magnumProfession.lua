------------------------------------------------------------
-- Magnum Profession : Zoolander Mod for PZ (Build 41)
-- Registers the "Magnum" profession and "ModelsFigure" trait
------------------------------------------------------------

local function registerMagnum()
    -- Make sure the factories exist
    if not TraitFactory or not TraitFactory.addTrait then return end
    if not ProfessionFactory or not ProfessionFactory.addProfession then return end

    --------------------------------------------------------
    -- Trait : ModelsFigure
    --------------------------------------------------------
    local trait = TraitFactory.getTrait("ModelsFigure")
    if not trait then
        trait = TraitFactory.addTrait(
            "ModelsFigure",
            getText("ModelsFigure"),
            -4,
            getText("ModelsFigureDesc"),
            false
        )

        if trait then
            trait:addXPBoost(Perks.Fitness, -3)
            trait:addXPBoost(Perks.Strength, -4)
            print("[Magnum] Zoolander trait 'ModelsFigure' added.")
        end
    end

    --------------------------------------------------------
    -- Profession : Magnum
    --------------------------------------------------------
    local prof = ProfessionFactory.getProfession("Magnum")
    if not prof then
        prof = ProfessionFactory.addProfession(
            "Magnum",
            getText("Magnum"),
            "profession_magnum",
            0
        )

        if prof then
            prof:addFreeTrait("Nutritionist")
            prof:addFreeTrait("ModelsFigure")
            prof:addFreeTrait("KeenHearing")
            prof:addFreeTrait("SlowLearner")
            prof:addXPBoost(Perks.Nimble, 1)
            prof:setDescription(getText("MagnumDesc"))
            print("[Magnum] Profession 'Magnum' registered.")
        end
    end
end

-- Runs once when the game finishes booting
Events.OnGameBoot.Add(registerMagnum)
