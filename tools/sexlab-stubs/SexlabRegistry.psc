Scriptname SexlabRegistry Hidden

int Function GetRaceID(Actor akActor) Global
	Return MapRaceKeyToID(GetRaceKey(akActor))
EndFunction

int Function MapRaceKeyToID(String asRaceKey) Global
	If asRaceKey == "Human" || asRaceKey == ""
		Return 0
	EndIf
	Int i = SexLabInterface.StringIndex(SexLabInterface.AllRaceKeys(), asRaceKey)
	If i < 0
		Return -1
	EndIf
	Return i + 1
EndFunction

int[] Function GetRaceIDA(Actor akActor) Global
	Return Utility.CreateIntArray(1, GetRaceID(akActor))
EndFunction

int[] Function MapRaceKeyToIDA(String asRaceKey) Global
	Return Utility.CreateIntArray(1, MapRaceKeyToID(asRaceKey))
EndFunction

String Function GetRaceKey(Actor akActor) Global
	Return GetRaceKeyByRace(akActor.GetLeveledActorBase().GetRace())
EndFunction

String Function GetRaceKeyByRace(Race akRace) Global
	String found = SexLabInterface.RaceKey(akRace)
	If found == ""
		Return "Human"
	EndIf
	Return found
EndFunction

String Function MapRaceIDToRaceKey(int aiRaceID) Global
	If aiRaceID == 0
		Return "Human"
	EndIf
	String[] keys = SexLabInterface.AllRaceKeys()
	If aiRaceID < 0 || aiRaceID > keys.Length
		Return ""
	EndIf
	Return keys[aiRaceID - 1]
EndFunction

String[] Function GetRaceKeyA(Actor akActor) Global
	Return Utility.CreateStringArray(1, GetRaceKey(akActor))
EndFunction

String[] Function GetRaceKeyByRaceA(Race akRace) Global
	Return Utility.CreateStringArray(1, GetRaceKeyByRace(akRace))
EndFunction

String[] Function MapRaceIDToRaceKeyA(int aiRaceID) Global
	Return Utility.CreateStringArray(1, MapRaceIDToRaceKey(aiRaceID))
EndFunction

String[] Function GetAllRaceKeys(bool abIgnoreAmbiguous) Global
	Return sslUtility.PushString("Human", SexLabInterface.AllRaceKeys())
EndFunction

int Function GetSex(Actor akActor, bool abIgnoreOverwrite) Global
	If abIgnoreOverwrite
		Int forced = SexLabInterface.GetForcedSex(akActor)
		SexLabInterface.SetForcedSex(akActor, -1)
		Int natural = SexLabInterface.ActorSex(akActor)
		SexLabInterface.SetForcedSex(akActor, forced)
		Return natural
	EndIf
	Return SexLabInterface.ActorSex(akActor)
EndFunction

String[] Function LookupScenes(Actor[] akPositions, String asTags, Actor akSubmissive, int aiFurniturePreference, ObjectReference akCenter) Global
	Return LookupScenesA(akPositions, asTags, sslUtility.PushActor(akSubmissive, SexLabInterface.ActorsOfSize(0)), aiFurniturePreference, akCenter)
EndFunction

String[] Function LookupScenesA(Actor[] akPositions, String asTags, Actor[] akSubmissives, int aiFurniturePreference, ObjectReference akCenter) Global
	If !akPositions
		Return Utility.CreateStringArray(0)
	EndIf
	Return SexLabInterface.SceneIds(akPositions.Length, asTags, "", True, SexLabInterface.CreatureKeyOf(akPositions), SexLabInterface.CountGender(akPositions, 0), SexLabInterface.CountGender(akPositions, 1), SexLabInterface.CountGender(akPositions, 2), 64)
EndFunction

bool Function ValidateScene(String asSceneID, Actor[] akPositions, String asTags, Actor akSubmissive) Global
	Return ValidateSceneA(asSceneID, akPositions, asTags, sslUtility.PushActor(akSubmissive, SexLabInterface.ActorsOfSize(0)))
EndFunction

bool Function ValidateSceneA(String asSceneID, Actor[] akPositions, String asTags, Actor[] akSubmissives) Global
	If !SexLabInterface.SceneExists(asSceneID) || !akPositions || SexLabInterface.SceneActorCount(asSceneID) != akPositions.Length
		Return False
	EndIf
	String[] tags = sslUtility.ClearEmpty(StringUtil.Split(asTags, ","))
	Int i = 0
	While i < tags.Length
		String tag = sslUtility.Trim(tags[i])
		String head = StringUtil.GetNthChar(tag, 0)
		If head == "-"
			If SexLabInterface.SceneHasTag(asSceneID, StringUtil.Substring(tag, 1))
				Return False
			EndIf
		ElseIf head != "~" && !SexLabInterface.SceneHasTag(asSceneID, tag)
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

