Scriptname SexLabThread extends Quest

int Property STATUS_UNDEF = 0 AutoReadOnly

int Property STATUS_IDLE = 1 AutoReadOnly

int Property STATUS_SETUP = 2 AutoReadOnly

int Property STATUS_INSCENE = 3 AutoReadOnly

int Property STATUS_ENDING = 4 AutoReadOnly

int Property PATHING_DISABLE = -1 AutoReadOnly

int Property PATHING_ENABLE = 0 AutoReadOnly

int Property PATHING_FORCE = 1 AutoReadOnly

int Property bKissing = 0  AutoReadOnly Hidden

int Property aAnimObjFace = 1  AutoReadOnly Hidden

int Property pAnimObjFace = 2  AutoReadOnly Hidden

int Property aGrinding = 3  AutoReadOnly Hidden

int Property pGrinding = 4  AutoReadOnly Hidden

int Property aSuckingToes = 5  AutoReadOnly Hidden

int Property pSuckingToes = 6  AutoReadOnly Hidden

int Property aHandJob = 7  AutoReadOnly Hidden

int Property pHandJob = 8  AutoReadOnly Hidden

int Property aFootJob = 9  AutoReadOnly Hidden

int Property pFootJob = 10 AutoReadOnly Hidden

int Property aBoobJob = 11 AutoReadOnly Hidden

int Property pBoobJob = 12 AutoReadOnly Hidden

int Property aFacial = 13 AutoReadOnly Hidden

int Property pFacial = 14 AutoReadOnly Hidden

int Property aLickingShaft = 15 AutoReadOnly Hidden

int Property pLickingShaft = 16 AutoReadOnly Hidden

int Property aOral = 17 AutoReadOnly Hidden

int Property pOral = 18 AutoReadOnly Hidden

int Property aDeepthroat = 19 AutoReadOnly Hidden

int Property pDeepthroat = 20 AutoReadOnly Hidden

int Property aSkullfuck = 21 AutoReadOnly Hidden

int Property pSkullfuck = 22 AutoReadOnly Hidden

int Property aVaginal = 23 AutoReadOnly Hidden

int Property pVaginal = 24 AutoReadOnly Hidden

int Property aAnal = 25 AutoReadOnly Hidden

int Property pAnal = 26 AutoReadOnly Hidden

int Property SUPPORTED_INTER_COUNT Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Function GetThreadID()
	Return (Self as sslThreadModel).GetThreadID()
EndFunction

int Function GetStatus()
	Return (Self as sslThreadModel).GetStatus()
EndFunction

String Function GetActiveScene()
	Return SexLabInterface.ThreadScene(SexLabInterface.ThreadIdOf(Self as Quest))
EndFunction

String Function GetActiveStage()
	Return (Self as sslThreadModel).GetActiveStage()
EndFunction

String[] Function GetPlayingScenes()
	Return (Self as sslThreadModel).GetPlayingScenes()
EndFunction

bool Function ResetScene(String asScene)
	Return (Self as sslThreadModel).ResetScene(asScene)
EndFunction

Function BranchTo(int aiNextBranch)
	(Self as sslThreadModel).BranchTo(aiNextBranch)
EndFunction

Function SkipTo(String asNextStage)
	(Self as sslThreadModel).SkipTo(asNextStage)
EndFunction

String[] Function GetStageHistory()
	Return (Self as sslThreadModel).GetStageHistory()
EndFunction

int Function GetStageHistoryLength()
	Return (Self as sslThreadModel).GetStageHistoryLength()
EndFunction

Function StopAnimation()
	(Self as sslThreadModel).StopAnimation()
EndFunction

bool Function HasTag(String asTag)
	Return (Self as sslThreadModel).HasTag(asTag)
EndFunction

bool Function HasSceneTag(String asTag)
	Return SexLabInterface.ThreadHasTag(SexLabInterface.ThreadIdOf(Self as Quest), asTag)
EndFunction

bool Function HasStageTag(String asTag)
	Return (Self as sslThreadModel).HasStageTag(asTag)
EndFunction

bool Function IsSceneVaginal()
	Return (Self as sslThreadModel).HasTag("Vaginal")
EndFunction

