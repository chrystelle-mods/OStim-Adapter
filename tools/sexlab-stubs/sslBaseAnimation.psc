Scriptname sslBaseAnimation extends sslBaseObject

bool Property GenderedCreatures auto hidden

Sound Property SoundFX Hidden
	Sound Function Get()
		Return None
	EndFunction
	Function Set(Sound aValue)
	EndFunction
EndProperty

string Property RaceType auto hidden

Form[] Property CreatureRaces Hidden
	Form[] Function Get()
		Return None
	EndFunction
EndProperty

bool Property IsSexual Hidden
	bool Function Get()
		Return !HasTag("Foreplay") && !HasTag("LeadIn")
	EndFunction
EndProperty

bool Property IsCreature Hidden
	bool Function Get()
		Return GetRaceTypes().Length > 0
	EndFunction
EndProperty

bool Property IsVaginal Hidden
	bool Function Get()
		Return HasTag("Vaginal")
	EndFunction
EndProperty

bool Property IsAnal Hidden
	bool Function Get()
		Return HasTag("Anal")
	EndFunction
EndProperty

bool Property IsOral Hidden
	bool Function Get()
		Return HasTag("Oral")
	EndFunction
EndProperty

bool Property IsDirty Hidden
	bool Function Get()
		Return HasTag("Dirty")
	EndFunction
EndProperty

bool Property IsLoving Hidden
	bool Function Get()
		Return HasTag("Loving")
	EndFunction
EndProperty

bool Property IsBedOnly Hidden
	bool Function Get()
		Return HasTag("BedOnly")
	EndFunction
EndProperty

int Property StageCount Hidden
	int Function Get()
		Return SexLabInterface.ProxyStageCount(RequestID)
	EndFunction
EndProperty

int Property PositionCount Hidden
	int Function Get()
		Return SexLabInterface.ProxyActorCount(RequestID)
	EndFunction
EndProperty

int[] Property Genders auto hidden

int Property Males Hidden
	int Function Get()
		Return SexLabInterface.CountProxyGender(RequestID, 0)
	EndFunction
EndProperty

int Property Females Hidden
	int Function Get()
		Return SexLabInterface.CountProxyGender(RequestID, 1)
	EndFunction
EndProperty

int Property Creatures Hidden
	int Function Get()
		Return SexLabInterface.ProxyActorCount(RequestID) - SexLabInterface.CountProxyGender(RequestID, 0) - SexLabInterface.CountProxyGender(RequestID, 1)
	EndFunction
EndProperty

int Property MaleCreatures Hidden
	int Function Get()
		Return SexLabInterface.CountProxyGender(RequestID, 2)
	EndFunction
EndProperty

int Property FemaleCreatures Hidden
	int Function Get()
		Return SexLabInterface.CountProxyGender(RequestID, 3)
	EndFunction
EndProperty

int Property kSilent = 0 autoreadonly hidden

int Property kOpenMouth = 1 autoreadonly hidden

int Property kStrapon = 2 autoreadonly hidden

int Property kSchlong = 3 autoreadonly hidden

int Property kCumID = 4 autoreadonly hidden

int Property kCumSrc = 5 autoreadonly hidden

int Property kFlagEnd Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kForward = 0 autoreadonly hidden

int Property kSideways = 1 autoreadonly hidden

int Property kUpward = 2 autoreadonly hidden

int Property kRotate = 3 autoreadonly hidden

int Property kOffsetEnd Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Function DataIndex(int Slots, int Position, int Stage, int Slot = 0)
	Return 0
EndFunction

int Function StageIndex(int Position, int Stage)
	Return 0
EndFunction

int Function AdjIndex(int Stage, int Slot = 0, int Slots = 4)
	Return 0
EndFunction

int Function OffsetIndex(int Stage, int Slot)
	Return 0
EndFunction

int Function FlagIndex(int Stage, int Slot)
	Return 0
EndFunction

string[] Function FetchPosition(int Position)
	Return None
EndFunction

string[] Function FetchStage(int Stage)
	Return None
EndFunction

Function GetAnimEvents(string[] AnimEvents, int Stage)
EndFunction

string Function FetchPositionStage(int Position, int Stage)
	Return ""
EndFunction

Function SetPositionStage(int Position, int Stage, string AnimationEvent)
EndFunction

bool Function HasTimer(int Stage)
	Return False
EndFunction

float Function GetTimer(int Stage)
	Return 0.0
EndFunction

Function SetStageTimer(int Stage, float Timer)
EndFunction

float Function GetTimersRunTime(float[] StageTimers)
	Return 0.0
EndFunction