String[] Function ValidateScenes(String[] asSceneIDs, Actor[] akPositions, String asTags, Actor akSubmissive) Global
	Return ValidateScenesA(asSceneIDs, akPositions, asTags, sslUtility.PushActor(akSubmissive, SexLabInterface.ActorsOfSize(0)))
EndFunction

String[] Function ValidateScenesA(String[] asSceneIDs, Actor[] akPositions, String asTags, Actor[] akSubmissive) Global
	String[] out = Utility.CreateStringArray(0)
	Int i = 0
	While asSceneIDs && i < asSceneIDs.Length
		If ValidateSceneA(asSceneIDs[i], akPositions, asTags, akSubmissive)
			out = sslUtility.PushString(asSceneIDs[i], out)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

bool Function SortByScene(Actor[] akPositions, Actor akSubmissive, String asScene) Global
	Return SexLabInterface.SceneExists(asScene)
EndFunction

bool Function SortBySceneA(Actor[] akPositions, Actor[] akSubmissives, String asScene) Global
	Return SexLabInterface.SceneExists(asScene)
EndFunction

int Function SortBySceneEx(Actor[] akPositions, Actor akSubmissive, String[] asScenes) Global
	Int i = 0
	While asScenes && i < asScenes.Length
		If SexLabInterface.SceneExists(asScenes[i])
			Return i
		EndIf
		i += 1
	EndWhile
	Return -1
EndFunction

int Function SortBySceneExA(Actor[] akPositions, Actor[] akSubmissives, String[] asScenes) Global
	Int i = 0
	While asScenes && i < asScenes.Length
		If SexLabInterface.SceneExists(asScenes[i])
			Return i
		EndIf
		i += 1
	EndWhile
	Return -1
EndFunction

String Function GetSceneByName(String asName) Global
	Return SexLabInterface.SceneByName(asName)
EndFunction

bool Function SceneExists(String asID) Global
	Return SexLabInterface.SceneExists(asID)
EndFunction

String[] Function SceneExistA(String[] asSceneIDs) Global
	String[] out = Utility.CreateStringArray(0)
	Int i = 0
	While asSceneIDs && i < asSceneIDs.Length
		If SexLabInterface.SceneExists(asSceneIDs[i])
			out = sslUtility.PushString(asSceneIDs[i], out)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

bool Function StageExists(String asID, String asStage) Global
	Return SexLabInterface.SceneExists(asStage)
EndFunction

bool Function IsSceneEnabled(String asID) Global
	Return SexLabInterface.SceneEnabled(asID)
EndFunction

Function SetSceneEnabled(String asID, bool abEnabled) Global
	SexLabInterface.SetSceneEnabled(asID, abEnabled)
EndFunction

String Function GetSceneName(String asID) Global
	Return SexLabInterface.SceneName(asID)
EndFunction

bool Function IsCompatibleCenter(String asID, ObjectReference akCenter) Global
	String needed = SexLabInterface.SceneFurniture(asID)
	If needed == ""
		Return !akCenter || SexLabInterface.FurnitureType(akCenter) == ""
	EndIf
	Return akCenter && SexLabInterface.FurnitureIsA(akCenter, needed)
EndFunction

bool Function IsSceneTag(String asID, String asTag) Global
	Return SexLabInterface.SceneHasTag(asID, asTag)
EndFunction

bool Function IsSceneTagA(String asID, String[] asTags) Global
	Int i = 0
	While asTags && i < asTags.Length
		If !SexLabInterface.SceneHasTag(asID, asTags[i])
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

bool Function IsStageTag(String asID, String asStage, String asTag) Global
	Return SexLabInterface.SceneHasTag(asStage, asTag)
EndFunction

bool Function IsStageTagA(String asID, String asStage, String[] asTags) Global
	Int i = 0
	While asTags && i < asTags.Length
		If !SexLabInterface.SceneHasTag(asStage, asTags[i])
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

bool Function IsPositionTag(String asID, String asStage, int n, String asTag) Global
	Return SexLabInterface.StringIndex(SexLabInterface.ScenePositionTags(asStage, n), SexLabInterface.LowerCase(asTag)) >= 0
EndFunction

