//:://////////////////////////////////////////////////
//:: prc_pwonspawn.nss
/*
	PRC onSpawn catch all for any code that isn't 
	already in nw_c2_default9
	
 */
//:://////////////////////////////////////////////////

#include "x0_i0_anims"

void main()
{
    // ***** Spawn-In Conditions ***** //

    int bRanged = GetLocalInt(OBJECT_SELF, "bRangedAttacker");
    if (bRanged == TRUE)
        SetCombatCondition(X0_COMBAT_FLAG_RANGED);

    // * Fire User Defined Event 1002
    // *
     SetSpawnInCondition(NW_FLAG_PERCIEVE_EVENT);

    // * Fire User Defined Event 1005
    // *
     SetSpawnInCondition(NW_FLAG_ATTACK_EVENT);

    // * Fire User Defined Event 1008
    // *
     SetSpawnInCondition(NW_FLAG_DISTURBED_EVENT);

    // * Fire User Defined Event 1003
    // *
     SetSpawnInCondition(NW_FLAG_END_COMBAT_ROUND_EVENT);

    // * Fire User Defined Event 1004
    // *
     SetSpawnInCondition(NW_FLAG_ON_DIALOGUE_EVENT);	

	ExecuteScript("prc_npc_spawn", OBJECT_SELF);	
}
