// Male 09 independent friendly survivor.
// The Church Survivor's hostile VScript is deliberately NOT included.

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

function Male09_FindChurchGuy()
{
    // The original Church Survivor is used only as a spawn-location marker.
    // Remove that hostile NPC and replace him with a normal survivor bot.
    local ent = null;
    while ((ent = Entities.FindByClassname(ent, "npc_survivor")) != null)
    {
        local pos = ent.GetOrigin();
        ent.Kill();
        return pos;
    }
    return null;
}

function Male09_FindSpawnPosition()
{
    local posEnt = null;
    while ((posEnt = Entities.FindByClassname(posEnt, "info_survivor_position")) != null)
        return posEnt.GetOrigin();

    local survivor = null;
    while ((survivor = Entities.FindByClassname(survivor, "player")) != null)
    {
        if (survivor.IsValid() && survivor.IsSurvivor())
            return survivor.GetOrigin() + Vector(80, 0, 0);
    }
    return Vector(0, 0, 0);
}

function Male09_ShouldSpawnOnThisMap()
{
    local map = GetMapName();

    // Death Toll: wait until the actual church map, then let the bot travel
    // naturally into the finale map with the rest of the team.
    if (map == "c10m1_caves" || map == "c10m2_drainage" || map == "c10m3_ranchhouse")
        return false;

    return true;
}

function Male09_Spawn()
{
    if (Male09_FindBot() != null || !Male09_ShouldSpawnOnThisMap())
        return;

    local origin = null;
    if (GetMapName() == "c10m4_mainstreet")
        origin = Male09_FindChurchGuy();

    if (origin == null)
        origin = Male09_FindSpawnPosition();

    local bot = Director.CreateSurvivorBot("Nick");
    if (bot == null)
    {
        printl("[Male 09] CreateSurvivorBot failed.");
        return;
    }

    bot.SetModel(MALE09_BOT_MODEL);
    bot.SetOrigin(origin + Vector(32, 0, 0));
    bot.SetAngles(QAngle(0, 0, 0));
    bot.SetHealth(100);
    printl("[Male 09] Friendly survivor added on " + GetMapName());
}

function OnGameEvent_round_start(params)
{
    if (MALE09_BOT_SPAWN_PENDING)
        return;

    MALE09_BOT_SPAWN_PENDING = true;
    // Let the map's survivor entities finish spawning before checking roster.
    DoEntFire("worldspawn", "RunScriptCode", "Male09_Spawn()", 2.0, null, null);
}

__CollectEventCallbacks(this, "OnGameEvent_", "GameEventCallbacks", RegisterScriptGameEventListener);
