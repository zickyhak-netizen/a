// Male 09 Independent Survivor Bot
// Uses stock survivor bot AI. No Church Survivor hostility or targeting logic is loaded.

::MALE09_BOT_MODEL <- "models/survivors/survivor_gambler.mdl";
::MALE09_BOT_SPAWNED <- false;

function Male09_FindChurchSurvivorOrigin()
{
    // Capture the Church Guy's location, then remove that hostile NPC.
    local ent = null;
    while ((ent = Entities.FindByClassname(ent, "npc_survivor")) != null)
    {
        local origin = ent.GetOrigin();
        ent.Kill();
        return origin;
    }
    return null;
}

function Male09_FindExistingBot()
{
    local ent = null;
    while ((ent = Entities.FindByClassname(ent, "player")) != null)
    {
        if (ent.IsSurvivor() && ent.GetModelName() == MALE09_BOT_MODEL)
            return ent;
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

    // Prevent duplicate bots if the survivor roster carries across a map change.
    if (Male09_FindExistingBot() != null)
        return;

    local mapName = GetMapName();
    local spawnOrigin = null;

    if (mapName == "c10m4_mainstreet")
        spawnOrigin = Male09_FindChurchSurvivorOrigin();

    if (spawnOrigin == null)
        spawnOrigin = Male09_FindFallbackSpawn();

    // This is a new, ordinary friendly survivor bot, not a converted Church Guy.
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