bool Function IsPositionTagA(String asID, String asStage, int n, String[] asTags) Global
	String[] tags = SexLabInterface.ScenePositionTags(asStage, n)
	Int i = 0
	While asTags && i < asTags.Length
		If SexLabInterface.StringIndex(tags, SexLabInterface.LowerCase(asTags[i])) < 0
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

String[] Function GetSceneTags(String asID) Global
	Return SexLabInterface.SceneTags(asID)
EndFunction

String[] Function GetStageTags(String asID, String asStage) Global
	Return SexLabInterface.SceneTags(asStage)
EndFunction

String[] Function GetPositionTags(String asID, String asStage, int n) Global
	Return SexLabInterface.ScenePositionTags(asStage, n)
EndFunction

String[] Function GetCommonTags(String[] asIDs) Global
	If !asIDs || asIDs.Length == 0
		Return Utility.CreateStringArray(0)
	EndIf
	String[] common = SexLabInterface.SceneTags(asIDs[0])
	Int i = 1
	While i < asIDs.Length
		String[] next = SexLabInterface.SceneTags(asIDs[i])
		Int j = 0
		While j < common.Length
			If common[j] != "" && SexLabInterface.StringIndex(next, common[j]) < 0
				common[j] = ""
			EndIf
			j += 1
		EndWhile
		i += 1
	EndWhile
	Return sslUtility.ClearEmpty(common)
EndFunction

String Function GetAnimationEvent(String asID, String asStage, int n) Global
	Return ""
EndFunction

String[] Function GetAnimationEventA(String asID, String asStage) Global
	Return Utility.CreateStringArray(0)
EndFunction

String Function GetStartAnimation(String asID) Global
	Return asID
EndFunction

int Function GetNumStages(String asID) Global
	Return 1
EndFunction

String[] Function GetAllStages(String asID) Global
	Return Utility.CreateStringArray(1, asID)
EndFunction

String Function BranchTo(String asID, String asStage, int n) Global
	Return ""
EndFunction

int Function GetNumBranches(String asID, String asStage) Global
	Return 0
EndFunction

int Function GetNodeType(String asID, String asStage) Global
	Return 0
EndFunction

String[] Function GetPathMin(String asID, String asStage) Global
	Return Utility.CreateStringArray(1, asStage)
EndFunction

String[] Function GetPathMax(String asID, String asStage) Global
	Return Utility.CreateStringArray(1, asStage)
EndFunction

String[] Function GetEndingStages(String asID) Global
	Return Utility.CreateStringArray(1, asID)
EndFunction

String[] Function GetFixedLengthStages(String asID) Global
	Return Utility.CreateStringArray(0)
EndFunction

float Function GetFixedLength(String asID, String asStage) Global
	Return 0.0
EndFunction

String[] Function GetClimaxStages(String asID, int n = -1) Global
	Return Utility.CreateStringArray(0)
EndFunction

int[] Function GetClimaxingActors(String asID, String asStage) Global
	Return Utility.CreateIntArray(0)
EndFunction

int Function GetActorCount(String asID) Global
	Return SexLabInterface.SceneActorCount(asID)
EndFunction

bool Function IsSimilarPosition(String asID, int n, int m) Global
	Return SexLabInterface.ScenePositionSex(asID, n) == SexLabInterface.ScenePositionSex(asID, m)
EndFunction

bool Function CanFillPosition(String asID, int n, Actor akActor) Global
	Int wanted = SexLabInterface.ScenePositionSex(asID, n)
	Int sex = SexLabInterface.ActorSex(akActor)
	If wanted < 0 || sex < 0
		Return False
	ElseIf wanted >= 3
		Return sex >= 3 && SexLabInterface.RaceKey(akActor.GetLeveledActorBase().GetRace()) == SexLabInterface.ScenePositionRaceKey(asID, n)
	EndIf
	Return sex == wanted || (wanted == 0 && sex == 2) || (wanted == 1 && sex == 2)
EndFunction

int Function GetPositionSex(String asID, int n) Global
	Return SexLabInterface.ScenePositionSex(asID, n)
EndFunction

int[] Function GetPositionSexA(String asID) Global
	Int[] out = Utility.CreateIntArray(SexLabInterface.SceneActorCount(asID))
	Int i = 0
	While i < out.Length
		out[i] = SexLabInterface.ScenePositionSex(asID, i)
		i += 1
	EndWhile
	Return out
EndFunction

bool Function GetIsMalePosition(String asID, int n) Global
	Int s = SexLabInterface.ScenePositionSex(asID, n)
	Return s == 0
EndFunction

bool Function GetIsFemalePosition(String asID, int n) Global
	Int s = SexLabInterface.ScenePositionSex(asID, n)
	Return s == 1
