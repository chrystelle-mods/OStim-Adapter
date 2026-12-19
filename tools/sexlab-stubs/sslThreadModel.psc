Scriptname sslThreadModel extends SexLabThread hidden

int Property tid Hidden
	int Function Get()
		Return SexLabInterface.ThreadIdOf(Self as Quest)
	EndFunction
EndProperty

bool Property IsLocked Hidden
	bool Function Get()
		Return SexLabInterface.ThreadBusy(tid)
	EndFunction
EndProperty

sslSystemConfig Property Config auto

sslActorLibrary Property ActorLib auto

sslThreadLibrary Property ThreadLib auto

sslAnimationSlots Property AnimSlots auto

sslCreatureAnimationSlots Property CreatureSlots auto

sslActorAlias[] Property ActorAlias auto hidden

Actor[] Property Positions Hidden
	Actor[] Function Get()
		Return SexLabInterface.ThreadActors(tid)
	EndFunction
EndProperty

Actor Property PlayerRef auto hidden

bool Property SortActors auto hidden

bool Property HasPlayer Hidden
	bool Function Get()
		Return SexLabInterface.ThreadHasPlayer(tid)
	EndFunction
EndProperty

bool Property AutoAdvance auto hidden

bool Property LeadIn auto hidden

bool Property FastEnd auto hidden

Race Property CreatureRef auto hidden

int Property Stage Hidden
	int Function Get()
		Return SexLabInterface.ThreadStage(tid)
	EndFunction
EndProperty

int Property ActorCount Hidden
	int Function Get()
		Return SexLabInterface.ThreadActors(tid).Length
	EndFunction
EndProperty

Sound Property SoundFX auto hidden

string Property AdjustKey auto hidden

string[] Property AnimEvents auto hidden

sslBaseAnimation Property Animation Hidden
	sslBaseAnimation Function Get()
		Return SexLabInterface.ThreadAnimation(tid)
	EndFunction
EndProperty

sslBaseAnimation Property StartingAnimation Hidden
	sslBaseAnimation Function Get()
		Return SexLabInterface.ThreadAnimation(tid)
	EndFunction
EndProperty

sslBaseAnimation[] Property Animations Hidden
	sslBaseAnimation[] Function Get()
		Return None
	EndFunction
EndProperty

float[] Property SkillBonus auto hidden

float[] Property SkillXP auto hidden

bool[] Property IsType auto hidden

bool Property IsAggressive Hidden
	bool Function Get()
		Return SexLabInterface.ThreadIsAggressive(tid)
	EndFunction
EndProperty

bool Property IsVaginal Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property IsAnal Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property IsOral Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property IsLoving Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property IsDirty Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

float[] Property Timers Hidden
	float[] Function Get()
		Return None
	EndFunction
	Function Set(float[] aValue)
	EndFunction
EndProperty

float[] Property CenterLocation auto hidden

ObjectReference Property CenterRef auto hidden

ReferenceAlias Property CenterAlias auto hidden

float[] Property RealTime auto hidden

float Property StartedAt auto hidden

float Property TotalTime Hidden
	float Function Get()
		Return 0.0
	EndFunction
EndProperty

Actor[] Property Victims Hidden
	Actor[] Function Get()
		Return SexLabInterface.ThreadVictims(tid)
	EndFunction
EndProperty

Actor Property VictimRef Hidden
	Actor Function Get()
		Return None
	EndFunction
	Function Set(Actor aValue)
	EndFunction
EndProperty

bool Property DisableOrgasms auto hidden

int[] Property BedStatus auto hidden

ObjectReference Property BedRef auto hidden

int Property BedTypeID Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

bool Property UsingBed Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property UsingBedRoll Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property UsingSingleBed Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property UsingDoubleBed Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property UseNPCBed Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

int[] Property Genders auto hidden

int Property Males Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property Females Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property MaleCreatures Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property FemaleCreatures Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property Creatures Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

bool Property HasCreature Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property DebugMode auto hidden

float Property t auto hidden

int Property kPrepareActor = 0 autoreadonly hidden

int Property kSyncActor = 1 autoreadonly hidden

int Property kResetActor = 2 autoreadonly hidden

int Property kRefreshActor = 3 autoreadonly hidden

int Property kStartup = 4 autoreadonly hidden

Message Property InvalidCenterMsg Auto

int Property POSITION_COUNT_MAX = 5 AutoReadOnly

String Property STATE_IDLE = "Unlocked" AutoReadOnly

String Property STATE_SETUP = "Making" AutoReadOnly

String Property STATE_SETUP_M = "Making_M" AutoReadOnly

String Property STATE_PLAYING = "Animating" AutoReadOnly

String Property STATE_END = "Ending" AutoReadOnly

int Property FURNI_DISALLOW = 0 AutoReadOnly

int Property FURNI_ALLOW = 1 AutoReadOnly

int Property FURNI_PREFER = 2 AutoReadOnly

float Property ANIMATING_UPDATE_INTERVAL = 0.5 AutoReadOnly

float Property SCENE_RESET_SETTLE_TIME = 0.5 AutoReadOnly

bool Property ElementUI_GameHUD Auto Hidden

bool Property ElementUI_AnimSpeed Auto Hidden

bool Property ElementUI_EnjBars Auto Hidden

bool Property ElementUI_OffsetAdjust Auto Hidden

bool Property ElementUI_SceneSelect Auto Hidden

bool Property ElementUI_ThreadConfig Auto Hidden

bool Property ElementUI_DebugNodeDraw Auto Hidden

float Property VarUI_MenuScaleMult Auto Hidden

float Property VarUI_TextScaleMult Auto Hidden

bool Property VarUI_SeparateOrgasm Auto Hidden

bool Property VarUI_HasPlayer Auto Hidden

bool Property VarUI_AdjustStage Auto Hidden

bool Property VarUI_EnjInterText Auto Hidden

Int Property CONSENT_CONNONSUB = 0 AutoReadOnly Hidden

Int Property CONSENT_NONCONNONSUB = 1 AutoReadOnly Hidden

Int Property CONSENT_CONSUB = 2 AutoReadOnly Hidden

Int Property CONSENT_NONCONSUB = 3 AutoReadOnly Hidden

bool Property EnjoymentPaused Auto Hidden

AssociationType Property SpouseAssocation Auto

Faction Property PlayerMarriedFaction Auto

Package Property DoNothingPackage Auto

String[] Property Scenes Hidden
	String[] Function Get()
		Return None
	EndFunction
EndProperty

bool Function UseLimitedStrip()
	Return False
EndFunction