float Function GetRunTime()
	Return 0.0
EndFunction

float Function GetRunTimeLeadIn()
	Return 0.0
EndFunction

float Function GetRunTimeAggressive()
	Return 0.0
EndFunction

Sound Function GetSoundFX(int Stage)
	Return None
EndFunction

Function SetStageSoundFX(int stage, Sound StageFX)
EndFunction

float[] Function GetPositionOffsets(string AdjustKey, int Position, int Stage)
	Return Utility.CreateFloatArray(4)
EndFunction

float[] Function GetRawOffsets(int Position, int Stage)
	Return Utility.CreateFloatArray(4)
EndFunction

float[] Function _GetStageAdjustments(string Registrar, string AdjustKey, int Stage) Global
	Return None
EndFunction

float[] Function GetPositionAdjustments(string AdjustKey, int Position, int Stage)
	Return None
EndFunction

float[] Function _GetAllAdjustments(string Registrar, string AdjustKey) Global
	Return None
EndFunction

float[] Function GetAllAdjustments(string AdjustKey)
	Return None
EndFunction

bool Function _HasAdjustments(string Registrar, string AdjustKey, int Stage) Global
	Return False
EndFunction

bool Function HasAdjustments(string AdjustKey, int Stage)
	Return False
EndFunction

Function _PositionOffsets(string Registrar, string AdjustKey, string LastKey, int Stage, float[] RawOffsets) Global
EndFunction

float[] Function PositionOffsets(float[] Output, string AdjustKey, int Position, int Stage, int BedTypeID = 0)
	Return Output
EndFunction

float[] Function RawOffsets(float[] Output, int Position, int Stage)
	Return Output
EndFunction

Function SetBedOffsets(float forward, float sideward, float upward, float rotate)
EndFunction

float[] Function GetBedOffsets()
	Return Utility.CreateFloatArray(4)
EndFunction

Function _SetAdjustment(string Registrar, string AdjustKey, int Stage, int Slot, float Adjustment) Global
EndFunction

Function SetAdjustment(string AdjustKey, int Position, int Stage, int Slot, float Adjustment)
EndFunction

float Function _GetAdjustment(string Registrar, string AdjustKey, int Stage, int nth) Global
	Return 0.0
EndFunction

float Function GetAdjustment(string AdjustKey, int Position, int Stage, int Slot)
	Return 0.0
EndFunction

float Function _UpdateAdjustment(string Registrar, string AdjustKey, int Stage, int nth, float by) Global
	Return 0.0
EndFunction

Function UpdateAdjustment(string AdjustKey, int Position, int Stage, int Slot, float AdjustBy)
EndFunction

Function UpdateAdjustmentAll(string AdjustKey, int Position, int Slot, float AdjustBy)
EndFunction

Function AdjustForward(string AdjustKey, int Position, int Stage, float AdjustBy, bool AdjustStage = false)
EndFunction

Function AdjustSideways(string AdjustKey, int Position, int Stage, float AdjustBy, bool AdjustStage = false)
EndFunction

Function AdjustUpward(string AdjustKey, int Position, int Stage, float AdjustBy, bool AdjustStage = false)
EndFunction

Function AdjustSchlong(string AdjustKey, int Position, int Stage, int AdjustBy)
EndFunction

Function _ClearAdjustments(string Registrar, string AdjustKey) Global
EndFunction

Function RestoreOffsets(string AdjustKey)
EndFunction

bool Function _CopyAdjustments(string Registrar, string AdjustKey, float[] Array) Global
	Return False
EndFunction

Function CopyAdjustmentsFrom(string AdjustKey, string CopyKey, int Position)
EndFunction

string Function GetLastKey(int Position)
	Return ""
EndFunction

string Function InitAdjustments(string AdjustKey, int Position)
	Return ""
EndFunction

float[] Function GetEmptyAdjustments(int Position)
	Return Utility.CreateFloatArray(4)
EndFunction

string[] Function _GetAdjustKeys(string Registrar) Global
	Return None
EndFunction

string[] Function GetAdjustKeys()
	Return None
EndFunction

int[] Function GetPositionFlags(string AdjustKey, int Position, int Stage)
	Return Utility.CreateIntArray(6)
EndFunction

int[] Function PositionFlags(int[] Output, string AdjustKey, int Position, int Stage)
	Return Output
EndFunction

bool Function IsSilent(int Position, int Stage)
	Return False
EndFunction

bool Function UseOpenMouth(int Position, int Stage)
	Return False
EndFunction

bool Function UseStrapon(int Position, int Stage)
	Return False
EndFunction

