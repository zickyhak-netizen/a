// Survivors as Common Infected
// Replaces survivor player models only. Team, weapons, health and survivor gameplay remain unchanged.

::SACOMMON_MODELS <- [
    "models/infected/common_male_tshirt_cargos.mdl",
    "models/infected/common_male_dressShirt_jeans.mdl",
    "models/infected/common_male_formal.mdl",
    "models/infected/common_female_tankTop_jeans.mdl"
];

function SACOMMON_ApplyToPlayer(player)
{
    if (player == null || !player.IsValid())
        return;

    // Only alter survivor players, never infected bots or special infected.
    if (player.GetTeam() != 2)
        return;

    local slot = player.GetPlayerUserId();
    if (slot == null || slot < 0)
        slot = 0;

    local index = slot % SACOMMON_MODELS.len();
    player.SetModel(SACOMMON_MODELS[index]);
}

function OnGameEvent_player_spawn(params)
{
    if (!("userid" in params))
        return;

    local player = GetPlayerFromUserID(params.userid);
    if (player == null || !player.IsValid())
        return;

    SACOMMON_ApplyToPlayer(player);
}

function OnGameEvent_round_start(params)
{
    local player = null;
    while ((player = Entities.FindByClassname(player, "player")) != null)
        SACOMMON_ApplyToPlayer(player);
}

__CollectGameEventCallbacks(this);
