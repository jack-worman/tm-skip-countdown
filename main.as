[Setting name="Countdown (ms)" min=0 max=1500 description="How long the car waits at the start before it can drive. The game waits 1500 ms; 0 removes the countdown."]
int S_CountdownMs = 0;

[Setting name="Also in campaign mode" description="The official campaign, Track of the Day and club campaigns run in campaign mode. Turn this off to keep the normal countdown there."]
bool S_InCampaign = true;

bool g_Intercepting = false;
bool g_Respawning = false;
string g_LastSkippedMode = "";

void Main() {
    StartIntercept();
}

void OnEnabled() {
    StartIntercept();
}

void OnDisabled() {
    StopIntercept();
}

void OnDestroyed() {
    StopIntercept();
}

void StartIntercept() {
    if (g_Intercepting) return;
    Dev::InterceptProc("CSmArenaRulesMode", "SpawnPlayer", OnSpawnPlayer);
    g_Intercepting = true;
}

void StopIntercept() {
    if (!g_Intercepting) return;
    Dev::ResetInterceptProc("CSmArenaRulesMode", "SpawnPlayer", OnSpawnPlayer);
    g_Intercepting = false;
}

/**
 * Only these modes take every race time from the car's own start time. Others, such as stunt,
 * Royal Time Attack and multiplayer modes, also time sessions, segments or rounds from the start
 * time they planned, so an earlier start would give the player extra time or wrong times.
 */
bool IsSupportedMode(const string &in modeName) {
    string name = modeName.ToLower();
    if (name.Contains("tm_playmap_local")) return true;
    return S_InCampaign && name.Contains("tm_campaign_local");
}

/**
 * Re-issues the game mode's SpawnPlayer(Player, ClanNum, Armor, PlayerSpawn, ActivationDate)
 * with an earlier activation date. The stack holds the last argument at offset 0.
 */
bool OnSpawnPlayer(CMwStack &in stack, CMwNod@ nod) {
    if (g_Respawning) return true;

    auto mode = cast<CSmArenaRulesMode>(nod);
    if (mode is null) return true;

    string modeName = string(mode.ServerModeName);
    if (!IsSupportedMode(modeName)) {
        if (modeName != g_LastSkippedMode) {
            trace("Keeping the normal countdown in " + modeName);
            g_LastSkippedMode = modeName;
        }
        return true;
    }

    int activationDate = stack.CurrentInt(0);
    int shortenedDate = int(mode.Now) + Math::Clamp(S_CountdownMs, 0, 1500);
    // A negative date spawns the car without activating it, as during the map intro.
    if (activationDate < 0 || activationDate <= shortenedDate) return true;

    auto spawn = cast<CGameScriptMapSpawn>(stack.CurrentNod(1));
    auto player = cast<CSmScriptPlayer>(stack.CurrentNod(4));
    if (spawn is null || player is null) return true;

    g_Respawning = true;
    try {
        mode.SpawnPlayer(player, stack.CurrentInt(3), stack.CurrentInt(2), spawn, shortenedDate);
    } catch {
        g_Respawning = false;
        warn("Couldn't shorten the countdown, so the game's own spawn goes ahead: " + getExceptionInfo());
        return true;
    }
    g_Respawning = false;
    return false;
}