EndFunction

bool Function GetIsFutaPositon(String asID, int n) Global
	Int s = SexLabInterface.ScenePositionSex(asID, n)
	Return s == 2
EndFunction

bool Function GetIsCreaturePositon(String asID, int n) Global
	Int s = SexLabInterface.ScenePositionSex(asID, n)
	Return s == 3 || s == 4
EndFunction

bool Function GetIsMaleCreaturePositon(String asID, int n) Global
	Int s = SexLabInterface.ScenePositionSex(asID, n)
	Return s == 3
EndFunction

bool Function GetIsFemaleCreaturePositon(String asID, int n) Global
	Int s = SexLabInterface.ScenePositionSex(asID, n)
	Return s == 4
EndFunction

int Function GetRaceIDPosition(String asID, int n) Global
	Return MapRaceKeyToID(GetRaceKeyPosition(asID, n))
EndFunction

int[] Function GetRaceIDPositionA(String asID) Global
	Int[] out = Utility.CreateIntArray(SexLabInterface.SceneActorCount(asID))
	Int i = 0
	While i < out.Length
		out[i] = GetRaceIDPosition(asID, i)
		i += 1
	EndWhile
	Return out
EndFunction

String Function GetRaceKeyPosition(String asID, int n) Global
	String found = SexLabInterface.ScenePositionRaceKey(asID, n)
	If found == ""
		Return "Human"
	EndIf
	Return found
EndFunction

String[] Function GetRaceKeyPositionA(String asID) Global
	String[] out = Utility.CreateStringArray(SexLabInterface.SceneActorCount(asID))
	Int i = 0
	While i < out.Length
		out[i] = GetRaceKeyPosition(asID, i)
		i += 1
	EndWhile
	Return out
EndFunction

int Function GetStripData(String asID, String asStage, int n) Global
	Return 0
EndFunction

int[] Function GetStripDataA(String asID, String asStage) Global
	Return Utility.CreateIntArray(SexLabInterface.SceneActorCount(asID))
EndFunction

float[] Function GetSceneOffset(String asID) Global
	Return Utility.CreateFloatArray(4)
EndFunction

float[] Function GetSceneOffsetRaw(String asID) Global
	Return Utility.CreateFloatArray(4)
EndFunction

Function SetSceneOffset(String asID, float afValue, int aiOffsetID) Global
EndFunction

Function SetSceneOffsetA(String asID, float[] afNewOffset) Global
EndFunction

Function ResetSceneOffset(String asID) Global
EndFunction

float[] Function GetStageOffset(String asID, String asStage, int n) Global
	Return Utility.CreateFloatArray(4)
EndFunction

float[] Function GetStageOffsetRaw(String asID, String asStage, int n) Global
	Return Utility.CreateFloatArray(4)
EndFunction

Function SetStageOffset(String asID, String asStage, int n, float afValue, int aiOffsetID) Global
EndFunction

Function SetStageOffsetA(String asID, String asStage, int n, float[] afNewOffset) Global
EndFunction

Function ResetStageOffset(String asID, String asStage, int n) Global
EndFunction

Function ResetStageOffsetA(String asID, String asStage) Global
EndFunction

bool Function HasSceneAnnotation(String asID, String asTag) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "annot." + SexLabInterface.LowerCase(asID) + "." + asTag) != ""
EndFunction

Function RemoveSceneAnnotation(String asID, String asTag) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "annot." + SexLabInterface.LowerCase(asID) + "." + asTag, "")
EndFunction

Function AddSceneAnnotation(String asID, String asTag) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "annot." + SexLabInterface.LowerCase(asID) + "." + asTag, "1")
EndFunction

String[] Function GetSceneAnnotations(String asID) Global
	Return SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "annot." + SexLabInterface.LowerCase(asID) + ".")
EndFunction

bool Function HasPositionAnnotation(String asID, int n, String asTag) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "pannot." + SexLabInterface.LowerCase(asID) + "." + n + "." + asTag) != ""
EndFunction

Function RemovePositionAnnotation(String asID, int n, String asTag) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "pannot." + SexLabInterface.LowerCase(asID) + "." + n + "." + asTag, "")
EndFunction

Function AddPositionAnnotation(String asID, int n, String asTag) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "pannot." + SexLabInterface.LowerCase(asID) + "." + n + "." + asTag, "1")
EndFunction

String[] Function GetPositionAnnotations(String asID, int n) Global
	Return SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "pannot." + SexLabInterface.LowerCase(asID) + "." + n + ".")
EndFunction