Function SetStrip(Actor ActorRef, bool[] StripSlots)
	If !ActorRef || !StripSlots
		Return
	EndIf
	Int mask = 0
	Int bit = 1
	Int i = 0
	While i < StripSlots.Length && i < 31
		If StripSlots[i]
			mask += bit
		EndIf
		bit *= 2
		i += 1
	EndWhile
	SetCustomStrip(ActorRef, mask, StripSlots.Length > 32 && StripSlots[32], SexLabInterface.ThreadRunning(tid))
EndFunction

Function SetNoStripping(Actor ActorRef)
	SetCustomStrip(ActorRef, 0, False, False)
	If ActorRef && SexLabInterface.ThreadRunning(tid)
		OActor.Redress(ActorRef)
	EndIf
EndFunction

Function DisableUndressAnimation(Actor ActorRef = none, bool disabling = true)
	SexLabInterface.ThreadSetVar(tid, "noundressanim", "1")
EndFunction

Function DisableRedress(Actor ActorRef = none, bool disabling = true)
	String value = ""
	If disabling
		value = "1"
	EndIf
	If ActorRef
		SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("noredress", ActorRef), value)
	Else
		SexLabInterface.ThreadSetVar(tid, "noredress", value)
	EndIf
EndFunction

Function DisableRagdollEnd(Actor ActorRef = none, bool disabling = true)
EndFunction

Function DisablePathToCenter(Actor ActorRef = none, bool disabling = true)
EndFunction

Function ForcePathToCenter(Actor ActorRef = none, bool forced = true)
EndFunction

Function SetStartAnimationEvent(Actor ActorRef, string EventName = "IdleForceDefaultState", float PlayTime = 0.1)
EndFunction

Function SetEndAnimationEvent(Actor ActorRef, string EventName = "IdleForceDefaultState")
EndFunction

Function DisableAllOrgasms(bool OrgasmsDisabled = true)
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId < 0
		Return
	EndIf
	If OrgasmsDisabled
		OThread.StallClimax(ostimId)
	Else
		OThread.PermitClimax(ostimId, True)
	EndIf
EndFunction

Function DisableOrgasm(Actor ActorRef, bool OrgasmDisabled = true)
	If !ActorRef
		Return
	EndIf
	If OrgasmDisabled
		OActor.StallClimax(ActorRef)
	Else
		OActor.PermitClimax(ActorRef)
	EndIf
EndFunction

bool Function IsOrgasmAllowed(Actor ActorRef)
	Return ActorRef && !OActor.IsClimaxStalled(ActorRef)
EndFunction

bool Function NeedsOrgasm(Actor ActorRef)
	Return ActorRef && SexLabInterface.OrgasmCount(tid, ActorRef) == 0 && IsOrgasmAllowed(ActorRef)
EndFunction

Function ForceOrgasm(Actor ActorRef)
	If ActorRef
		OActor.Climax(ActorRef, True)
	EndIf
EndFunction

Function SetVoice(Actor ActorRef, sslBaseVoice Voice, bool ForceSilent = false)
	sslActorAlias slot = ActorAlias(ActorRef)
	If slot
		slot.SetVoice(Voice, ForceSilent)
	EndIf
	If ForceSilent && ActorRef
		OActor.Mute(ActorRef)
	EndIf
EndFunction

sslBaseVoice Function GetVoice(Actor ActorRef)
	sslActorAlias slot = ActorAlias(ActorRef)
	If slot
		Return slot.GetVoice()
	EndIf
	Return None
EndFunction

bool Function IsUsingStrapon(Actor ActorRef)
	Form strapon = GetStrapon(ActorRef)
	Return strapon && ActorRef.IsEquipped(strapon)
EndFunction

Function EquipStrapon(Actor ActorRef)
	Form strapon = GetStrapon(ActorRef)
	If strapon
		ActorRef.EquipItem(strapon, False, True)
	EndIf
EndFunction

Function UnequipStrapon(Actor ActorRef)
	Form strapon = GetStrapon(ActorRef)
	If strapon
		ActorRef.UnequipItem(strapon, False, True)
	EndIf
EndFunction

Function SetStrapon(Actor ActorRef, Form ToStrapon)
	If ToStrapon
		SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("strapon", ActorRef), ToStrapon.GetFormID() as String)
	Else
		SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("strapon", ActorRef), "")
	EndIf
EndFunction

Form Function GetStrapon(Actor ActorRef)
	Int id = SexLabInterface.ThreadGetVar(tid, SexLabInterface.ActorKey("strapon", ActorRef)) as Int
	If id == 0
		Return None
	EndIf
	Return Game.GetForm(id)
EndFunction

Function SetExpression(Actor ActorRef, sslBaseExpression Expression)
	sslActorAlias slot = ActorAlias(ActorRef)
	If slot
		slot.SetExpression(Expression)
	EndIf
EndFunction

sslBaseExpression Function GetExpression(Actor ActorRef)
	sslActorAlias slot = ActorAlias(ActorRef)
	If slot
		Return slot.GetExpression()
	EndIf
	Return None
EndFunction

int Function GetEnjoyment(Actor ActorRef)
	Return OActor.GetExcitement(ActorRef) as Int
EndFunction

int Function GetPain(Actor ActorRef)
	Return 0
EndFunction

int Function GetPlayerPosition()
	Return SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(tid), Game.GetPlayer())
EndFunction

int Function GetPosition(Actor ActorRef)
	Return SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(tid), ActorRef)
EndFunction

bool Function IsPlayerActor(Actor ActorRef)
	Return ActorRef && ActorRef == Game.GetPlayer()
EndFunction

bool Function IsPlayerPosition(int Position)
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Return Position >= 0 && Position < actors.Length && actors[Position] == Game.GetPlayer()
EndFunction

bool Function HasActor(Actor ActorRef)
	Return ActorRef && SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(tid), ActorRef) >= 0
EndFunction

bool Function PregnancyRisk(Actor ActorRef, bool AllowFemaleCum = false, bool AllowCreatureCum = false)
	Actor[] partners = SexLabInterface.InterPartners(tid, ActorRef, 24)
	Int i = 0
	While i < partners.Length
		Int g = SexLabInterface.Gender(partners[i])
		If g == 0 || (AllowFemaleCum && g == 1) || (AllowCreatureCum && g >= 2)
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

