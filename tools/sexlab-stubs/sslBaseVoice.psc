Scriptname sslBaseVoice extends sslBaseObject

Sound Property Hot auto

Sound Property Mild auto

Sound Property Medium auto

Topic Property LipSync auto hidden

string[] Property RaceKeys auto hidden

int Property Gender auto hidden

bool Property Male Hidden
	bool Function Get()
		Return SexLabInterface.VoiceGender(Name) == 0
	EndFunction
EndProperty

bool Property Female Hidden
	bool Function Get()
		Return SexLabInterface.VoiceGender(Name) == 1
	EndFunction
EndProperty

bool Property Creature Hidden
	bool Function Get()
		Return SexLabInterface.VoiceGender(Name) >= 2
	EndFunction
EndProperty

int Property SOUNDIDX_HOT = 0 AutoReadOnly Hidden

int Property SOUNDIDX_MILD = 1 AutoReadOnly Hidden

int Property SOUNDIDX_MEDIUM = 2 AutoReadOnly Hidden

Function MoveLips(Actor ActorRef, Sound SoundRef = none, float Strength = 1.0) Global
	SexLabInterface.MoveLips(ActorRef, Strength, 0.2)
EndFunction

Function MoveLipsEx(Actor ActorRef, Sound SoundRef = none, float Strength = 1.0, int SoundCut = 0, float MoveTime = 0.2, int Phoneme = 1, int MinValue = 20, int MaxValue = 50, bool IsFixedValue = false, bool UseMFG = false) Global
	SexLabInterface.MoveLips(ActorRef, Strength, MoveTime)
EndFunction

Function PlayMoan(Actor ActorRef, int Strength = 30, bool IsVictim = false, bool UseLipSync = false)
	If UseLipSync
		SexLabInterface.MoveLips(ActorRef, Strength / 100.0, 0.3)
	EndIf
EndFunction

Function PlayMoanEx(Actor ActorRef, int Strength = 30, bool IsVictim = false, bool UseLipSync = false, int SoundCut = 0, float MoveTime = 0.2, int Phoneme = 1, int MinValue = 20, int MaxValue = 50, bool IsFixedValue = false, bool UseMFG = false)
	If UseLipSync
		SexLabInterface.MoveLips(ActorRef, Strength / 100.0, MoveTime)
	EndIf
EndFunction

Function Moan(Actor ActorRef, int Strength = 30, bool IsVictim = false)
	SexLabInterface.MoveLips(ActorRef, Strength / 100.0, 0.3)
EndFunction

Function MoanNoWait(Actor ActorRef, int Strength = 30, bool IsVictim = false, float Volume = 1.0)
	SexLabInterface.MoveLips(ActorRef, Strength / 100.0, 0.3)
EndFunction

Sound Function GetSound(int Strength, bool IsVictim = false)
	Return None
EndFunction

Function LipSync(Actor ActorRef, int Strength, bool ForceUse = false)
	SexLabInterface.MoveLips(ActorRef, Strength / 100.0, 0.3)
EndFunction

Function TransitUp(Actor ActorRef, int from, int to) Global
	SexLabInterface.FaceSetPhoneme(ActorRef, 1, to / 100.0)
EndFunction

Function TransitDown(Actor ActorRef, int from, int to) Global
	SexLabInterface.FaceSetPhoneme(ActorRef, 1, to / 100.0)
EndFunction

bool Function CheckGender(int CheckGender)
	Int g = SexLabInterface.VoiceGender(Name)
	Return g < 0 || g == CheckGender || (CheckGender >= 2 && g >= 2)
EndFunction

Function SetRaceKeys(string RaceList)
	AddTags(sslUtility.ArgString(RaceList))
EndFunction

Function AddRaceKey(string RaceKey)
	AddTag(RaceKey)
EndFunction

bool Function HasRaceKey(string RaceKey)
	Return RaceKey == "" || HasTag(RaceKey)
EndFunction

bool Function HasRaceKeyMatch(string[] RaceList)
	Return !RaceList || RaceList.Length == 0 || HasOneTag(RaceList)
EndFunction

Function Save(int id = -1)
EndFunction

Function Initialize()
EndFunction

bool Function GetEnabled(String asID) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "voiceoff." + asID) == ""
EndFunction

Function SetEnabled(String asID, bool abEnabled) Global
	If abEnabled
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "voiceoff." + asID, "")
	Else
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "voiceoff." + asID, "1")
	EndIf
EndFunction

String[] Function GetVoiceTags(String asID) Global
	Return SexLabInterface.VoiceTagsOf(asID)
EndFunction

int Function GetCompatibleSex(String asID) Global
	Return SexLabInterface.VoiceGender(asID)
EndFunction

String[] Function GetCompatibleRaces(String asID) Global
	Return Utility.CreateStringArray(0)
EndFunction

Sound Function GetSoundObject(String asID, int aiStrength, String asScene, int aiPositionIdx, bool abMuffled) Global
	Return None
EndFunction

Sound Function GetOrgasmSound(String asID, String asScene, int aiPositionIdx, bool abMuffled) Global
	Return None
EndFunction

Function PlaySound(Actor akActor, Sound akSound, float afStrength, bool abSyncLips) Global
	If akSound && akActor
		akSound.Play(akActor)
	EndIf
	If abSyncLips
		SexLabInterface.MoveLips(akActor, afStrength, 0.3)
	EndIf
EndFunction

String Function GetDisplayName(String asID) Global
	Return asID
EndFunction

bool Function InitializeVoiceObject(String asID) Global
	Return False
EndFunction

Function FinalizeVoiceObject(String asID) Global
EndFunction

Sound Function GetSoundObjectLeg(String asID, int aiIdx) Global
	Return None
EndFunction

Function SetSoundObjectLeg(String asID, int aiIdx, Sound aSet) Global
EndFunction

Function SetVoiceTags(String asID, String[] asNewTags) Global
EndFunction

Function SetCompatibleSex(String asID, int aSet) Global
EndFunction

Function SetCompatibleRaces(String asID, String[] aSet) Global
EndFunction

String Function _GetRegistryID()
	Return Name
EndFunction

Function _SetRegistryID(String asSet)
EndFunction

String Function _GetName()
	Return Name
EndFunction

bool Function _GetEnabled()
	Return GetEnabled(Name)
EndFunction

Function _SetEnabled(bool abEnabled)
	SetEnabled(Name, abEnabled)
EndFunction

String[] Function _GetTags()
	Return GetTags()
EndFunction

Function _SetTags(String[] asSet)
	Parent._SetTags(asSet)
EndFunction