int Function _GetSchlong(string Registrar, string AdjustKey, string LastKey, int Stage) Global
	Return 0
EndFunction

int Function GetSchlong(string AdjustKey, int Position, int Stage)
	Return 0
EndFunction

int Function GetCumID(int Position, int Stage = 1)
	Return SexLabInterface.ProxyCum(RequestID, Position)
EndFunction

int Function GetCumSource(int Position, int Stage = 1)
	Return -1
EndFunction

bool Function IsCumSource(int SourcePosition, int TargetPosition, int Stage = 1)
	Return False
EndFunction

Function SetStageCumID(int Position, int Stage, int CumID, int CumSource = -1)
EndFunction

int Function GetCum(int Position)
	Return SexLabInterface.ProxyCum(RequestID, Position)
EndFunction

int Function ActorCount()
	Return SexLabInterface.ProxyActorCount(RequestID)
EndFunction

int Function StageCount()
	Return SexLabInterface.ProxyStageCount(RequestID)
EndFunction

int Function GetGender(int Position)
	Return SexLabInterface.ProxyGender(RequestID, Position)
EndFunction

bool Function MalePosition(int Position)
	Return SexLabInterface.ProxyGender(RequestID, Position) == 0
EndFunction

bool Function FemalePosition(int Position)
	Return SexLabInterface.ProxyGender(RequestID, Position) == 1
EndFunction

bool Function CreaturePosition(int Position)
	Return SexLabInterface.ProxyGender(RequestID, Position) >= 2
EndFunction

bool Function MatchGender(int Gender, int Position)
	Int g = SexLabInterface.ProxyGender(RequestID, Position)
	Return g == Gender || g < 0
EndFunction

int Function FemaleCount()
	Return SexLabInterface.CountProxyGender(RequestID, 1)
EndFunction

int Function MaleCount()
	Return SexLabInterface.CountProxyGender(RequestID, 0)
EndFunction

bool Function IsSexual()
	Return !HasTag("Foreplay") && !HasTag("LeadIn")
EndFunction

Function SetContent(int contentType)
EndFunction

bool Function HasActorRace(Actor ActorRef)
	Return ActorRef && HasRace(ActorRef.GetLeveledActorBase().GetRace())
EndFunction

bool Function HasRace(Race RaceRef)
	String wanted = SexLabInterface.RaceKey(RaceRef)
	Int i = 0
	While i < ActorCount()
		String found = SexLabInterface.ProxyRaceKey(RequestID, i)
		If (wanted == "" && found == "") || (wanted != "" && found == wanted)
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

Function AddRace(Race RaceRef)
EndFunction

bool Function HasRaceID(string RaceID)
	Return HasRace(SexLabInterface.RaceByEditorID(RaceID))
EndFunction

bool Function HasValidRaceKey(string[] RaceKeys)
	Return CountValidRaceKey(RaceKeys) > 0
EndFunction

int Function CountValidRaceKey(string[] RaceKeys)
	Int count = 0
	Int i = 0
	While RaceKeys && i < RaceKeys.Length
		If SexLabInterface.StringIndex(GetRaceTypes(), RaceKeys[i]) >= 0
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

bool Function IsPositionRace(int Position, string RaceKey)
	Return SexLabInterface.ProxyRaceKey(RequestID, Position) == RaceKey
EndFunction

bool Function HasPostionRace(int Position, string[] RaceKeys)
	Return RaceKeys && SexLabInterface.StringIndex(RaceKeys, SexLabInterface.ProxyRaceKey(RequestID, Position)) >= 0
EndFunction

string[] Function GetRaceTypes()
	String[] out = Utility.CreateStringArray(0)
	Int i = 0
	While i < ActorCount()
		String found = SexLabInterface.ProxyRaceKey(RequestID, i)
		If found != "" && SexLabInterface.StringIndex(out, found) < 0
			out = sslUtility.PushString(found, out)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

Function AddRaceID(string RaceID)
EndFunction

Function SetRaceKey(string RaceKey)
EndFunction

Function SetPositionRaceKey(int Position, string RaceKey)
EndFunction

Function SetRaceIDs(string[] RaceList)
EndFunction

string[] Function GetRaceIDs()
	String[] keys = GetRaceTypes()
	String[] out = Utility.CreateStringArray(0)
	Int k = 0
	While k < keys.Length
		Race[] races = SexLabInterface.RacesForKey(keys[k])
		Int i = 0
		While i < races.Length
			out = sslUtility.PushString(SexLabInterface.RaceEditorID(races[i]), out)
			i += 1
		EndWhile
		k += 1
	EndWhile
	Return out
