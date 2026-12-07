// Survivors as Common Infected
// Replaces survivor player models only. Team, weapons, health and survivor gameplay remain unchanged.

::SACOMMON_MODELS <- [
    "models/infected/common_male_tshirt_calm.mdl",
    "models/infected/common_male_dressshirt_calm.mdl",
    "models/infected/common_male_suit.mdl",
    "models/infected/common_female_tanktop_jeans.mdl"
];

::SACOMMON_APPLIED <- {};

function SACOMMON_ApplyToPlayer(player)
{
    if (player == null || !player.IsValid())
        return;

    // Only alter survivor players, never infected bots or special infected.
    if (player.GetTeam() != 2)
        return;

    local slot = player.GetPlayerUserId();
    if (slot == null)
        slot = 0;

    local index = (slot < 0 ? 0 : slot) % SACOMMON_MODELS.len();
    local model = SACOMMON_MODELS[index];

    player.SetModel(model);
    SACOMMON_APPLIED[player] <- model;
}

function OnGameEvent_player_spawn(params)
{
    if (!("userid" in params))
        return;

    local player = GetPlayerFromUserID(params.userid);
    if (player == null || !player.IsValid())
        return;

    // Spawn events can fire before the survivor's final model is assigned.
    // Run the assignment on the next script frame as well.
    SACOMMON_ApplyToPlayer(player);
}

function OnGameEvent_round_start(params)
{
    SACOMMON_APPLIED.clear();
    local player = null;
    while ((player = Entities.FindByClassname(player, "player")) != null)
        SACOMMON_ApplyToPlayer(player);
}

__CollectGameEventCallbacks(this);
