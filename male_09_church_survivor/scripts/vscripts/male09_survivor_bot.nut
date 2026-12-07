// Male 09 Independent Survivor Bot
// This deliberately does NOT run or preserve the original Church Survivor AI.

::MALE09_BOT_MODEL <- "models/survivors/survivor_gambler.mdl";
::MALE09_BOT_SPAWNED <- false;

function Male09_FindChurchSurvivorOrigin()
{
    // The Church Survivor is an NPC in the Death Toll church map.
    // Reuse only its position, never its behavior or entity.
    local ent = null;
    while ((ent = Entities.FindByClassname(ent, "npc_survivor")) != null)
    {
        local model = ent.GetModelName();
        if (model != null && model != "")
            return ent.GetOrigin();
    }
    return null;
}

function Male09_FindFallbackSpawn()
{
    local ent = null;
    while ((ent = Entities.FindByClassname(ent, "info_survivor_position")) != null)
        return ent.GetOrigin();

    local player = null;
    while ((player = Entities.FindByClassname(player, "player")) != null)
    {
        if (player.IsSurvivor())
            return player.GetOrigin() + Vector(80, 0, 0);
    }
    return Vector(0, 0, 0);
}

function Male09_SpawnBot()
{
    if (MALE09_BOT_SPAWNED)
        return;
    MALE09_BOT_SPAWNED = true;

    local spawnOrigin = null;
    local mapName = GetMapName();

    if (mapName == "c10m4_mainstreet")
        spawnOrigin = Male09_FindChurchSurvivorOrigin();

    if (spawnOrigin == null)
        spawnOrigin = Male09_FindFallbackSpawn();

    // Create a normal friendly survivor bot, not a converted Church Guy.
    local bot = Director.CreateSurvivorBot("Nick");
    if (bot == null)
    {
        printl("[Male 09 Bot] Could not create survivor bot.");
        return;
    }

    bot.SetModel(MALE09_BOT_MODEL);
    bot.SetOrigin(spawnOrigin + Vector(48, 0, 0));
    bot.SetAngles(QAngle(0, 0, 0));
    bot.SetHealth(100);

    printl("[Male 09 Bot] Friendly survivor spawned on " + mapName);
}

function OnGameplayStart()
{
    Male09_SpawnBot();
}