Function SetVictim(Actor ActorRef, bool Victimize = true)
	If !ActorRef
		Return
	EndIf
	If !SexLabInterface.ThreadRunning(tid)
		If Victimize
			SexLabInterface.BuilderSetVictim(tid, ActorRef)
		ElseIf SexLabInterface.BuilderVictim(tid) == ActorRef
			SexLabInterface.BuilderSetVictim(tid, None)
		EndIf
	EndIf
	If Victimize
		SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("sub", ActorRef), "1")
	Else
		SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("sub", ActorRef), "0")
	EndIf
EndFunction

bool Function IsVictim(Actor ActorRef)
	Return ActorRef && SexLabInterface.ThreadVictim(tid) == ActorRef
EndFunction

bool Function IsAggressor(Actor ActorRef)
	Return ActorRef && SexLabInterface.ThreadIsAggressive(tid) && HasActor(ActorRef) && !GetSubmissive(ActorRef)
EndFunction

int Function GetHighestPresentRelationshipRank(Actor ActorRef)
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Int best = -4
	Int i = 0
	While i < actors.Length
		If actors[i] && actors[i] != ActorRef && ActorRef.GetRelationshipRank(actors[i]) > best
			best = ActorRef.GetRelationshipRank(actors[i])
		EndIf
		i += 1
	EndWhile
	If best == -4
		Return 0
	EndIf
	Return best
EndFunction

int Function GetLowestPresentRelationshipRank(Actor ActorRef)
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Int worst = 4
	Bool found = False
	Int i = 0
	While i < actors.Length
		If actors[i] && actors[i] != ActorRef
			found = True
			If ActorRef.GetRelationshipRank(actors[i]) < worst
				worst = ActorRef.GetRelationshipRank(actors[i])
			EndIf
		EndIf
		i += 1
	EndWhile
	If !found
		Return 0
	EndIf
	Return worst
EndFunction

Function ChangeActors(Actor[] NewPositions)
EndFunction

Function SetForcedAnimations(sslBaseAnimation[] AnimationList)
	SexLabInterface.BuilderSetRequest(tid, SexLabInterface.RequestOf(AnimationList), False)
	SexLabInterface.ThreadSetVar(tid, "scenes", SexLabInterface.ScenesOf(AnimationList))
EndFunction

sslBaseAnimation[] Function GetForcedAnimations()
	Return GetAnimations()
EndFunction

Function ClearForcedAnimations()
	SexLabInterface.BuilderSetRequest(tid, 0, False)
EndFunction

Function SetAnimations(sslBaseAnimation[] AnimationList)
	SexLabInterface.BuilderSetRequest(tid, SexLabInterface.RequestOf(AnimationList), False)
	SexLabInterface.ThreadSetVar(tid, "scenes", SexLabInterface.ScenesOf(AnimationList))
EndFunction

sslBaseAnimation[] Function GetAnimations()
	sslBaseAnimation anim = SexLabInterface.ThreadAnimation(tid)
	If !anim
		Return None
	EndIf
	Return sslUtility.PushAnimation(anim, None)
EndFunction

Function ClearAnimations()
	SexLabInterface.BuilderSetRequest(tid, 0, False)
EndFunction

Function SetLeadAnimations(sslBaseAnimation[] AnimationList)
EndFunction

sslBaseAnimation[] Function GetLeadAnimations()
	Return None
EndFunction

Function ClearLeadAnimations()
EndFunction

Function AddAnimation(sslBaseAnimation AddAnimation, bool ForceTo = false)
	If AddAnimation
		SexLabInterface.BuilderSetRequest(tid, AddAnimation.RequestID, !ForceTo)
		SexLabInterface.ThreadSetVar(tid, "scenes", SexLabInterface.CsvAdd(SexLabInterface.ThreadGetVar(tid, "scenes"), SexLabInterface.ProxyScene(AddAnimation.RequestID)))
	EndIf
EndFunction

Function SetStartingAnimation(sslBaseAnimation FirstAnimation)
	If FirstAnimation
		SexLabInterface.BuilderSetRequest(tid, FirstAnimation.RequestID, False)
	EndIf
EndFunction

int Function FilterAnimations()
	Return 1
EndFunction

Function DisableLeadIn(bool disabling = true)
EndFunction

Function DisableBedUse(bool disabling = true)
	SexLabInterface.BuilderSetAllowBed(tid, !disabling)
EndFunction

Function SetBedFlag(int flag = 0)
	SexLabInterface.BuilderSetAllowBed(tid, flag >= 0)
EndFunction

Function SetFurnitureIgnored(bool disabling = true)
	SexLabInterface.BuilderSetAllowBed(tid, !disabling)
EndFunction

Function SetTimers(float[] SetTimers)
EndFunction

float Function GetStageTimer(int maxstage)
	Return 0.0
EndFunction

int Function AreUsingFurniture(Actor[] ActorList)
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId >= 0 && OThread.GetFurniture(ostimId) && ActorList
		Return ActorList.Length
	EndIf
	Return 0
EndFunction

Function CenterOnObject(ObjectReference CenterOn, bool resync = true)
EndFunction

Function CenterOnCoords(float LocX = 0.0, float LocY = 0.0, float LocZ = 0.0, float RotX = 0.0, float RotY = 0.0, float RotZ = 0.0, bool resync = true)
EndFunction

bool Function CenterOnBed(bool AskPlayer = true, float Radius = 750.0)
	Return False
EndFunction

Function SetHook(string AddHooks)
	SexLabInterface.BuilderAddHooks(tid, AddHooks)
EndFunction

string Function GetHook()
	String[] hooks = SexLabInterface.ThreadHooks(tid)
	If hooks.Length > 0
		Return hooks[0]
	EndIf
	Return ""
EndFunction

string[] Function GetHooks()
	Return SexLabInterface.ThreadHooks(tid)
EndFunction

Function RemoveHook(string DelHooks)
	SexLabInterface.RemoveHooks(tid, DelHooks)
EndFunction

bool Function HasTag(string Tag)
	Return SexLabInterface.ThreadHasTag(tid, Tag) || SexLabInterface.CsvHas(SexLabInterface.ThreadGetVar(tid, "xtags"), Tag)
EndFunction

bool Function AddTag(string Tag)
	If Tag == "" || HasTag(Tag)
		Return False
	EndIf
	SexLabInterface.ThreadSetVar(tid, "xtags", SexLabInterface.CsvAdd(SexLabInterface.ThreadGetVar(tid, "xtags"), Tag))
	Return True
EndFunction

bool Function RemoveTag(string Tag)
	String tags = SexLabInterface.ThreadGetVar(tid, "xtags")
	If !SexLabInterface.CsvHas(tags, Tag)
		Return False
	EndIf
	SexLabInterface.ThreadSetVar(tid, "xtags", SexLabInterface.CsvRemove(tags, Tag))
	Return True
