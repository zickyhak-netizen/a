// Survivors as Common Infected
// Loaded by the custom coop mutation.

::SACOMMON_MODELS <- [
    "models/infected/common_male_tshirt_cargos.mdl",
    "models/infected/common_male_dressShirt_jeans.mdl",
    "models/infected/common_male_formal.mdl",
    "models/infected/common_female_tankTop_jeans.mdl"
];

function SACOMMON_Apply(player)
{
    if (player == null || !player.IsValid() || player.GetTeam() != 2)
        return;

    local userid = player.GetPlayerUserId();
    if (userid < 0)
        userid = 0;

    local model = SACOMMON_MODELS[userid % SACOMMON_MODELS.len()];
    player.SetModel(model);
    printl("[Survivors as Common Infected] Applied " + model);
}

function OnGameEvent_player_spawn(params)
{
    if (!("userid" in params))
        return;
    SACOMMON_Apply(GetPlayerFromUserID(params.userid));
}

function OnGameEvent_round_start(params)
{
    local player = null;
    while ((player = Entities.FindByClassname(player, "player")) != null)
        SACOMMON_Apply(player);
}

__CollectEventCallbacks(this, "OnGameEvent_", "GameEventCallbacks", RegisterScriptGameEventListener);
