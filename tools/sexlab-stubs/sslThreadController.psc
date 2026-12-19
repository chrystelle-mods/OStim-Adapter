Scriptname sslThreadController extends sslThreadModel

int Property kAdvanceAnimation = 0  autoreadonly hidden

int Property kChangeAnimation = 1  autoreadonly hidden

int Property kChangePositions = 2  autoreadonly hidden

int Property kAdjustChange = 3  autoreadonly hidden

int Property kAdjustForward = 4  autoreadonly hidden

int Property kAdjustSideways = 5  autoreadonly hidden

int Property kAdjustUpward = 6  autoreadonly hidden

int Property kRealignActors = 7  autoreadonly hidden

int Property kRestoreOffsets = 8  autoreadonly hidden

int Property kMoveScene = 9  autoreadonly hidden

int Property kRotateScene = 10 autoreadonly hidden

int Property kEndAnimation = 11 autoreadonly hidden

int Property kAdjustSchlong = 12 autoreadonly hidden

int Property kToggleSceneHUD = 0  AutoReadOnly

int Property kFocusSceneHUD = 1  AutoReadOnly

int Property kToggleSceneGraph = 2  AutoReadOnly

int Property kGameRaiseEnj = 5  AutoReadOnly

int Property kGameHoldback = 6  AutoReadOnly

int Property kChangePartner = 9  AutoReadOnly

Message Property RepositionInfoMsg Auto

Function SetAnimation(int aid = -1)
EndFunction

ObjectReference Function GetCenterFX()
	Int ostimId = SexLabInterface.ThreadOStimId(tid)
	If ostimId >= 0 && OThread.GetFurniture(ostimId)
		Return OThread.GetFurniture(ostimId)
	EndIf
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	If actors.Length > 0
		Return actors[0]
	EndIf
	Return None
EndFunction

float Function GetTimer()
	Return Parent.GetTimer()
EndFunction

Function ResolveTimers()
EndFunction

float Function GetAnimationRunTime()
	Return GetTimeTotal()
EndFunction

Function UpdateTimer(float AddSeconds = 0.0)
EndFunction

Function EndLeadIn()
EndFunction

Function EndAnimation(bool Quickly = false)
	Parent.EndAnimation(Quickly)
EndFunction

Function RecordSkills()
EndFunction

Function SetBonuses()
EndFunction

Function EnableHotkeys(bool forced = false)
EndFunction

Function DisableHotkeys()
EndFunction

Function Initialize()
	Parent.Initialize()
EndFunction

int Function GetAdjustPos()
	Return 0
EndFunction

Function PlayStageAnimations()
EndFunction

Function AdvanceStage(bool backwards = false)
	SexLabInterface.AdvanceScene(tid, backwards)
EndFunction

Function ChangeAnimation(bool backwards = false)
	SexLabInterface.AdvanceScene(tid, backwards)
EndFunction

Function ChangePositions(bool backwards = false)
EndFunction

Function AdjustForward(bool backwards = false, bool AdjustStage = false)
EndFunction

Function AdjustSideways(bool backwards = false, bool AdjustStage = false)
EndFunction

Function AdjustUpward(bool backwards = false, bool AdjustStage = false)
EndFunction

Function RotateScene(bool backwards = false)
EndFunction

Function AdjustSchlong(bool backwards = false)
EndFunction

Function AdjustChange(bool backwards = false)
EndFunction

Function RestoreOffsets()
EndFunction

Function MoveScene()
EndFunction

Function RealignActors()
EndFunction

Function MoveActors()
EndFunction

Function GoToStage(int ToStage)
	Parent.GoToStage(ToStage)
EndFunction

Function ResetPositions()
EndFunction

Function TriggerOrgasm()
	Parent.TriggerOrgasm()
EndFunction

Function PlayHotkeyFX(int i, bool backwards)
EndFunction

int Function SLSO_Animating_GoToStage(int ToStage)
	GoToStage(ToStage)
	Return Stage
EndFunction

int Function Get_minimum_aggressor_orgasm_Count()
	Return SexLabInterface.AggressorOrgasms(tid, False)
EndFunction

int Function Get_maximum_aggressor_orgasm_Count()
	Return SexLabInterface.AggressorOrgasms(tid, True)
EndFunction

Function Set_minimum_aggressor_orgasm_Count(int i)
	SexLabInterface.SetAggressorOrgasms(tid, False, i)
EndFunction

Function Set_maximum_aggressor_orgasm_Count(int i)
	SexLabInterface.SetAggressorOrgasms(tid, True, i)
EndFunction

Function InitHotkeys()
EndFunction

Function RegisterHotkeys()
EndFunction

Function UnregisterHotkeys()
EndFunction

Function ToggleVisibilitySceneHUD(int aiForceState = 0)
EndFunction

Function ToggleFocusSceneHUD(int aiForceState = 0)
EndFunction

Function ToggleVisibilitySceneGraph(int aiForceState = 0)
EndFunction

Function PickRandomScene(String asNewScene)
	ResetScene(asNewScene)
EndFunction

Actor Function GetTargetPartner()
	Actor[] actors = SexLabInterface.ThreadActors(tid)
	Actor player = Game.GetPlayer()
	Int i = 0
	While i < actors.Length
		If actors[i] != player
			Return actors[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

Function CycleTargetPartner(bool abBackwards = false)
EndFunction

Function SelectTargetPartner(Actor akSelected)
EndFunction

Function UpdateTargetPartner(int targetIdx, bool abBackwards = false)
EndFunction

Function UpdateAnnotations(string asString)
EndFunction

int Function GetOffsetIdx(String asOffsetType)
	Return 0
EndFunction

Function SetSceneOffset(float afOffsetValue, String asOffsetType, bool abIncrement = false)
EndFunction

Function SetStageOffset(Actor akAffectedActor, float afOffsetValue, String asOffsetType, bool abIncrement = false)
EndFunction

Function RegisterGesture(int aiGesture, String asName)
EndFunction

Function UnregisterGesture(String asName)
EndFunction

Function EnableGesturesVR()
EndFunction

Function DisableGesturesVR()
EndFunction

Function VRHandleGesture(String asEventName, String Foobar, float Presses, Form Sender)
EndFunction

Function CyclePOVModesVR(bool abBackwards = false)
EndFunction

Function AdjustCoordinate(bool abBackwards, bool abStageOnly, float afValue, int aiKeyIdx, int aiOffsetType)
EndFunction

