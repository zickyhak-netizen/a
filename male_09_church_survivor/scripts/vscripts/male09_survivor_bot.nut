// Male 09 independent friendly survivor bot.
// Deliberately does not include or execute the Church Survivor's hostile AI.

::MALE09_BOT_MODEL <- "models/humans/surviors/male_09_01.mdl";
::MALE09_BOT_SPAWN_PENDING <- false;

function Male09_FindBot()
{
    local ent = null;
    while ((ent = Entities.FindByClassname(ent, "player")) != null)
    {
        if (ent.IsValid() && ent.IsSurvivor() && ent.GetModelName() == MALE09_BOT_MODEL)
            return ent;
    }
    return null;
}

function Male09_FindSpawnPosition()
{
    // Use a named church encounter entity as a location marker if present.
    // Never kill arbitrary npc_survivor entities.
    if (GetMapName() == "c10m4_mainstreet")
    {
        local ent = null;
        while ((ent = Entities.FindByName(ent, "*church*")) != null)
        {
            if (ent.IsValid())
                return ent.GetOrigin();
        }
    }

    local survivor = null;
    while ((survivor = Entities.FindByClassname(survivor, "player")) != null)
    {
        if (survivor.IsValid() && survivor.IsSurvivor())
            return survivor.GetOrigin() + Vector(96, 0, 0);
    }

    local spawn = null;
    while ((spawn = Entities.FindByClassname(spawn, "info_survivor_position")) != null)
        return spawn.GetOrigin();

    return Vector(0, 0, 0);
}

function Male09_ShouldSpawnOnThisMap()
{
    // The Death Toll church encounter remains untouched. Join the team
    // after that encounter, then spawn on maps in all other campaigns.
    local map = GetMapName();
    if (map == "c10m1_caves" || map == "c10m2_drainage" ||
        map == "c10m3_ranchhouse" || map == "c10m4_mainstreet")
        return false;

    return true;
}

function Male09_Spawn()
{
    if (!Male09_ShouldSpawnOnThisMap() || Male09_FindBot() != null)
        return;

    local bot = Director.CreateSurvivorBot("Nick");
    if (bot == null)
    {
        printl("[Male 09] CreateSurvivorBot failed on " + GetMapName());
        return;
    }

    bot.SetModel(MALE09_BOT_MODEL);
    bot.SetOrigin(Male09_FindSpawnPosition());
    bot.SetHealth(100);
    printl("[Male 09] Friendly survivor added on " + GetMapName());
}

function OnGameEvent_round_start(params)
{
    if (MALE09_BOT_SPAWN_PENDING)
        return;

    MALE09_BOT_SPAWN_PENDING = true;
    DoEntFire("worldspawn", "RunScriptCode", "Male09_Spawn()", 3.0, null, null);
}

__CollectEventCallbacks(this, "OnGameEvent_", "GameEventCallbacks", RegisterScriptGameEventListener);