bool Function IsSceneAnal()
	Return (Self as sslThreadModel).HasTag("Anal")
EndFunction

bool Function IsSceneOral()
	Return (Self as sslThreadModel).HasTag("Oral")
EndFunction

bool Function HasContext(String asTag)
	Return SexLabInterface.ThreadHasContext(SexLabInterface.ThreadIdOf(Self as Quest), asTag)
EndFunction

Function AddContext(String asContext)
	(Self as sslThreadModel).AddContext(asContext)
EndFunction

Function RemoveContext(String asContext)
	(Self as sslThreadModel).RemoveContext(asContext)
EndFunction

bool Function IsConsent()
	Return !SexLabInterface.ThreadIsAggressive(SexLabInterface.ThreadIdOf(Self as Quest))
EndFunction

Function SetConsent(bool abIsConsent)
	(Self as sslThreadModel).SetConsent(abIsConsent)
EndFunction

float Function GetTime()
	Return (Self as sslThreadModel).GetTime()
EndFunction

float Function GetTimeTotal()
	Return (Self as sslThreadModel).GetTimeTotal()
EndFunction

bool Function HasActor(Actor akActor)
	Return akActor && SexLabInterface.ActorIndex(SexLabInterface.ThreadActors(SexLabInterface.ThreadIdOf(Self as Quest)), akActor) >= 0
EndFunction

bool Function HasPlayer()
	Return (Self as sslThreadModel).HasPlayer()
EndFunction

Actor[] Function GetPositions()
	Return SexLabInterface.ThreadActors(SexLabInterface.ThreadIdOf(Self as Quest))
EndFunction

int Function GetPositionIdx(Actor akActor)
	Return (Self as sslThreadModel).GetPositionIdx(akActor)
EndFunction

int Function GetActorSex(Actor akActor)
	Return (Self as sslThreadModel).GetActorSex(akActor)
EndFunction

int Function GetNthPositionSex(int n)
	Return (Self as sslThreadModel).GetNthPositionSex(n)
EndFunction

int[] Function GetPositionSexes()
	Return (Self as sslThreadModel).GetPositionSexes()
EndFunction

bool Function GetSubmissive(Actor akActor)
	Return (Self as sslThreadModel).GetSubmissive(akActor)
EndFunction

Function SetIsSubmissive(Actor akActor, bool abIsSubmissive)
	(Self as sslThreadModel).SetIsSubmissive(akActor, abIsSubmissive)
EndFunction

Actor[] Function GetSubmissives()
	Return SexLabInterface.ThreadVictims(SexLabInterface.ThreadIdOf(Self as Quest))
EndFunction

Function SetCustomStrip(Actor akActor, int aiSlots, bool abWeapon, bool abApplyNow)
	(Self as sslThreadModel).SetCustomStrip(akActor, aiSlots, abWeapon, abApplyNow)
EndFunction

Function ResetCustomStrip(Actor akActor)
	(Self as sslThreadModel).ResetCustomStrip(akActor)
EndFunction

bool Function IsUndressAnimationAllowed(Actor akActor)
	Return (Self as sslThreadModel).IsUndressAnimationAllowed(akActor)
EndFunction

Function SetIsUndressAnimationAllowed(Actor akActor, bool abAllowed)
	(Self as sslThreadModel).SetIsUndressAnimationAllowed(akActor, abAllowed)
EndFunction

bool Function IsRedressAllowed(Actor akActor)
	Return (Self as sslThreadModel).IsRedressAllowed(akActor)
EndFunction

Function SetIsRedressAllowed(Actor akActor, bool abAllowed)
	(Self as sslThreadModel).SetIsRedressAllowed(akActor, abAllowed)
EndFunction

Function SetActorVoice(Actor akActor, String asVoice, bool abForceSilent)
	(Self as sslThreadModel).SetActorVoice(akActor, asVoice, abForceSilent)
EndFunction

String Function GetActorVoice(Actor akActor)
	Return (Self as sslThreadModel).GetActorVoice(akActor)
EndFunction

Function SetActorExpression(Actor akActor, String asExpression)
	(Self as sslThreadModel).SetActorExpression(akActor, asExpression)
EndFunction

