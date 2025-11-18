------------------------------------------------------------
-- Magnum.lua : Zoolander Mod for PZ (B41)
-- Magnum profession + "Can't turn left" gag
------------------------------------------------------------

-- 🔧 Globals for the gag
local gagCooldown   = 0
local hasMovedRight = false
local hasMovedBack  = false
local leftWasDown   = false

------------------------------------------------------------
-- 🧾 Helper: is this player actually Magnum?
-- (B41: profession lives on the descriptor)
------------------------------------------------------------
local function IsMagnumPlayer(player)
    if not player then return false end

    local desc = player:getDescriptor()
    if not desc then return false end

    local profession = desc:getProfession()
    if not profession then return false end

    -- This must match the ID you used in ProfessionFactory.addProfession
    return profession == "Magnum"
end

------------------------------------------------------------
-- 🎯 Apply starting stats when a Magnum is created
------------------------------------------------------------
local function Magnum_OnCreatePlayer(id)
    local player = getSpecificPlayer(id)
    if not player then return end

    if not IsMagnumPlayer(player) then return end

    local xp = player:getXp()
    if not xp then return end

    xp:setXPToLevel(Perks.Fitness, 4)
    xp:setXPToLevel(Perks.Strength, 1)
    xp:setXPToLevel(Perks.Nimble, 2)
end

Events.OnCreatePlayer.Add(Magnum_OnCreatePlayer)

------------------------------------------------------------
-- 😂 Can't-turn-left gag (Zoolander Movement Lock)
------------------------------------------------------------
local function Magnum_OnPlayerUpdate(player)
    if not player or player:isDead() then return end

    -- Only touch the local player
    if player ~= getSpecificPlayer(0) then return end

    -- Only run the gag for Magnum profession
    if not IsMagnumPlayer(player) then return end

    -- Keyboard must exist
    if not Keyboard or not isKeyDown then return end

    local aDown = isKeyDown(Keyboard.KEY_A) or isKeyDown(Keyboard.KEY_LEFT)
    local dDown = isKeyDown(Keyboard.KEY_D) or isKeyDown(Keyboard.KEY_RIGHT)
    local sDown = isKeyDown(Keyboard.KEY_S) or isKeyDown(Keyboard.KEY_DOWN)

    if dDown then hasMovedRight = true end
    if sDown and hasMovedRight then hasMovedBack = true end

    if aDown and not (hasMovedRight and hasMovedBack) then
        if not leftWasDown and gagCooldown <= 0 then
            player:Say("I'm not an ambi-turner...")
            gagCooldown = 60
        end

        -- Stop movement
        player:setVariable("bSneaking", false)
        player:setVariable("bRunning", false)
        player:setVariable("bMoving", false)
        player:setForceOverrideAnim(true)
        player:setSpeedMod(0.0)

        -- Freeze position
        local x = player:getX()
        local y = player:getY()
        player:setX(x)
        player:setY(y)
    end

    -- When the left key is released, reset the gag sequence
    if not aDown and leftWasDown then
        hasMovedRight = false
        hasMovedBack  = false
    end

    leftWasDown = aDown
    if gagCooldown > 0 then gagCooldown = gagCooldown - 1 end
end

Events.OnPlayerUpdate.Add(Magnum_OnPlayerUpdate)
