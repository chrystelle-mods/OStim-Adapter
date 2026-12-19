Scriptname sslCreatureAnimationSlots extends sslAnimationSlots

string Function GetRaceKey(Race RaceRef) Global
	Return SexLabInterface.RaceKey(RaceRef)
EndFunction

string Function GetRaceKeyByID(string RaceID) Global
	Return SexLabInterface.RaceKey(SexLabInterface.RaceByEditorID(RaceID))
EndFunction

Function AddRaceID(string RaceKey, string RaceID) Global
	SexLabInterface.AddRaceKey(SexLabInterface.RaceByEditorID(RaceID), RaceKey)
EndFunction

bool Function HasRaceID(string RaceKey, string RaceID) Global
	Return SexLabInterface.RaceKey(SexLabInterface.RaceByEditorID(RaceID)) == RaceKey
EndFunction

bool Function HasRaceKey(string RaceKey) Global
	Return SexLabInterface.StringIndex(SexLabInterface.AllRaceKeys(), RaceKey) >= 0
EndFunction

bool Function ClearRaceKey(string RaceKey) Global
	Return False
EndFunction

bool Function HasRaceIDType(string RaceID) Global
	Return SexLabInterface.RaceKey(SexLabInterface.RaceByEditorID(RaceID)) != ""
EndFunction

bool Function HasCreatureType(Actor ActorRef) Global
	Return ActorRef && SexLabInterface.RaceKey(ActorRef.GetLeveledActorBase().GetRace()) != ""
EndFunction

bool Function HasRaceType(Race RaceRef) Global
	Return SexLabInterface.RaceKey(RaceRef) != ""
EndFunction

string[] Function GetAllRaceKeys(Race RaceRef = none) Global
	Return SexLabInterface.RaceKeyArray(RaceRef)
EndFunction

string[] Function GetAllRaceIDs(string RaceKey) Global
	Race[] races = SexLabInterface.RacesForKey(RaceKey)
	String[] out = Utility.CreateStringArray(races.Length)
	Int i = 0
	While i < races.Length
		out[i] = SexLabInterface.RaceEditorID(races[i])
		i += 1
	EndWhile
	Return out
EndFunction

Race[] Function GetAllRaces(string RaceKey) Global
	Return SexLabInterface.RacesForKey(RaceKey)
EndFunction

sslBaseAnimation[] Function GetByRace(int ActorCount, Race RaceRef)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, SexLabInterface.RaceKey(RaceRef), -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetByRaceTags(int ActorCount, Race RaceRef, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagsSuppressed, RequireAll, SexLabInterface.RaceKey(RaceRef), -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetByRaceKey(int ActorCount, string RaceKey)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, RaceKey, -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetByRaceKeyTags(int ActorCount, string RaceKey, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagsSuppressed, RequireAll, RaceKey, -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetByCreatureActors(int ActorCount, Actor[] Positions)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, SexLabInterface.CreatureKeyOf(Positions), -1, -1, SexLabInterface.CountGender(Positions, 2))
EndFunction

sslBaseAnimation[] Function GetByCreatureActorsTags(int ActorCount, Actor[] Positions, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagsSuppressed, RequireAll, SexLabInterface.CreatureKeyOf(Positions), -1, -1, SexLabInterface.CountGender(Positions, 2))
EndFunction

sslBaseAnimation[] Function GetByRaceGenders(int ActorCount, Race RaceRef, int MaleCreatures = 0, int FemaleCreatures = 0, bool ForceUse = false)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, SexLabInterface.RaceKey(RaceRef), -1, -1, MaleCreatures + FemaleCreatures)
EndFunction

sslBaseAnimation[] Function GetByRaceGendersTags(int ActorCount, Race RaceRef, int MaleCreatures = 0, int FemaleCreatures = 0, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagsSuppressed, RequireAll, SexLabInterface.RaceKey(RaceRef), -1, -1, MaleCreatures + FemaleCreatures)
EndFunction

sslBaseAnimation[] Function FilterCreatureGenders(sslBaseAnimation[] Anims, int MaleCreatures = 0, int FemaleCreatures = 0)
	Return Anims
EndFunction

bool Function RaceHasAnimation(Race RaceRef, int ActorCount = -1, int Gender = -1)
	Return SexLabInterface.SceneCount(ActorCount, "", "", True, SexLabInterface.RaceKey(RaceRef), -1) > 0
EndFunction

bool Function RaceKeyHasAnimation(string RaceKey, int ActorCount = -1, int Gender = -1)
	Return SexLabInterface.SceneCount(ActorCount, "", "", True, RaceKey, -1) > 0
EndFunction

bool Function HasCreature(Actor ActorRef)
	Return ActorRef && SexLabInterface.RaceKey(ActorRef.GetLeveledActorBase().GetRace()) != ""
EndFunction

bool Function HasRace(Race RaceRef)
	Return SexLabInterface.RaceKey(RaceRef) != ""
EndFunction

bool Function AllowedCreature(Race RaceRef)
	Return SexLabInterface.RaceKey(RaceRef) != ""
EndFunction

bool Function AllowedCreatureCombination(Race RaceRef1, Race RaceRef2)
	String a = SexLabInterface.RaceKey(RaceRef1)
	Return a != "" && a == SexLabInterface.RaceKey(RaceRef2)
EndFunction

bool Function AllowedRaceKeyCombination(string[] Keys1, string[] Keys2)
	Int i = 0
	While Keys1 && i < Keys1.Length
		If Keys2 && SexLabInterface.StringIndex(Keys2, Keys1[i]) >= 0
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

bool Function HasAnimation(Race RaceRef, int Gender = -1)
	Return SexLabInterface.SceneCount(-1, "", "", True, SexLabInterface.RaceKey(RaceRef), -1) > 0
EndFunction

Function Setup()
EndFunction

Function RegisterSlots()
EndFunction

Function RegisterRaces()
EndFunction

Race Function GetRaceByEditorID(String asEditorID) Global
	Return SexLabInterface.RaceByEditorID(asEditorID)
EndFunction

String[] Function GetByRaceKeyTagsImpl(int aiActorCount, String asRaceKey, String[] asTags)
	Return SexLabInterface.SceneIds(aiActorCount, SexLabInterface.JoinStrings(asTags), "", True, asRaceKey, -1, -1, -1, 32)
EndFunction

String[] Function GetByCreatureActorsTagsImpl(int aiActorCount, Actor[] akCreatures, String[] asTags)
	Return SexLabInterface.SceneIds(aiActorCount, SexLabInterface.JoinStrings(asTags), "", True, SexLabInterface.CreatureKeyOf(akCreatures), -1, -1, -1, 32)
EndFunction

String[] Function GetByRaceGendersTagsImpl(int aiActorCount, String asRaceKey, int aiMaleCrt, int aiFemaleCrt, String[] asTags)
	Return SexLabInterface.SceneIds(aiActorCount, SexLabInterface.JoinStrings(asTags), "", True, asRaceKey, -1, -1, aiMaleCrt + aiFemaleCrt, 32)
EndFunction

int Function GetCrtSpecifier()
	Return 1
EndFunction