EndFunction

bool Function ToggleTag(string Tag)
	If HasTag(Tag)
		RemoveTag(Tag)
		Return False
	EndIf
	AddTag(Tag)
	Return True
EndFunction

bool Function AddTagConditional(string Tag, bool AddTag)
	If AddTag
		Self.AddTag(Tag)
	Else
		RemoveTag(Tag)
	EndIf
	Return AddTag
EndFunction

string[] Function AddString(string[] ArrayValues, string ToAdd, bool RemoveDupes = true)
	If RemoveDupes && ArrayValues && SexLabInterface.StringIndex(ArrayValues, ToAdd) >= 0
		Return ArrayValues
	EndIf
	Return sslUtility.PushString(ToAdd, ArrayValues)
EndFunction

bool Function CheckTags(string[] CheckTags, bool RequireAll = true, bool Suppress = false)
	Return SexLabInterface.CheckTagList(SexLabInterface.ThreadTags(tid), CheckTags, RequireAll, Suppress)
EndFunction

string[] Function GetTags()
	Return SexLabInterface.ThreadTags(tid)
EndFunction

int Function FindSlot(Actor ActorRef)
	Return SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(tid), ActorRef)
EndFunction

sslActorAlias Function ActorAlias(Actor ActorRef)
	Int index = SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(tid), ActorRef)
	If index < 0 && !SexLabInterface.ThreadRunning(tid)
		index = SexLabInterface.ActorIndex(SexLabInterface.BuilderActors(tid), ActorRef)
	EndIf
	If index < 0 || index > 4
		Return None
	EndIf
	Return (Self as Quest).GetAlias(index + 1) as sslActorAlias
EndFunction

sslActorAlias Function PositionAlias(int Position)
	If Position < 0 || Position > 4 || Position >= SexLabInterface.ThreadActors(tid).Length
		Return None
	EndIf
	Return (Self as Quest).GetAlias(Position + 1) as sslActorAlias
EndFunction

Function Action(string FireState)
EndFunction

Function SendThreadEvent(string HookEvent)
	Int threadId = SexLabInterface.ThreadIdOf(Self as Quest)
	If sslSystemConfig.GetSettingBool("debug")
		Debug.Trace("[OStimAdapter] Thread " + threadId + " sent " + HookEvent + " hooks=" + SexLabInterface.JoinStrings(SexLabInterface.ThreadHooks(threadId)))
	EndIf
	SetupThreadEvent(HookEvent)
	String[] hooks = SexLabInterface.ThreadHooks(threadId)
	Int i = hooks.Length
	While i > 0
		i -= 1
		SetupThreadEvent(HookEvent + "_" + hooks[i])
	EndWhile
	If SexLabInterface.ThreadHasPlayer(threadId)
		SendModEvent("Player" + HookEvent, threadId as String)
	EndIf
EndFunction

Function SetupThreadEvent(string HookEvent)
	Int threadId = SexLabInterface.ThreadIdOf(Self as Quest)
	Int eid = ModEvent.Create("Hook" + HookEvent)
	If eid
		ModEvent.PushInt(eid, threadId)
		ModEvent.PushBool(eid, SexLabInterface.ThreadHasPlayer(threadId))
		ModEvent.Send(eid)
	EndIf
	SendModEvent(HookEvent, threadId as String)
EndFunction

Function HookAnimationStarting()
EndFunction

Function HookAnimationPrepare()
EndFunction

Function HookStageStart()
EndFunction

Function HookStageEnd()
EndFunction

Function HookAnimationEnding()
EndFunction

Function HookAnimationEnd()
EndFunction

string Function Key(string Callback)
	Return "SSL_" + tid + "_" + Callback
EndFunction

Function QuickEvent(string Callback)
	SendModEvent(Key(Callback))
EndFunction

Function SyncEvent(int id, float WaitTime)
EndFunction

Function SyncEventDone(int id)
EndFunction

Function SendTrackedEvent(Actor ActorRef, string Hook = "")
	SexLabInterface.SendTrackedEvent(ActorRef, Hook, tid)
EndFunction

Function SetupActorEvent(Actor ActorRef, string Callback)
	SexLabInterface.MakeTrackingEvent(ActorRef, Callback, tid)
EndFunction

Function Log(string msg, string src = "")
	Debug.Trace("[SexLab] Thread " + tid + " " + src + ": " + msg)
EndFunction

Function Fatal(string msg, string src = "", bool halt = true)
	Debug.Trace("[SexLab] Thread " + tid + " FATAL " + src + ": " + msg)
EndFunction

Function UpdateAdjustKey()
EndFunction

Function RemoveFade()
EndFunction

Function ApplyFade()
EndFunction

sslActorAlias Function PickAlias(Actor ActorRef)
	Return ActorAlias(ActorRef)
EndFunction

Function ResolveTimers()
EndFunction

Function SetTID(int id)
EndFunction

Function InitShares()
EndFunction

Function Initialize()
	SexLabInterface.BuilderReset(tid)
	Int i = 1
	While i <= 5
		sslActorAlias slot = (Self as Quest).GetAlias(i) as sslActorAlias
		If slot
			slot.Initialize()
		EndIf
		i += 1
	EndWhile
EndFunction

sslThreadModel Function Make()
	Return Self
EndFunction

sslThreadController Function StartThread()
	Int threadId = tid
	Int started = SexLabInterface.Start(SexLabInterface.BuilderActors(threadId), SexLabInterface.BuilderRequest(threadId), SexLabInterface.BuilderVictim(threadId), SexLabInterface.BuilderAllowBed(threadId), SexLabInterface.BuilderHooks(threadId), threadId, SexLabInterface.ThreadGetVar(threadId, "scenes"))
	If started < 0
		Return None
	EndIf
	Return (Self as Quest) as sslThreadController
EndFunction

int Function AddActor(Actor ActorRef, bool IsVictim = false, sslBaseVoice Voice = none, bool ForceSilent = false)
	Return SexLabInterface.BuilderAddActor(tid, ActorRef, IsVictim)
EndFunction

bool Function AddActors(Actor[] ActorList, Actor VictimActor = none)
	If !ActorList || ActorList.Length < 1 || SexLabInterface.ActorIndex(ActorList, None) != -1
		Return False
	EndIf
	Int threadId = tid
	Int i = 0
	While i < ActorList.Length
		If SexLabInterface.BuilderAddActor(threadId, ActorList[i], ActorList[i] == VictimActor) < 0
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

