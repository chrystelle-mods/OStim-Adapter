Scriptname sslActorAlias extends ReferenceAlias

Actor Property ActorRef Hidden
	Actor Function Get()
		Return GetActorReference()
	EndFunction
EndProperty

bool Property ForceOpenMouth auto hidden

bool Property OpenMouth Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property IsSilent Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property UseStrapon Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

int Property Schlong Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

bool Property MalePosition Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property DoRagdoll Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property DoUndress Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property DoRedress Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property DoPathToCenter
	bool Function Get()
		Return False
	EndFunction
EndProperty

int Property kPrepareActor = 0 autoreadonly hidden

int Property kSyncActor = 1 autoreadonly hidden

int Property kResetActor = 2 autoreadonly hidden

int Property kRefreshActor = 3 autoreadonly hidden

int Property kStartup = 4 autoreadonly hidden

int Property PATHING_DISABLE = -1 AutoReadOnly

int Property PATHING_ENABLE = 0 AutoReadOnly

int Property PATHING_FORCE = 1 AutoReadOnly

String Property STATE_IDLE = "Empty" AutoReadOnly

String Property STATE_SETUP = "Ready" AutoReadOnly

String Property STATE_PAUSED = "Paused" AutoReadOnly

String Property STATE_PLAYING = "Animating" AutoReadOnly

String Property TRACK_ADDED = "Added" AutoReadOnly

String Property TRACK_START = "Start" AutoReadOnly

String Property TRACK_ORGASM = "Orgasm" AutoReadOnly

String Property TRACK_END = "End" AutoReadOnly

int Property LIVESTATUS_ALIVE = 0 AutoReadOnly

int Property LIVESTATUS_DEAD = 1 AutoReadOnly

int Property LIVESTATUS_UNCONSCIOUS = 2 AutoReadOnly

float Property UPDATE_INTERVAL = 0.250 AutoReadOnly Hidden

int Property Position Hidden
	int Function Get()
		Return SexLabInterface.ThreadActors(SexLabInterface.ThreadIdOf(GetOwningQuest())).Find(GetActorReference())
	EndFunction
EndProperty

bool Function SetActor(Actor ProspectRef)
	If !ProspectRef
		Return False
	EndIf
	ForceRefTo(ProspectRef)
	Return True
EndFunction

Function ClearAlias()
	Clear()
	Initialize()
EndFunction

Function LoadShares()
EndFunction

Function SendAnimation()
EndFunction

Function GetPositionInfo()
EndFunction

Function SyncAll(bool Force = false)
EndFunction

Function StopAnimating(bool Quick = false, string ResetAnim = "IdleForceDefaultState")
EndFunction

Function SendDefaultAnimEvent(bool Exit = False)
EndFunction

Function AttachMarker()
EndFunction

Function LockActor()
EndFunction

Function UnlockActor()
EndFunction

Function RestoreActorDefaults()
EndFunction

Function RefreshActor()
EndFunction

int Function GetGender()
	Return SexLabInterface.Gender(GetActorReference())
EndFunction

Function SetVictim(bool Victimize)
	(GetOwningQuest() as sslThreadModel).SetVictim(GetActorReference(), Victimize)
EndFunction

bool Function IsVictim()
	Return GetActorReference() && SexLabInterface.ThreadVictim(SexLabInterface.ThreadIdOf(GetOwningQuest())) == GetActorReference()
EndFunction

string Function GetActorKey()
	Actor who = GetActorReference()
	If !who
		Return ""
	EndIf
	Return "FU" + who.GetFormID()
EndFunction

Function SetAdjustKey(string KeyVar)
EndFunction

Function AdjustEnjoyment(int AdjustBy)
	(GetOwningQuest() as sslThreadModel).AdjustEnjoyment(GetActorReference(), AdjustBy)
EndFunction

int Function GetEnjoyment()
	Return OActor.GetExcitement(GetActorReference()) as Int
EndFunction

int Function GetPain()
	Return 0
EndFunction

int Function CalcReaction()
	Actor who = GetActorReference()
	If !who
		Return 0
	EndIf
	Return OActor.GetExcitement(who) as Int
EndFunction

Function ApplyCum()
	sslThreadModel thread = (GetOwningQuest() as sslThreadModel)
	Actor who = GetActorReference()
	If who && thread
		SexLabUtil.GetAPI().ActorLib.AddCum(who, thread.HasTag("Vaginal"), thread.HasTag("Oral"), thread.HasTag("Anal"))
	EndIf
EndFunction

Function DisableOrgasm(bool bNoOrgasm)
	(GetOwningQuest() as sslThreadModel).DisableOrgasm(GetActorReference(), bNoOrgasm)
EndFunction

bool Function IsOrgasmAllowed()
	Return (GetOwningQuest() as sslThreadModel).IsOrgasmAllowed(GetActorReference())