String Function GetActorExpression(Actor akActor)
	Return (Self as sslThreadModel).GetActorExpression(akActor)
EndFunction

int Function GetEnjoyment(Actor ActorRef)
	Return (Self as sslThreadModel).GetEnjoyment(ActorRef)
EndFunction

Function SetEnjoyment(Actor ActorRef, int aiSet)
	(Self as sslThreadModel).SetEnjoyment(ActorRef, aiSet)
EndFunction

Function AdjustEnjoyment(Actor ActorRef, int AdjustBy)
	(Self as sslThreadModel).AdjustEnjoyment(ActorRef, AdjustBy)
EndFunction

Function ModEnjoymentMult(Actor ActorRef, float afSet, bool bAdjust = False)
EndFunction

Function DisableOrgasm(Actor ActorRef, bool OrgasmDisabled = true)
	(Self as sslThreadModel).DisableOrgasm(ActorRef, OrgasmDisabled)
EndFunction

bool Function IsOrgasmAllowed(Actor ActorRef)
	Return (Self as sslThreadModel).IsOrgasmAllowed(ActorRef)
EndFunction

Function ForceOrgasm(Actor ActorRef)
	(Self as sslThreadModel).ForceOrgasm(ActorRef)
EndFunction

Actor[] Function CanBeImpregnated(Actor akActor, bool abAllowFutaImpregnation, bool abFutaCanPregnate, bool abCreatureCanPregnate)
	Return (Self as sslThreadModel).CanBeImpregnated(akActor, abAllowFutaImpregnation, abFutaCanPregnate, abCreatureCanPregnate)
EndFunction

Function SetStrapon(Actor ActorRef, Form ToStrapon)
	(Self as sslThreadModel).SetStrapon(ActorRef, ToStrapon)
EndFunction

Form Function GetStrapon(Actor ActorRef)
	Return (Self as sslThreadModel).GetStrapon(ActorRef)
EndFunction

bool Function IsUsingStrapon(Actor ActorRef)
	Return (Self as sslThreadModel).IsUsingStrapon(ActorRef)
EndFunction

Function SetPathingFlag(Actor akActor, int aiPathingFlag)
EndFunction

bool Function IsInteractionRegistered()
	Return (Self as sslThreadModel).IsInteractionRegistered()
EndFunction

bool[] Function GetInteractionFlags(Actor akPosition)
	Return (Self as sslThreadModel).GetInteractionFlags(akPosition)
EndFunction

bool Function HasActiveInteraction(Actor akPosition, int InterType)
	Return (Self as sslThreadModel).HasActiveInteraction(akPosition, InterType)
EndFunction

bool Function HasActiveInteractionAll(Actor akPosition, int[] InterTypes)
	Return (Self as sslThreadModel).HasActiveInteractionAll(akPosition, InterTypes)
EndFunction

bool Function HasActiveInteractionAny(Actor akPosition, int[] InterTypes)
	Return (Self as sslThreadModel).HasActiveInteractionAny(akPosition, InterTypes)
EndFunction

Actor Function GetPartnerByInteractionType(Actor akPosition, int InterTypes)
	Return (Self as sslThreadModel).GetPartnerByInteractionType(akPosition, InterTypes)
EndFunction

Actor[] Function GetPartnersByInteractionType(Actor akPosition, int InterTypes)
	Return (Self as sslThreadModel).GetPartnersByInteractionType(akPosition, InterTypes)
EndFunction

float Function GetInteractionVelocity(Actor akPosition, Actor akPartner, int InterTypes)
	Return (Self as sslThreadModel).GetInteractionVelocity(akPosition, akPartner, InterTypes)
EndFunction

Function SetConfigsVRIK(bool abEnabled=true, bool abOverrideConfig=false, int aiPOVMode=-1,  	int abLockHeight=-1, float afHeightAdjSpeed=-1.0, int abTrackHead=-1, int aiTrackHands=-1,  	float afDistHideHead=-1.0, float afDistNearClip=-1.0, int aiLockHmdToBody=-1,  	float afLockHmdDistance=-1.0, float afLockHmdTolerance=-1.0, float afLockHmdSpeed=-1.0)
EndFunction