Function FireAction()
EndFunction

Function EndAction()
EndFunction

Function SyncDone()
EndFunction

Function RefreshDone()
EndFunction

Function PrepareDone()
EndFunction

Function ResetDone()
EndFunction

Function StripDone()
EndFunction

Function OrgasmDone()
EndFunction

Function StartupDone()
EndFunction

Function SetAnimation(int aid = -1)
EndFunction

Function EnableHotkeys(bool forced = false)
EndFunction

Function RealignActors()
EndFunction

bool Function HasPlayer()
	Return SexLabInterface.ThreadHasPlayer(tid)
EndFunction

Actor Function GetPlayer()
	If SexLabInterface.ThreadHasPlayer(tid)
		Return Game.GetPlayer()
	EndIf
	Return None
EndFunction

Actor Function GetVictim()
	If SexLabInterface.ThreadRunning(tid) || SexLabInterface.ThreadActors(tid).Length > 0
		Return SexLabInterface.ThreadVictim(tid)
	EndIf
	Return SexLabInterface.BuilderVictim(tid)
EndFunction

float Function GetTime()
	Return SexLabInterface.ThreadGetVar(tid, "started") as Float
EndFunction

Function SetBedding(int flag = 0)
	SexLabInterface.BuilderSetAllowBed(tid, flag >= 0)
EndFunction

int Function GetThreadID()
	Return tid
EndFunction

String Function GetActiveScene()
	Return SexLabInterface.ThreadScene(tid)
EndFunction

String Function GetActiveStage()
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId < 0
		Return ""
	EndIf
	Return OThread.GetScene(ostimId)
EndFunction

String[] Function GetPlayingScenes()
	String active = SexLabInterface.ThreadScene(tid)
	If active == ""
		Return Utility.CreateStringArray(0)
	EndIf
	Return Utility.CreateStringArray(1, active)
EndFunction

Function StopAnimation()
	EndAnimation(False)
EndFunction

float Function GetTimeTotal()
	Float started = SexLabInterface.ThreadGetVar(tid, "started") as Float
	If started <= 0.0
		Return 0.0
	EndIf
	Float ended = SexLabInterface.ThreadGetVar(tid, "ended") as Float
	If ended <= 0.0
		ended = Utility.GetCurrentRealTime()
	EndIf
	Return ended - started
EndFunction

String[] Function GetStageHistory()
	Return sslUtility.ClearEmpty(StringUtil.Split(SexLabInterface.ThreadGetVar(tid, "history"), ","))
EndFunction

int Function GetStageHistoryLength()
	Return GetStageHistory().Length
EndFunction

int Function GetLegacyStageNum()
	Return SexLabInterface.ThreadStage(tid)
EndFunction

int Function GetLegacyStagesCount()
	Return SexLabInterface.ThreadStageCount(tid)
EndFunction

Actor[] Function GetPositions()
	Return SexLabInterface.ThreadActors(tid)
EndFunction

int Function GetPositionIdx(Actor akActor)
	Return SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(tid), akActor)
EndFunction

Actor Function GetNthPosition(int n)
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	If n < 0 || n >= actors.Length
		Return None
	EndIf
	Return actors[n]
EndFunction

int Function GetActorSex(Actor akActor)
	Return SexLabUtil.GetSex(akActor)
EndFunction

int Function GetNthPositionSex(int n)
	Return SexLabUtil.GetSex(GetNthPosition(n))
EndFunction

int[] Function GetPositionSexes()
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Int[] out = Utility.CreateIntArray(actors.Length)
	Int i = 0
	While i < actors.Length
		out[i] = SexLabUtil.GetSex(actors[i])
		i += 1
	EndWhile
	Return out
EndFunction

Function SetCustomStrip(Actor akActor, int aiSlots, bool abWeapon, bool abApplyNow)
	If !akActor
		Return
	EndIf
	SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("strip", akActor), aiSlots as String)
	If abApplyNow && SexLabInterface.ThreadRunning(tid)
		If aiSlots != 0
			OActor.UndressPartial(akActor, aiSlots)
		EndIf
		If abWeapon
			OActor.RemoveWeapons(akActor)
		EndIf
	EndIf
EndFunction

Function ResetCustomStrip(Actor akActor)
	SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("strip", akActor), "")
EndFunction

bool Function IsUndressAnimationAllowed(Actor akActor)
	Return SexLabInterface.ThreadGetVar(tid, "noundressanim") == ""
EndFunction

Function SetIsUndressAnimationAllowed(Actor akActor, bool abAllowed)
	If abAllowed
		SexLabInterface.ThreadSetVar(tid, "noundressanim", "")
	Else
		SexLabInterface.ThreadSetVar(tid, "noundressanim", "1")
	EndIf
EndFunction

bool Function IsRedressAllowed(Actor akActor)
	Return SexLabInterface.ThreadGetVar(tid, "noredress") == "" && SexLabInterface.ThreadGetVar(tid, SexLabInterface.ActorKey("noredress", akActor)) == ""
EndFunction

Function SetIsRedressAllowed(Actor akActor, bool abAllowed)
	DisableRedress(akActor, !abAllowed)
EndFunction

Function SetPathingFlag(Actor akActor, int aiPathingFlag)
EndFunction

Function SetActorVoice(Actor akActor, String asVoice, bool abForceSilent)
	SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("voice", akActor), asVoice)
	If abForceSilent && akActor
		OActor.Mute(akActor)
	ElseIf akActor && OActor.IsMuted(akActor)
		OActor.Unmute(akActor)
	EndIf
EndFunction

String Function GetActorVoice(Actor akActor)
	Return SexLabInterface.ThreadGetVar(tid, SexLabInterface.ActorKey("voice", akActor))
EndFunction

String Function GetActorExpression(Actor akActor)
	Return SexLabInterface.ThreadGetVar(tid, SexLabInterface.ActorKey("expression", akActor))
EndFunction

Function SetActorExpression(Actor akActor, String asExpression)
	SexLabInterface.ThreadSetVar(tid, SexLabInterface.ActorKey("expression", akActor), asExpression)
EndFunction

Function SetActorMouthForcedOpen(Actor akActor, bool abForceOpen)
EndFunction

Function SetEnjoyment(Actor ActorRef, int aiSet)
	If ActorRef
		OActor.SetExcitement(ActorRef, aiSet as Float)
	EndIf
EndFunction

Function AdjustEnjoyment(Actor ActorRef, int AdjustBy)
	If ActorRef
		OActor.ModifyExcitement(ActorRef, AdjustBy as Float)
	EndIf