EndFunction

bool Function NeedsOrgasm()
	Return (GetOwningQuest() as sslThreadModel).NeedsOrgasm(GetActorReference())
EndFunction

Function SetVoice(sslBaseVoice ToVoice = none, bool ForceSilence = false)
	FUVoice = ToVoice
	FUSilent = ForceSilence
	Actor who = GetActorReference()
	If who && ForceSilence
		OActor.Mute(who)
	EndIf
EndFunction

sslBaseVoice Function GetVoice()
	Return FUVoice
EndFunction

Function SetExpression(sslBaseExpression ToExpression)
	FUExpression = ToExpression
EndFunction

sslBaseExpression Function GetExpression()
	Return FUExpression
EndFunction

Function SetStartAnimationEvent(string EventName, float PlayTime)
EndFunction

Function SetEndAnimationEvent(string EventName)
EndFunction

bool Function IsUsingStrapon()
	Return (GetOwningQuest() as sslThreadModel).IsUsingStrapon(GetActorReference())
EndFunction

Function ResolveStrapon(bool force = false)
EndFunction

Function EquipStrapon()
	(GetOwningQuest() as sslThreadModel).EquipStrapon(GetActorReference())
EndFunction

Function UnequipStrapon()
	(GetOwningQuest() as sslThreadModel).UnequipStrapon(GetActorReference())
EndFunction

Function SetStrapon(Form ToStrapon)
	(GetOwningQuest() as sslThreadModel).SetStrapon(GetActorReference(), ToStrapon)
EndFunction

Form Function GetStrapon()
	Return (GetOwningQuest() as sslThreadModel).GetStrapon(GetActorReference())
EndFunction

bool Function PregnancyRisk()
	Return (GetOwningQuest() as sslThreadModel).PregnancyRisk(GetActorReference(), False, False)
EndFunction

Function OverrideStrip(bool[] SetStrip)
	(GetOwningQuest() as sslThreadModel).SetStrip(GetActorReference(), SetStrip)
EndFunction

bool Function ContinueStrip(Form ItemRef, bool DoStrip = true)
	Return SexLabUtil.GetAPI().ActorLib.ContinueStrip(ItemRef, DoStrip)
EndFunction

Function Strip()
	SexLabUtil.GetAPI().ActorLib.StripActor(GetActorReference())
EndFunction

Function UnStrip()
	Actor who = GetActorReference()
	If who
		OActor.Redress(who)
	EndIf
EndFunction

Function ForcePathToCenter(bool forced)
EndFunction

Function DisablePathToCenter(bool disabling)
EndFunction

Function RefreshExpression()
EndFunction

Function TrackedEvent(string EventName)
	SexLabInterface.SendTrackedEvent(GetActorReference(), EventName, SexLabInterface.ThreadIdOf(GetOwningQuest()))
EndFunction

Function ClearEffects()
EndFunction

Function RegisterEvents()
EndFunction

Function ClearEvents()
EndFunction

Function Initialize()
	FUVoice = None
	FUExpression = None
	FUSilent = False
EndFunction

Function Setup()
EndFunction

Function Log(string msg, string src = "")
	Debug.Trace("[SexLab] Alias " + GetID() + " " + src + ": " + msg)
EndFunction

Function PlayLouder(Sound SFX, ObjectReference FromRef, float Volume)
EndFunction

Function PrepareActor()
EndFunction

Function PathToCenter()
EndFunction

Function StartAnimating()
EndFunction

Function SyncActor()
EndFunction

Function SyncThread()
EndFunction

Function SyncLocation(bool Force = false)
EndFunction

Function RefreshLoc()
EndFunction

Function Snap()
EndFunction

Function OrgasmEffect()
EndFunction

Function DoOrgasm(bool Forced = false)
	Actor who = GetActorReference()
	If who
		OActor.Climax(who, Forced)
	EndIf
EndFunction

Function OffsetCoords(float[] Output, float[] CenterCoords, float[] OffsetBy) Global
EndFunction

bool Function IsInPosition(Actor CheckActor, ObjectReference CheckMarker, float maxdistance = 30.0) Global
	Return CheckActor && CheckMarker && CheckActor.GetDistance(CheckMarker) <= maxdistance
EndFunction

int Function CalcEnjoyment(float[] XP, float[] SkillsAmounts, bool IsLeadin, bool IsFemaleActor, float Timer, int OnStage, int MaxStage) Global
	Return 0
EndFunction

int Function IntIfElse(bool check, int isTrue, int isFalse)
	If check
		Return isTrue
	EndIf
	Return isFalse
EndFunction

bool Function IsCreature()
	Return SexLabInterface.Gender(GetActorReference()) >= 2
EndFunction

