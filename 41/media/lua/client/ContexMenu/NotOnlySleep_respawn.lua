NotOnlySleep = {}

local BED_SPRITES = {
    "bed_01_0", "bed_01_1", "bed_01_2", "bed_01_3",
    "bed_01_4", "bed_01_5", "bed_01_6", "bed_01_7",
    "bed_01_8", "bed_01_9", "bed_01_10", "bed_01_11",
    "bed_01_16", "bed_01_17", "bed_01_18", "bed_01_19",
    "fixtures_bedroom_01_0", "fixtures_bedroom_01_1",
    "fixtures_bedroom_01_8", "fixtures_bedroom_01_9",
}

local function isBed(object)
    if not object:getSprite() or not object:getSprite():getName() then
        return false
    end

    local spriteName = object:getSprite():getName()

    for i = 1, #BED_SPRITES do
        if string.find(spriteName, BED_SPRITES[i], 1) ~= nil then
            return true
        end
    end

    return false
end

function NotOnlySleep.SetSpawnPoint(player, bedObject)
    if not player or not bedObject then return end

    local square = bedObject:getSquare()
    local x = square.getX()
    local y = square.getY()
    local z = square.getz()

    local modData = player.getModData()
    modData.NotOnlySleep_SpawnX = x
    modData.NotOnlySleep_SpawnY = y
    modData.NotOnlySleep_SpawnZ = z

    player:Say("Established spawn point.")

    print("NotOnlySleep: Spawn point set on :" .. x .. " Y:" .. y .. " Z:" .. z)
end

function OnlySleep.ContexMenu(playerNum, context, worldobjects)
    local player = getSpecificPlayer(playerNum)
    local bedObject = nill

    for i, object in ipairs(worldobjects) do
        if isBed(object) then
            bedObject = object
            break
        end
    end

    if bedObject then
        local option = context:addOption("Set spawnpoint", player, NotOnlySleep.SetSpawnPoint, bedObject)
        local tooltip = ISWorldObjectContextMenu.addTooltip()
        tooltip.description = "Respawn here after died"
        option.toolTip = tooltip
    end
end

local funtion OnCreatePlayer(playerNum, player)
    local modDate = player.getModData()

    if modData.NotOnlySleep_SpawnX then
        local x = modData.NotOnlySleep_SpawnX
        local y = modData.NotOnlySleep_SpawnY
        local z = modData.NotOnlySleep_SpawnZ

        player:setX(x)
        player:setY(y)
        player:setZ(z)

        print("NotOnlySleep: Player Spawn X:" .. x .. " Y:" .. y .. " Z:" .. z)
    end
end

Events.OnFillWorldObjetContexMenu.Add(NotOnlySleep.ContexMenu)
Events.OnPlayerDeath.Add(OnPlayerDeath)
Events.OnCreatePlayer.Add(OncreatePlayer)