EndFunction

Function ModEnjoymentMult(Actor ActorRef, float afSet, bool bAdjust = False)
EndFunction

int Function GetOrgasmCount(Actor ActorRef)
	Return SexLabInterface.OrgasmCount(tid, ActorRef)
EndFunction

Actor[] Function CanBeImpregnated(Actor akActor,  bool abAllowFutaImpregnation, bool abFutaCanPregnate, bool abCreatureCanPregnate)
	Actor[] partners = SexLabInterface.InterPartners(tid, akActor, 24)
	Actor[] out = SexLabInterface.ActorsOfSize(0)
	Int i = 0
	While i < partners.Length
		Int sex = SexLabUtil.GetSex(partners[i])
		If sex == 0 || (sex == 2 && abFutaCanPregnate) || (sex == 3 && abCreatureCanPregnate)
			out = sslUtility.PushActor(partners[i], out)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

bool Function IsConsent()
	String flag = SexLabInterface.ThreadGetVar(tid, "consent")
	If flag != ""
		Return flag == "1"
	EndIf
	Return !SexLabInterface.ThreadIsAggressive(tid)
EndFunction

Function SetConsent(bool abIsConsent)
	If abIsConsent
		SexLabInterface.ThreadSetVar(tid, "consent", "1")
	Else
		SexLabInterface.ThreadSetVar(tid, "consent", "0")
	EndIf
EndFunction

Actor[] Function GetSubmissives()
	Return SexLabInterface.ThreadVictims(tid)
EndFunction

Function SetIsSubmissive(Actor akActor, bool abIsSubmissive)
	SetVictim(akActor, abIsSubmissive)
EndFunction

bool Function GetSubmissive(Actor akActor)
	String flag = SexLabInterface.ThreadGetVar(tid, SexLabInterface.ActorKey("sub", akActor))
	If flag != ""
		Return flag == "1"
	EndIf
	Return akActor && SexLabInterface.ActorIndex(SexLabInterface.ThreadVictims(tid), akActor) >= 0
EndFunction

bool Function HasSceneTag(String Tag)
	Return HasTag(Tag)
EndFunction

bool Function IsVaginal()
	Return HasTag("Vaginal")
EndFunction

bool Function IsAnal()
	Return HasTag("Anal")
EndFunction

bool Function IsOral()
	Return HasTag("Oral")
EndFunction

bool Function HasStageTag(String Tag)
	Return HasTag(Tag)
EndFunction

bool Function HasContext(String asTag)
	Return SexLabInterface.ThreadHasContext(tid, asTag) || SexLabInterface.CsvHas(SexLabInterface.ThreadGetVar(tid, "ctx"), asTag)
EndFunction

Function AddContext(String asContext)
	SexLabInterface.ThreadSetVar(tid, "ctx", SexLabInterface.CsvAdd(SexLabInterface.ThreadGetVar(tid, "ctx"), asContext))
EndFunction

Function RemoveContext(String asContext)
	SexLabInterface.ThreadSetVar(tid, "ctx", SexLabInterface.CsvRemove(SexLabInterface.ThreadGetVar(tid, "ctx"), asContext))
EndFunction

String[] Function AddContextExImpl(String[] asOldContext, String asContext)
	If asOldContext && SexLabInterface.StringIndex(asOldContext, asContext) >= 0
		Return asOldContext
	EndIf
	Return sslUtility.PushString(asContext, asOldContext)
EndFunction

Function AddContextEx(String asContext)
	AddContext(asContext)
EndFunction

bool Function IsLeadIn()
	Return False
EndFunction

bool Function IsInteractionRegistered()
	Return SexLabInterface.ThreadRunning(tid)
EndFunction

bool[] Function GetInteractionFlags(Actor akPosition)
	Return SexLabInterface.InterFlags(tid, akPosition)
EndFunction

bool Function HasActiveInteraction(Actor akPosition, int aiInterType)
	Return SexLabInterface.InterHas(tid, akPosition, aiInterType, None)
EndFunction

bool Function HasActiveInteractionAll(Actor akPosition, int[] aiInterTypes)
	Int i = 0
	While aiInterTypes && i < aiInterTypes.Length
		If !SexLabInterface.InterHas(tid, akPosition, aiInterTypes[i], None)
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

bool Function HasActiveInteractionAny(Actor akPosition, int[] aiInterTypes)
	Int i = 0
	While aiInterTypes && i < aiInterTypes.Length
		If SexLabInterface.InterHas(tid, akPosition, aiInterTypes[i], None)
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

Actor Function GetPartnerByInteractionType(Actor akPosition, int aiInterType)
	Actor[] partners = SexLabInterface.InterPartners(tid, akPosition, aiInterType)
	If partners.Length > 0
		Return partners[0]
	EndIf
	Return None
EndFunction

Actor[] Function GetPartnersByInteractionType(Actor akPosition, int aiInterType)
	Return SexLabInterface.InterPartners(tid, akPosition, aiInterType)
EndFunction

float Function GetInteractionVelocity(Actor akPosition, Actor akPartner, int aiInterType)
	Return 0.0
EndFunction

Function SetConfigsVRIK(bool abEnabled=true, bool abOverrideConfig=false, int aiPOVMode=-1,  	int abLockHeight=-1, float afHeightAdjSpeed=-1.0, int abTrackHead=-1, int aiTrackHands=-1,  	float afDistHideHead=-1.0, float afDistNearClip=-1.0, int aiLockHmdToBody=-1,  	float afLockHmdDistance=-1.0, float afLockHmdTolerance=-1.0, float afLockHmdSpeed=-1.0)
EndFunction

int Function GetStatus()
	If SexLabInterface.ThreadRunning(tid)
		Return 3
	ElseIf SexLabInterface.ThreadBusy(tid)
		Return 2
	EndIf
	Return 1
EndFunction

bool Function AddActorsA(Actor[] akActors, Actor[] akVictims)
	If !AddActors(akActors)
		Return False
	EndIf
	Int i = 0
	While akVictims && i < akVictims.Length
		SetVictim(akVictims[i], True)
		i += 1
	EndWhile
	Return True
EndFunction

Function SetScenes(String[] asScenes)
	SexLabInterface.ThreadSetVar(tid, "scenes", SexLabInterface.JoinStrings(asScenes))
EndFunction

Function ClearScenes()
	SexLabInterface.ThreadSetVar(tid, "scenes", "")
EndFunction