bool Function IsAggressor()
	Int threadId = SexLabInterface.ThreadIdOf(GetOwningQuest())
	Actor who = GetActorReference()
	Return who && SexLabInterface.ThreadIsAggressive(threadId) && SexLabInterface.ThreadVictim(threadId) != who
EndFunction

bool Function IsSilent()
	Return False
EndFunction

string Function GetActorName()
	Actor who = GetActorReference()
	If who
		Return who.GetDisplayName()
	EndIf
	Return ""
EndFunction

Function SLSO_Initialize()
EndFunction

int Function GetFullEnjoyment()
	Return OActor.GetExcitement(GetActorReference()) as Int
EndFunction

float Function GetFullEnjoymentMod()
	Return OActor.GetExcitement(GetActorReference()) / 100.0
EndFunction

int Function CalculateFullEnjoyment()
	Return OActor.GetExcitement(GetActorReference()) as Int
EndFunction

int Function SLSO_GetEnjoyment()
	Return OActor.GetExcitement(GetActorReference()) as Int
EndFunction

Function BonusEnjoyment(actor Ref = none, int fixedvalue = 0)
	Actor who = Ref
	If !who
		who = GetActorReference()
	EndIf
	If who && fixedvalue != 0
		OActor.ModifyExcitement(who, fixedvalue as Float)
	EndIf
EndFunction

Function Orgasm(float experience = 0.0)
	Actor who = GetActorReference()
	If who
		OActor.Climax(who)
	EndIf
EndFunction

Function HoldOut(float experience = 0.0)
EndFunction

int Function GetOrgasmCount()
	Return SexLabInterface.OrgasmCount(SexLabInterface.ThreadIdOf(GetOwningQuest()), GetActorReference())
EndFunction

Function SetOrgasmCount(int SetOrgasms = 0)
	SexLabInterface.SetOrgasmCount(SexLabInterface.ThreadIdOf(GetOwningQuest()), GetActorReference(), SetOrgasms)
EndFunction

int Function SLSO_DoOrgasm_Conditions(bool Forced)
	Return 0
EndFunction

Function SLSO_DoOrgasm_Multiorgasm()
EndFunction

Function SLSO_DoOrgasm_SexLabOrgasmSeparate()
EndFunction

Function SLSO_StartAnimating()
EndFunction

Function SLSO_Animating_Moan()
EndFunction

Function SLSO_DoOrgasm_Moan()
EndFunction

int Function GetSex()
	Return SexLabInterface.ActorSex(GetActorReference())
EndFunction

int Function GetRaceID()
	Return SexlabRegistry.GetRaceID(GetActorReference())
EndFunction

bool Function GetIsDead()
	Actor who = GetActorReference()
	Return who && who.IsDead()
EndFunction

Function SetEnjoyment(int aiSet)
	(GetOwningQuest() as sslThreadModel).SetEnjoyment(GetActorReference(), aiSet)
EndFunction

Function ModEnjoymentMult(float afSet, bool bAdjust)
	Actor who = GetActorReference()
	If !who
		Return
	EndIf
	If bAdjust
		OActor.SetExcitementMultiplier(who, OActor.GetExcitementMultiplier(who) + afSet)
	Else
		OActor.SetExcitementMultiplier(who, afSet)
	EndIf
EndFunction

bool[] Function GetInteractionFlags()
	Return (GetOwningQuest() as sslThreadModel).GetInteractionFlags(GetActorReference())
EndFunction

bool Function ShouldMouthOpen()
	Bool[] flags = SexLabInterface.InterFlags(SexLabInterface.ThreadIdOf(GetOwningQuest()), GetActorReference())
	Return flags[0] || flags[15] || flags[17] || flags[19]
EndFunction

bool Function IsAnalPenetrated()
	Return SexLabInterface.InterHas(SexLabInterface.ThreadIdOf(GetOwningQuest()), GetActorReference(), 26, None)
EndFunction

bool Function IsGenitalInteraction()
	Bool[] flags = SexLabInterface.InterFlags(SexLabInterface.ThreadIdOf(GetOwningQuest()), GetActorReference())
	Return flags[7] || flags[8] || flags[9] || flags[10] || flags[11] || flags[12] || flags[17] || flags[18] || flags[23] || flags[24] || flags[25] || flags[26]
EndFunction

Function SetStripping(int aiSlots, bool abStripWeapons, bool abApplyNow)
	(GetOwningQuest() as sslThreadModel).SetCustomStrip(GetActorReference(), aiSlots, abStripWeapons, abApplyNow)
EndFunction

Function DeleteCustomStripping()
	(GetOwningQuest() as sslThreadModel).ResetCustomStrip(GetActorReference())
EndFunction

Function DisableStripAnimation(bool abDisable)
	(GetOwningQuest() as sslThreadModel).SetIsUndressAnimationAllowed(GetActorReference(), !abDisable)
EndFunction

