#include "prc_inc_racial"

int StartingConditional()
{
    object oPC = GetPCSpeaker();
    int iRace = MyPRCGetRacialType(oPC);
    int iResult = FALSE;

    if (iRace != IP_CONST_RACIALTYPE_HALFORC)
    {
        iResult = TRUE;
    }

    return iResult;
}