Function SetForcedScenes(String[] asScenes)
	SexLabInterface.ThreadSetVar(tid, "scenes", SexLabInterface.JoinStrings(asScenes))
EndFunction

Function ClearForcedScenes()
	SexLabInterface.ThreadSetVar(tid, "scenes", "")
EndFunction

Function SetLeadInScenes(String[] asScenes)
EndFunction

Function ClearLeadInScenes()
EndFunction

Function AddScene(String asSceneID)
	SexLabInterface.ThreadSetVar(tid, "scenes", SexLabInterface.CsvAdd(SexLabInterface.ThreadGetVar(tid, "scenes"), asSceneID))
EndFunction

Function SetStartingScene(String asFirstAnimation)
	String rest = SexLabInterface.CsvRemove(SexLabInterface.ThreadGetVar(tid, "scenes"), asFirstAnimation)
	If rest == ""
		SexLabInterface.ThreadSetVar(tid, "scenes", asFirstAnimation)
	Else
		SexLabInterface.ThreadSetVar(tid, "scenes", asFirstAnimation + "," + rest)
	EndIf
EndFunction

Function SetFurnitureStatus(int aiStatus)
	SexLabInterface.BuilderSetAllowBed(tid, aiStatus > 0)
EndFunction

Function ContinueSetup(bool abContinue)
EndFunction

Function UndressAndStripActors()
EndFunction

Function CreateInstance(Actor[] akSubmissives, String[] asPrimaryScenes, String[] asLeadInScenes, String[] asCustomScenes, int aiFurnitureStatus)
EndFunction

bool Function BeginActorRecovery()
	Return False
EndFunction

bool Function BeginPlayerDialogueWait()
	Return False
EndFunction

bool Function BeginPlayerSheatheWait()
	Return False
EndFunction

String[] Function GetLeadInScenes()
	Return Utility.CreateStringArray(0)
EndFunction

String[] Function GetPrimaryScenes()
	Return sslUtility.ClearEmpty(StringUtil.Split(SexLabInterface.ThreadGetVar(tid, "scenes"), ","))
EndFunction

String[] Function GetCustomScenes()
	Return GetPrimaryScenes()
EndFunction

bool Function ResetScene(String asNewScene)
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId < 0 || asNewScene == ""
		Return False
	EndIf
	OThread.WarpTo(ostimId, asNewScene, False)
	Return True
EndFunction

Function ResetStage()
EndFunction

Function StartStage(String[] asHistory, String asNextStageId)
EndFunction

Function EndLeadIn()
EndFunction

Function PlayNext(int aiNextBranch)
	SexLabInterface.AdvanceScene(tid, False)
EndFunction

Function PlayNextImpl(String asNewStage)
	SkipTo(asNewStage)
EndFunction

Function GoToStage(int ToStage)
	Int current = SexLabInterface.ThreadStage(tid)
	If ToStage > SexLabInterface.ThreadStageCount(tid)
		EndAnimation(False)
	ElseIf ToStage != current && ToStage > 0
		SexLabInterface.AdvanceScene(tid, ToStage < current)
	EndIf
EndFunction

Function TriggerOrgasm()
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Int i = 0
	While i < actors.Length
		ForceOrgasm(actors[i])
		i += 1
	EndWhile
EndFunction

Function ReStartTimer()
EndFunction

Function ConfigureStageTimer(bool abRestartFixedTimer)
EndFunction

Function UpdateTimer(float AddSeconds = 0.0)
EndFunction

Function PauseTimer(bool abEnable)
EndFunction

float Function GetTimer()
	Return 0.0
EndFunction

Function BranchTo(int aiNextBranch)
	SexLabInterface.AdvanceScene(tid, False)
EndFunction

Function SkipTo(String asNextStage)
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId >= 0 && asNextStage != ""
		OThread.NavigateTo(ostimId, asNextStage)
	EndIf
EndFunction

Function OnSceneResetBySearch(String asQuerry)
EndFunction

Function PlayStageAnimations()
EndFunction

Function OnAnimationSyncFailed()
EndFunction

Function OnNativeActorsPrepared()
EndFunction

Function OnFixedLengthStageComplete()
EndFunction

Function AdvanceFromTimer()
EndFunction

Function OnAnimationSynchronized()
EndFunction

String[] Function AdvanceScene(String[] asHistory, String asNextStageId)
	Return None
EndFunction

int Function SelectNextStage(String[] asThreadTags)
	Return 0
EndFunction

bool Function SetActiveScene(String asScene)
	Return ResetScene(asScene)
EndFunction

bool Function ReassignCenter(ObjectReference CenterOn)
	Return False
EndFunction

bool Function SetNextPermutation(Actor akActor)
	Return False
EndFunction

Function UpdatePlacement(Actor akActor)
EndFunction

bool Function RestartFixedLengthTimer()
	Return False
EndFunction

bool Function AdjustFixedLengthTimer(float afDelta)
	Return False
EndFunction

Function SetFixedLengthTimerPaused(bool abPaused)
EndFunction

bool Function ConsumeFixedLengthTimerExpiration()
	Return False
EndFunction

bool Function IsCollisionRegistered()
	Return False
EndFunction

Function UnregisterCollision()
EndFunction

bool[] Function GetInteractionFlagsImpl(Actor akPosition, Actor akPartner)
	Return SexLabInterface.InterFlags(tid, akPosition)
EndFunction

int[] Function GetActiveInterTypesImpl(Actor akPosition, Actor akPartner)
	Return SexLabInterface.InterTypes(tid, akPosition, akPartner)
EndFunction

bool Function HasActiveInteractionImpl(Actor akPosition, Actor akPartner, int aiInterType)
	Return SexLabInterface.InterHas(tid, akPosition, aiInterType, akPartner)
EndFunction

bool Function HasActiveInteractionAllImpl(Actor akPosition, int[] aiInterTypes)
	Return False
EndFunction

bool Function HasActiveInteractionAnyImpl(Actor akPosition, int[] aiInterTypes)
	Return False
EndFunction

Actor Function GetPartnerByInteractionTypeImpl(Actor akPosition, int aiInterType)
	Return None
EndFunction

Actor[] Function GetPartnersByInteractionTypeImpl(Actor akPosition, int aiInterType)
	Return None
EndFunction

float Function GetInteractionVelocityImpl(Actor akPosition, Actor akPartner, int aiInterType)
	Return 0.0
EndFunction

string Function GetInteractionStringImpl(Actor akPosition)
	Return SexLabInterface.JoinInts(SexLabInterface.InterTypes(tid, akPosition, None))