Function SetAllowRedress(bool abAllowRedress)
	(GetOwningQuest() as sslThreadModel).SetIsRedressAllowed(GetActorReference(), abAllowRedress)
EndFunction

String Function GetActorVoice()
	Return (GetOwningQuest() as sslThreadModel).GetActorVoice(GetActorReference())
EndFunction

Function SetActorVoiceImpl(String asNewVoice)
	(GetOwningQuest() as sslThreadModel).SetActorVoice(GetActorReference(), asNewVoice, FUSilent)
EndFunction

Function SetActorVoice(String asNewVoice, bool abForceSilent)
	(GetOwningQuest() as sslThreadModel).SetActorVoice(GetActorReference(), asNewVoice, abForceSilent)
EndFunction

String Function GetActorExpression()
	Return (GetOwningQuest() as sslThreadModel).GetActorExpression(GetActorReference())
EndFunction

Function SetActorExpressionImpl(String asExpression)
	(GetOwningQuest() as sslThreadModel).SetActorExpression(GetActorReference(), asExpression)
EndFunction

Function SetActorExpression(String asExpression)
	(GetOwningQuest() as sslThreadModel).SetActorExpression(GetActorReference(), asExpression)
EndFunction

Function SetMouthForcedOpen(bool abForceOpen)
EndFunction

Function SetPathing(int aiPathingFlag)
EndFunction

Function NativeActorLockApplied()
EndFunction

Function WaitForPathToCenter(form akPathTo)
EndFunction

bool Function InitiateUndressing()
	Return False
EndFunction

Function ReadyActor(int aiStripData, int aiPositionGenders)
EndFunction

Function RemoveStrapon()
	(GetOwningQuest() as sslThreadModel).UnequipStrapon(GetActorReference())
EndFunction

Function TryLockAndUnpause()
EndFunction

Function TryPauseAndUnlock()
EndFunction

Function SetActorCollisions(bool abEnable)
EndFunction

Form[] Function StripByData(int aiStripData, int[] aiDefaults, int[] aiOverwrites)
	Return None
EndFunction

Function UpdateNext(int aiStripData)
EndFunction

Function ResetPosition(int aiStripData, int aiPositionGenders)
EndFunction

Function RefreshExpressionEx(float afStrength)
EndFunction

Function RefreshLovenseActions()
EndFunction

Function TryRefreshExpression()
EndFunction

Form[] Function StripByDataEx(int aiStripData, int[] aiDefaults, int[] aiOverwrites, Form[] akMergeWith)
	Return None
EndFunction

Function SetStraponAnimationImpl(Form akNewStrapon)
	(GetOwningQuest() as sslThreadModel).SetStrapon(GetActorReference(), akNewStrapon)
EndFunction

Function ResolveStraponImpl()
EndFunction

int[] Function GetStripSettings()
	Return Utility.CreateIntArray(0)
EndFunction

Function Redress()
	Actor who = GetActorReference()
	If who
		OActor.Redress(who)
	EndIf
EndFunction

Function Error(String msg, string src = "")
	Debug.Trace("[SexLab] Alias " + GetID() + " ERROR " + src + ": " + msg)
EndFunction

Function EnjBarsUpdateSlider(float afEnjoyment, string asInteractions)
EndFunction

Function RegisterRaiseEnjAttempt(float afNextTimeCycle)
EndFunction

Function ResetEnjoymentVariables()
EndFunction

Function UpdateBaseEnjoymentCalculations()
EndFunction

Function UpdateEffectiveEnjoymentCalculations()
EndFunction

float Function CalcContextPain()
	Return 0.0
EndFunction

float Function CalcContextEnjFactor(bool SameSexThread, bool WithLover)
	Return 0.0
EndFunction

float Function CalcInteractionPainRaw()
	Return 0.0
EndFunction

float Function CalcPainAdjusted()
	Return 0.0
EndFunction

float Function CalcInteractionEnjoymentInst()
	Return 0.0
EndFunction

float Function CalcEnjoymentAdjusted()
	Return 0.0
EndFunction

float Function CalcEnjoymentAndPainDelta()
	Return 0.0
EndFunction

Function UpdateArousalStat()
EndFunction

float Function EnjFindConSubStatusMult()
	Return 1.0
EndFunction

bool Function WaitForOrgasm()
	Return False
EndFunction

Function BackupExcitementState()
EndFunction

Function RestoreExcitementState()
EndFunction

Function InitRaiseEnjAttempt()
EndFunction

Function OnRaiseEnjAttemptResult(bool abSuccess)
EndFunction

Function DebugBaseCalcVariables()
EndFunction

Function DebugEffectiveCalcVariables()
EndFunction

Function DoStatistics()
EndFunction

Function LogRedundant(String asFunction)
EndFunction

sslBaseVoice FUVoice
sslBaseExpression FUExpression
Bool FUSilent

