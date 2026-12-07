// Male 09 independent friendly survivor bot.
// This intentionally does NOT hijack a Charger player or load Church Guy AI.

::MALE09_BOT_MODEL <- "models/humans/surviors/male_09_01.mdl";
::MALE09_BOT_SPAWNED <- false;
::MALE09_BOT_RETRY_COUNT <- 0;

function Male09_IsTargetMap()
{
    local map = GetMapName();

    // Leave the first three Death Toll maps alone. The bot joins at the
    // church finale map, then appears on maps in every other campaign.
    if (map == "c10m1_caves" || map == "c10m2_drainage" ||
        map == "c10m3_ranchhouse")
        return false;

    return true;
}

function Male09_FindExistingBot()
{
    local player = null;
    while ((player = Entities.FindByClassname(player, "player")) != null)
    {
        if (!player.IsValid() || !player.IsSurvivor())
            continue;

        if (player.GetModelName() == MALE09_BOT_MODEL)
            return player;
    }
    return null;
}

function Male09_FindChurchSpawn()
{
    // Prefer a map entity associated with the church room on the Death Toll
    // finale. This avoids inheriting the hostile Church Guy NPC's behavior.
    if (GetMapName() == "c10m4_mainstreet")
    {
        local ent = null;
        while ((ent = Entities.FindByName(ent, "*church*")) != null)
        {
            if (ent.IsValid())
                return ent.GetOrigin();
        }
    }

    // Other maps: use a survivor spawn marker when available.
    local marker = null;
    while ((marker = Entities.FindByClassname(marker, "info_survivor_position")) != null)
        if (marker.IsValid())
            return marker.GetOrigin();

    // Last resort: place him beside a living survivor.
    local survivor = null;
    while ((survivor = Entities.FindByClassname(survivor, "player")) != null)
    {
        if (survivor.IsValid() && survivor.IsSurvivor() &&
            NetProps.GetPropInt(survivor, "m_lifeState") == 0)
            return survivor.GetOrigin() + Vector(96, 0, 0);
    }

    return null;
}

function Male09_Spawn()
{
    if (!Male09_IsTargetMap() || MALE09_BOT_SPAWNED)
        return;

    if (Male09_FindExistingBot() != null)
    {
        MALE09_BOT_SPAWNED = true;
        return;
    }

    local spawnOrigin = Male09_FindChurchSpawn();
    if (spawnOrigin == null)
    {
        // Director/map entities may not be ready on round_start. Retry briefly.
        MALE09_BOT_RETRY_COUNT++;
        if (MALE09_BOT_RETRY_COUNT < 20)
            DoEntFire("worldspawn", "RunScriptCode", "Male09_Spawn()", 1.0, null, null);
        else
            printl("[Male 09] Could not find a safe spawn position on " + GetMapName());
        return;
    }

    local bot = Director.CreateSurvivorBot("Nick");
    if (bot == null)
    {
        MALE09_BOT_RETRY_COUNT++;
        if (MALE09_BOT_RETRY_COUNT < 20)
            DoEntFire("worldspawn", "RunScriptCode", "Male09_Spawn()", 1.0, null, null);
        else
            printl("[Male 09] Director.CreateSurvivorBot failed on " + GetMapName());
        return;
    }

    bot.SetModel(MALE09_BOT_MODEL);
    bot.SetOrigin(spawnOrigin);
    bot.SetHealth(100);
    bot.SetMaxHealth(100);

    MALE09_BOT_SPAWNED = true;
    printl("[Male 09] Friendly survivor spawned on " + GetMapName());
}

function OnGameEvent_round_start(params)
{
    MALE09_BOT_SPAWNED = false;
    MALE09_BOT_RETRY_COUNT = 0;

    if (!Male09_IsTargetMap())
        return;

    DoEntFire("worldspawn", "RunScriptCode", "Male09_Spawn()", 3.0, null, null);
}

__CollectEventCallbacks(this, "OnGameEvent_", "GameEventCallbacks", RegisterScriptGameEventListener);