EndFunction

string[] Function GetInteractionStringArrayImpl(Actor akPosition)
	Return StringUtil.Split(SexLabInterface.JoinInts(SexLabInterface.InterTypes(tid, akPosition, None)), ",")
EndFunction

int Function IndexTravelComplex(int curIdx, bool abReverse = false, Actor akSkip = None)
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Int n = actors.Length
	If n == 0
		Return 0
	EndIf
	Int i = sslUtility.IndexTravel(curIdx, n, abReverse)
	If akSkip && actors[i] == akSkip && n > 1
		i = sslUtility.IndexTravel(i, n, abReverse)
	EndIf
	Return i
EndFunction

Function EndAnimation(bool Quickly = false)
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId >= 0 && SexLabInterface.ThreadRunning(tid)
		OThread.Stop(ostimId)
	EndIf
EndFunction

bool Function ResetAnimation(Actor[] akNewPositions, Actor[] akSubmissives, ObjectReference akCenter)
	Return SexLabInterface.NavigateByTags(tid, "")
EndFunction

bool Function ResetAnimationQuick(String asTagString = "")
	Return SexLabInterface.NavigateByTags(tid, asTagString)
EndFunction

Function OnNativeActorRecoveryComplete(bool abSucceeded)
EndFunction

Function OnPlayerDialogueComplete()
EndFunction

Function BeginAliasPreparation()
EndFunction

Function OnPlayerSheatheComplete(bool abSucceeded)
EndFunction

Function FinishPreparation()
EndFunction

Function AnimationStart()
EndFunction

Function SortAliasesToPositions()
EndFunction

Sound Function GetAliasSound(sslActorAlias akThis, String asVoice, int aiStrength)
	Return None
EndFunction

Sound Function GetAliasOrgasmSound(sslActorAlias akThis, String asVoice)
	Return None
EndFunction

float Function CalcPathingTargetDistance(int aiRaceID)
	Return 0.0
EndFunction

Function UpdateAnimatingActorMovement(Actor akActor)
EndFunction

Function MoveActorsAwayFromPlayer(bool MovePlayer = false)
EndFunction

Function AddExperience(Actor[] akPositions, String asActiveStage, String[] asStageHistory)
EndFunction

Function UpdateStatistics(Actor akActor, Actor[] akPositions,  String asActiveScene, String[] asPlayedStages, float afTimeInThread)
EndFunction

Function RequestStatisticUpdate(Actor akPosition, float afRegisteredAt)
EndFunction

Function UpdateEncounters(Actor akActor, int i = 0)
EndFunction

Function UpdateAllEncounters()
EndFunction

Function TryInitSceneHUD()
EndFunction

Function TryCloseSceneHUD()
EndFunction

Function RefreshPropertiesSceneHUD(string asMode)
EndFunction

Function InitSceneHUDImpl()
EndFunction

Function DestroySceneHUDImpl()
EndFunction

Function SetFocusSceneHUDImpl(bool abFocused)
EndFunction

Function UpdateMenuTimerDisplay(float afDuration, float afTime)
EndFunction

Function OnStageChangedUpdateHUD()
EndFunction

Function EnjBarsChangeHighlightedPartner(Actor akActor)
EndFunction

bool Function OpenStageSelectMenuImpl()
	Return False
EndFunction

Function SetVisibilitySceneGraphImpl(bool abOpen)
EndFunction

Function InitCumFX(Actor SourceRef)
EndFunction

Function ApplyCumFX(Actor SourceRef, Actor TargetRef)
EndFunction

Function RunHook(int aiHookID)
EndFunction

Function DestroyInstance(bool abPreservePreparedActors = false)
EndFunction

Function CancelPendingAnimations()
EndFunction

float Function CalcInteractionFactor(Actor akPosition, bool[] interActive)
	Return 0.0
EndFunction

float Function CalcInterVelocityFactor(Actor akActor, int interType)
	Return 0.0
EndFunction

int Function IdentifyConsentSubStatus()
	Int status = 0
	If !IsConsent()
		status = 1
	EndIf
	If GetSubmissives().Length > 0
		status += 2
	EndIf
	Return status
EndFunction

bool[] Function CheckActiveHomoTypes()
	Return None
EndFunction

bool Function ThreadWaitsForOrgasm()
	Return False
EndFunction

string[] Function FindSimilarSceneStage()
	Return None
EndFunction

bool[] Function CheckSpecificStageTags(string asScene, string asStage)
	Return None
EndFunction

int Function GetSchlongSizeTierImpl(Actor akActor)
	Return 0
EndFunction

bool Function CheckLoverAssociation(Actor akPosition, Actor TargetRef)
	Return akPosition && TargetRef && akPosition.GetRelationshipRank(TargetRef) >= 4
EndFunction

bool Function ActorIsWithLover(Actor akPosition)
	Return akPosition && GetHighestPresentRelationshipRank(akPosition) >= 4
EndFunction

Function GameRaiseEnjoyment(Actor akTarget)
EndFunction

Function GameHoldback(Actor akTarget)
EndFunction

Function ProcessEnjGameArg(String arg, Actor akPartner, bool abAdjustTarget)
EndFunction

Function OnRaiseEnjAttemptResult(int aiSuccess)
EndFunction

Function EnjBasedSkipToLastStage(bool abSkip)
EndFunction

Function UpdateBaseSpeed(float afBaseSpeed)
EndFunction

float Function CalcInstThreadAnimSpeed()
	Return 0.0
EndFunction

Function UpdateAnimationSpeed()
EndFunction

Function SetAnimationPlaybackSpeed(float afAnimationSpeed)
EndFunction

Actor[] Function GetAllVictims()
	Return SexLabInterface.ThreadVictims(tid)
EndFunction

sslBaseAnimation Function GetSetAnimationLegacyCast(String asScene)
	Return SexLabInterface.ThreadAnimation(tid)
EndFunction

Function LogConsole(String asReport)
	SexLabInterface.PrintConsole(asReport)
EndFunction

Function LogRedundant(String asFunction)
EndFunction

Function SetAnimationImpl(sslBaseAnimation akAnimation)
	If akAnimation
		SexLabInterface.BuilderSetRequest(tid, akAnimation.RequestID, False)
	EndIf
EndFunction

sslBaseAnimation[] Function GetAnimationsLegacyCast(String[] asScenes)
	Return GetAnimations()
EndFunction

Function StopTranslations()
EndFunction

Function StartTranslations()
EndFunction

Function SetBonuses()
EndFunction

Function RecordSkills()
EndFunction

