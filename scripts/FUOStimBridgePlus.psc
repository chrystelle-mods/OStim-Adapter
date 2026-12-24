Scriptname FUOStimBridgePlus Hidden
{Everything that uses SexLab P+ script types. Classic SexLab does not have them, so call this only when FUOStimBridge.IsPlus().}

Function Push(SexLabFramework SexLab, Int Tid, String Type) Global
	SexLabThread thread = SexLab.GetThread(Tid)
	If !thread
		Return
	EndIf
	String activeScene = thread.GetActiveScene()
	String stage = thread.GetActiveStage()
	Actor[] positions = thread.GetPositions()
	Int[] masks = Utility.CreateIntArray(positions.Length)
	If thread.IsInteractionRegistered()
		Int i = 0
		While i < positions.Length
			Bool[] flags = thread.GetInteractionFlags(positions[i])
			Int mask = 0
			Int bit = 0
			Int value = 1
			While bit < flags.Length && bit < 31
				If flags[bit]
					mask += value
				EndIf
				value *= 2
				bit += 1
			EndWhile
			masks[i] = mask
			i += 1
		EndWhile
	EndIf
	FUOStimBridge.ThreadEvent(Tid, Type, positions, activeScene, 0, stage, SexlabRegistry.GetStageTags(activeScene, stage), thread.GetSubmissives(), None, masks)
EndFunction

Function StartScene(SexLabFramework SexLab, Int OStimID, Actor[] Actors, Actor Victim, Bool AllowBed, ObjectReference CenterOn, String Registry) Global
	Int furniturePreference = 0
	If AllowBed
		furniturePreference = 1
	EndIf
	SexLabThread thread
	If Registry != "" && SexlabRegistry.SceneExists(Registry)
		String[] scenes = new String[1]
		scenes[0] = Registry
		thread = SexLab.StartSceneEx(Actors, scenes, Victim, "", CenterOn, furniturePreference, "")
	Else
		thread = SexLab.StartScene(Actors, "", Victim, CenterOn, furniturePreference, "")
	EndIf
	If thread
		FUOStimBridge.BindStart(OStimID, thread.GetThreadID())
	Else
		FUOStimBridge.BindStart(OStimID, -1)
	EndIf
EndFunction

Function GoToScene(sslThreadController Controller, String SceneID) Global
	SexLabThread thread = Controller as SexLabThread
	If !thread
		Return
	EndIf
	String target = FUOStimBridge.SceneRegistry(SceneID)
	If target != "" && thread.GetActiveScene() != target
		thread.ResetScene(target)
	EndIf
	String stageID = FUOStimBridge.StageIDOf(SceneID)
	If stageID != ""
		thread.SkipTo(stageID)
	EndIf
EndFunction

SexLabThread Function ThreadOf(Actor ActorRef) Global
	SexLabFramework SexLab = SexLabUtil.GetAPI()
	If !SexLab || !ActorRef
		Return None
	EndIf
	Int tid = SexLab.FindActorController(ActorRef)
	If tid < 0
		Return None
	EndIf
	Return SexLab.GetThread(tid)
EndFunction

Function ForceOrgasm(Actor ActorRef) Global
	SexLabThread thread = ThreadOf(ActorRef)
	If thread
		thread.ForceOrgasm(ActorRef)
	EndIf
EndFunction

Float Function GetEnjoyment(Actor ActorRef) Global
	SexLabThread thread = ThreadOf(ActorRef)
	If thread
		Return thread.GetEnjoyment(ActorRef) as Float
	EndIf
	Return 0.0
EndFunction

Function SetEnjoyment(Actor ActorRef, Int Value) Global
	SexLabThread thread = ThreadOf(ActorRef)
	If thread
		thread.SetEnjoyment(ActorRef, Value)
	EndIf
EndFunction

Function AdjustEnjoyment(Actor ActorRef, Int Value) Global
	SexLabThread thread = ThreadOf(ActorRef)
	If thread
		thread.AdjustEnjoyment(ActorRef, Value)
	EndIf
EndFunction
