Scriptname SexLabStatistics Hidden

int Property LastUpdate_GameTime = 0   AutoReadOnly

int Property SecondsInScene = 1   AutoReadOnly

int Property XP_Vaginal = 2   AutoReadOnly

int Property XP_Anal = 3   AutoReadOnly

int Property XP_Oral = 4   AutoReadOnly

int Property PartnersMale = 5   AutoReadOnly

int Property PartnersFemale = 6   AutoReadOnly

int Property PartnersFuta = 7   AutoReadOnly

int Property PartnersCreature = 8   AutoReadOnly

int Property TimesOral = 9   AutoReadOnly

int Property TimesVaginal = 10  AutoReadOnly

int Property TimesAnal = 11  AutoReadOnly

int Property TimesMasturbated = 12  AutoReadOnly

int Property TimesSubmissive = 13  AutoReadOnly

int Property TimesDominant = 14  AutoReadOnly

int Property TimesTotal = 15  AutoReadOnly

int Property Sexuality = 16  AutoReadOnly

int Property Arousal = 17  AutoReadOnly

int Property Sexuality_Hetero = 0 AutoReadOnly

int Property Sexuality_Homo = 1 AutoReadOnly

int Property Sexuality_Bi = 2 AutoReadOnly

int Property ENC_Any = 0	AutoReadOnly Hidden

int Property ENC_Victim = 1	AutoReadOnly Hidden

int Property ENC_Assault = 2	AutoReadOnly Hidden

int Property ENC_Submissive = 3	AutoReadOnly Hidden

int Property ENC_Dominant = 4	AutoReadOnly Hidden

Actor[] Function GetAllTrackedActors() Global
	Return SexLabInterface.ActorsWithValue("tracked")
EndFunction

Actor[] Function GetAllTrackedUniqueActorsSorted() Global
	Actor[] tracked = SexLabInterface.ActorsWithValue("tracked")
	Actor[] out = SexLabInterface.ActorsOfSize(0)
	Int i = 0
	While i < tracked.Length
		If tracked[i].GetLeveledActorBase().IsUnique()
			out = sslUtility.PushActor(tracked[i], out)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

float Function GetStatistic(Actor akActor, int id) Global
	Return SexLabInterface.SkillGet(akActor, SexLabInterface.StatisticKey(id))
EndFunction

int Function GetSexuality(Actor akActor) Global
	Return MapSexuality(SexLabInterface.SkillGet(akActor, "Sexuality"))
EndFunction

int Function MapSexuality(float aiSexualityStat) Global
	If aiSexualityStat >= 65.0
		Return 0
	ElseIf aiSexualityStat <= 35.0
		Return 1
	EndIf
	Return 2
EndFunction

Function SetCustomStatFlt(Actor akActor, String asStat, float afValue) Global
	SexLabInterface.SetFormValue(akActor, "custom." + asStat, afValue as String)
EndFunction

Function SetCustomStatStr(Actor akActor, String asStat, String asValue) Global
	SexLabInterface.SetFormValue(akActor, "custom." + asStat, asValue)
EndFunction

float Function GetCustomStatFlt(Actor akActor, String asStat, float afDefault = 0.0) Global
	String value = SexLabInterface.GetFormValue(akActor, "custom." + asStat)
	If value == ""
		Return afDefault
	EndIf
	Return value as Float
EndFunction

String Function GetCustomStatStr(Actor akActor, String asStat, String asDefault = "") Global
	String value = SexLabInterface.GetFormValue(akActor, "custom." + asStat)
	If value == ""
		Return asDefault
	EndIf
	Return value
EndFunction

bool Function HasCustomStat(Actor akActor, String asStat) Global
	Return SexLabInterface.GetFormValue(akActor, "custom." + asStat) != ""
EndFunction

Function DeleteCustomStat(Actor akActor, String asStat) Global
	SexLabInterface.SetFormValue(akActor, "custom." + asStat, "")
EndFunction

Actor[] Function GetAllEncounters(Actor akActor) Global
	Return SexLabInterface.ActorsUnder(akActor, "met.")
EndFunction

Actor[] Function GetAllEncounteredVictims(Actor akActor) Global
	Return SexLabInterface.ActorsUnder(akActor, "asl.")
EndFunction

Actor[] Function GetAllEncounteredAssailants(Actor akActor) Global
	Return SexLabInterface.ActorsUnder(akActor, "vic.")
EndFunction

Actor Function GetMostRecentEncounter(Actor akActor, int aiEncounterType) Global
	If aiEncounterType == 1
		Return SexLabInterface.LastOf(akActor, "aggressor")
	ElseIf aiEncounterType == 2
		Return SexLabInterface.LastOf(akActor, "victim")
	ElseIf aiEncounterType == 3
		Return SexLabInterface.LastOf(akActor, "dominant")
	ElseIf aiEncounterType == 4
		Return SexLabInterface.LastOf(akActor, "submissive")
	EndIf
	Return SexLabInterface.LastOf(akActor, "partner")
EndFunction

float Function GetLastEncounterTime(Actor akActor, Actor akPartner) Global
	Return SexLabInterface.GetFormValue(akActor, "metlast." + akPartner.GetFormID()) as Float
EndFunction

int Function GetTimesMet(Actor akActor, Actor akPartner) Global
	Return SexLabInterface.GetFormValue(akActor, "met." + akPartner.GetFormID()) as Int
EndFunction

int Function GetTimesVictimzed(Actor akActor, Actor akAssailant) Global
	Return SexLabInterface.GetFormValue(akActor, "vic." + akAssailant.GetFormID()) as Int
EndFunction

int Function GetTimesAssaulted(Actor akActor, Actor akVictim) Global
	Return SexLabInterface.GetFormValue(akActor, "asl." + akVictim.GetFormID()) as Int
EndFunction

int Function GetTimesSubmissive(Actor akActor, Actor akPartner) Global
	Return SexLabInterface.GetFormValue(akActor, "sub." + akPartner.GetFormID()) as Int
EndFunction

int Function GetTimesDominant(Actor akActor, Actor akPartner) Global
	Return SexLabInterface.GetFormValue(akActor, "dom." + akPartner.GetFormID()) as Int
EndFunction

String[] Function GetAllCustomStatIDs(Actor akActor) Global
	Return SexLabInterface.GetFormKeys(akActor, "custom.")
EndFunction

Function SetStatistic(Actor akActor, int id, float afValue) Global
	SexLabInterface.SkillSet(akActor, SexLabInterface.StatisticKey(id), afValue)
EndFunction

Function SetSexuality(Actor akActor, int mapping) Global
	Float value = 100.0
	If mapping == 1
		value = 0.0
	ElseIf mapping == 2
		value = 50.0
	EndIf
	SexLabInterface.SkillSet(akActor, "Sexuality", value)
EndFunction

Function AddEncounter(Actor akActor, Actor akPartner, int aiEncounterType) Global
	SexLabInterface.AddEncounter(akActor, akPartner, aiEncounterType)
EndFunction

Function ResetStatistics(Actor akActor) Global
	SexLabInterface.ResetStats(akActor)
EndFunction