EndFunction

int Function AddPosition(int Gender = 0, int AddCum = -1)
	Return SexLabInterface.ProxyActorCount(RequestID)
EndFunction

int Function AddCreaturePosition(string RaceKey, int Gender = 2, int AddCum = -1)
	Return SexLabInterface.ProxyActorCount(RequestID)
EndFunction

Function AddPositionStage(int Position, string AnimationEvent, float forward = 0.0, float side = 0.0, float up = 0.0, float rotate = 0.0, bool silent = false, bool openmouth = false, bool strapon = true, int sos = 0)
EndFunction

Function Save(int id = -1)
EndFunction

bool Function IsInterspecies()
	Bool human = False
	Bool creature = False
	Int i = 0
	While i < ActorCount()
		If SexLabInterface.ProxyRaceKey(RequestID, i) == ""
			human = True
		Else
			creature = True
		EndIf
		i += 1
	EndWhile
	Return human && creature
EndFunction

float Function CalcCenterAdjuster(int Stage)
	Return 0.0
EndFunction

string Function GenderTag(int count, string gender)
	String out = ""
	Int i = 0
	While i < count
		out += gender
		i += 1
	EndWhile
	Return out
EndFunction

string Function GetGenderString(int Gender)
	If Gender == 1
		Return "F"
	ElseIf Gender >= 2
		Return "C"
	EndIf
	Return "M"
EndFunction

string Function GetGenderTag(bool Reverse = false)
	Int f = SexLabInterface.CountProxyGender(RequestID, 1)
	Int m = SexLabInterface.CountProxyGender(RequestID, 0)
	Int c = ActorCount() - f - m
	If Reverse
		Return SexLabUtil.GetReverseGenderTag(f, m, c)
	EndIf
	Return SexLabUtil.GetGenderTag(f, m, c)
EndFunction

Function Initialize()
EndFunction

bool Function CheckByTags(int ActorCount, string[] Search, string[] Suppress, bool RequireAll)
	Return (ActorCount <= 0 || Self.ActorCount() == ActorCount) && TagSearch(Search, Suppress, RequireAll)
EndFunction

int[] Function FlagsArray(int Position)
	Return Utility.CreateIntArray(6)
EndFunction

Function FlagsSave(int Position, int[] Flags)
EndFunction

float[] Function OffsetsArray(int Position)
	Return Utility.CreateFloatArray(4)
EndFunction

Function OffsetsSave(int Position, float[] Offsets)
EndFunction

Function InitArrays(int Position)
EndFunction

Function ExportOffsets(string Type = "BedOffset")
EndFunction

Function ImportOffsets(string Type = "BedOffset")
EndFunction

Function ImportOffsetsDefault(string Type = "BedOffset")
EndFunction

Function ExportJSON()
EndFunction

String[] Function AsSceneIDs(sslBaseAnimation[] akAnimations) Global
	Int n = 0
	If akAnimations
		n = akAnimations.Length
	EndIf
	String[] out = Utility.CreateStringArray(n)
	Int i = 0
	While i < n
		If akAnimations[i]
			out[i] = SexLabInterface.ProxyScene(akAnimations[i].RequestID)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

String Function GetSceneID()
	Return SexLabInterface.ProxyScene(RequestID)
EndFunction

bool Function _GetEnabled()
	Return SexLabInterface.ProxyScene(RequestID) == "" || SexLabInterface.SceneEnabled(SexLabInterface.ProxyScene(RequestID))
EndFunction

Function _SetEnabled(bool aSet)
	SexLabInterface.SetSceneEnabled(SexLabInterface.ProxyScene(RequestID), aSet)
EndFunction

String Function _GetName()
	Return Name
EndFunction

String[] Function _GetTags()
	Return GetTags()
EndFunction

Function _SetTags(String[] asSet)
	Parent._SetTags(asSet)
EndFunction

bool Function AddTag(string Tag)
	Return Parent.AddTag(Tag)
EndFunction

bool Function RemoveTag(string Tag)
	Return Parent.RemoveTag(Tag)
EndFunction

int Function GetMaxDepth()
	Return SexLabInterface.ProxyStageCount(RequestID)
EndFunction

String Function GetStageBounded(int aiDepth)
	Return ""
EndFunction

Function LogRedundant() Global
EndFunction

int[] Function GetGendersA()
	Int[] out = Utility.CreateIntArray(ActorCount())
	Int i = 0
	While i < out.Length
		out[i] = SexLabInterface.ProxyGender(RequestID, i)
		i += 1
	EndWhile
	Return out
EndFunction

Int Property RequestID Auto Hidden

