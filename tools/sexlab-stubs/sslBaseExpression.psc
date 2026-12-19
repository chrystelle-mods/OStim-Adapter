Scriptname sslBaseExpression extends sslBaseObject

int Property Male = 0 autoreadonly

int Property Female = 1 autoreadonly

int Property MaleFemale = -1 autoreadonly

int Property Phoneme = 0 autoreadonly

int Property Modifier = 16 autoreadonly

int Property Mood = 30 autoreadonly

int Property PhonemeIDs = 15 autoreadonly

int Property ModifierIDs = 13 autoreadonly

int Property MoodIDs = 16 autoreadonly

string Property File Hidden
	string Function Get()
		Return ""
	EndFunction
EndProperty

int[] Property PhaseCounts Hidden
	int[] Function Get()
		Return None
	EndFunction
EndProperty

int Property PhasesMale Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property PhasesFemale Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

Function Apply(Actor ActorRef, int Strength, int Gender)
	ApplyPresetFloats(ActorRef, SexLabInterface.ExpressionPreset(Name, Strength, Gender == 1, False))
EndFunction

Function ApplyPhase(Actor ActorRef, int Phase, int Gender)
	ApplyPresetFloats(ActorRef, SexLabInterface.ExpressionPreset(Name, Phase * 20, Gender == 1, False))
EndFunction

int Function PickPhase(int Strength, int Gender)
	Int phase = Strength / 20 + 1
	If phase > 5
		Return 5
	ElseIf phase < 1
		Return 1
	EndIf
	Return phase
EndFunction

float[] Function SelectPhase(int Strength, int Gender)
	Return SexLabInterface.ExpressionPreset(Name, Strength, Gender == 1, False)
EndFunction

float Function GetModifier(Actor ActorRef, int id) Global
	Return SexLabInterface.FaceGetModifier(ActorRef, id)
EndFunction

float Function GetPhoneme(Actor ActorRef, int id) Global
	Return SexLabInterface.FaceGetPhoneme(ActorRef, id)
EndFunction

float Function GetExpression(Actor ActorRef, bool getId) Global
	Return SexLabInterface.FaceGetExpression(ActorRef, getId)
EndFunction

Function ClearPhoneme(Actor ActorRef) Global
	SexLabInterface.FaceClear(ActorRef, True, False, False)
EndFunction

Function ClearModifier(Actor ActorRef) Global
	SexLabInterface.FaceClear(ActorRef, False, True, False)
EndFunction

Function OpenMouth(Actor ActorRef) Global
	Float[] open = SexLabUtil.GetConfig().GetOpenMouthPhonemes(SexLabInterface.Gender(ActorRef) == 1)
	Int i = 0
	While i < open.Length
		SexLabInterface.FaceSetPhoneme(ActorRef, i, open[i])
		i += 1
	EndWhile
EndFunction

Function CloseMouth(Actor ActorRef) Global
	SexLabInterface.FaceClear(ActorRef, True, False, False)
EndFunction

bool Function IsMouthOpen(Actor ActorRef) Global
	Return SexLabInterface.FaceGetPhoneme(ActorRef, 0) >= 0.4 || SexLabInterface.FaceGetPhoneme(ActorRef, 1) >= 0.4
EndFunction

Function ClearMFG(Actor ActorRef) Global
	SexLabInterface.FaceClear(ActorRef, True, True, True)
EndFunction

Function TransitPresetFloats(Actor ActorRef, float[] FromPreset, float[] ToPreset, float Speed = 1.0, float Time = 1.0) Global
	ApplyPresetFloats(ActorRef, ToPreset)
EndFunction

Function ApplyPresetFloats(Actor ActorRef, float[] Preset) Global
	If !ActorRef || !Preset || Preset.Length < 32
		Return
	EndIf
	Int i = 0
	While i < 16
		SexLabInterface.FaceSetPhoneme(ActorRef, i, Preset[i])
		i += 1
	EndWhile
	i = 0
	While i < 14
		SexLabInterface.FaceSetModifier(ActorRef, i, Preset[16 + i])
		i += 1
	EndWhile
	SexLabInterface.FaceSetExpression(ActorRef, Preset[30] as Int, Preset[31])
EndFunction

float[] Function GetCurrentMFG(Actor ActorRef) Global
	Float[] out = Utility.CreateFloatArray(32)
	Int i = 0
	While i < 16
		out[i] = SexLabInterface.FaceGetPhoneme(ActorRef, i)
		i += 1
	EndWhile
	i = 0
	While i < 14
		out[16 + i] = SexLabInterface.FaceGetModifier(ActorRef, i)
		i += 1
	EndWhile
	out[30] = SexLabInterface.FaceGetExpression(ActorRef, True)
	out[31] = SexLabInterface.FaceGetExpression(ActorRef, False)
	Return out
EndFunction

Function SetIndex(int Phase, int Gender, int Mode, int id, int value)
EndFunction

Function SetPreset(int Phase, int Gender, int Mode, int id, int value)
EndFunction

Function SetMood(int Phase, int Gender, int id, int value)
EndFunction

Function SetModifier(int Phase, int Gender, int id, int value)
EndFunction

Function SetPhoneme(int Phase, int Gender, int id, int value)
EndFunction

Function EmptyPhase(int Phase, int Gender)
EndFunction

Function AddPhase(int Phase, int Gender)
EndFunction

bool Function HasPhase(int Phase, Actor ActorRef)
	Return Phase >= 1 && Phase <= 5
EndFunction

float[] Function GenderPhase(int Phase, int Gender)
	Return SexLabInterface.ExpressionPreset(Name, Phase * 20, Gender == 1, False)
EndFunction

Function SetPhase(int Phase, int Gender, float[] Preset)
EndFunction

float[] Function GetPhonemes(int Phase, int Gender)
	Float[] preset = SexLabInterface.ExpressionPreset(Name, Phase * 20, Gender == 1, False)
	Return Utility.ResizeFloatArray(preset, 16)
EndFunction

float[] Function GetModifiers(int Phase, int Gender)
	Float[] preset = SexLabInterface.ExpressionPreset(Name, Phase * 20, Gender == 1, False)
	Float[] out = Utility.CreateFloatArray(14)
	Int i = 0
	While i < 14
		out[i] = preset[16 + i]
		i += 1
	EndWhile
	Return out
EndFunction

int Function GetMoodType(int Phase, int Gender)
	Return SexLabInterface.ExpressionMood(Name)
EndFunction

int Function GetMoodAmount(int Phase, int Gender)
	Int amount = Phase * 20
	If amount > 100
		Return 100
	EndIf
	Return amount
EndFunction

int Function GetIndex(int Phase, int Gender, int Mode, int id)
	Return 0
EndFunction

int Function ValidatePreset(float[] Preset)
	If !Preset || Preset.Length < 32
		Return 0
	EndIf
	Return 1
EndFunction

int[] Function ToIntArray(float[] FloatArray) Global
	Int n = 0
	If FloatArray
		n = FloatArray.Length
	EndIf
	Int[] out = Utility.CreateIntArray(n)
	Int i = 0
	While i < n
		If i == 30
			out[i] = FloatArray[i] as Int
		Else
			out[i] = (FloatArray[i] * 100.0) as Int
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

float[] Function ToFloatArray(int[] IntArray) Global
	Int n = 0
	If IntArray
		n = IntArray.Length
	EndIf
	Float[] out = Utility.CreateFloatArray(n)
	Int i = 0
	While i < n
		If i == 30
			out[i] = IntArray[i] as Float
		Else
			out[i] = IntArray[i] / 100.0
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

Function CountPhases()
EndFunction

Function Save(int id = -1)
EndFunction

Function Initialize()
EndFunction

bool Function ExportJson()
	Return False
EndFunction

bool Function ImportJson()
	Return False
EndFunction

Function ApplyTo(Actor ActorRef, int Strength = 50, bool IsFemale = true, bool OpenMouth = false)
	ApplyPresetFloats(ActorRef, SexLabInterface.ExpressionPreset(Name, Strength, IsFemale, OpenMouth))
EndFunction

int[] Function GetPhase(int Phase, int Gender)
	Return ToIntArray(GenderPhase(Phase, 1))
EndFunction

int[] Function PickPreset(int Strength, bool IsFemale)
	Return ToIntArray(SexLabInterface.ExpressionPreset(Name, Strength, IsFemale, False))
EndFunction

int Function CalcPhase(int Strength, bool IsFemale)
	Return PickPhase(Strength, IsFemale as Int)
EndFunction

Function ApplyPreset(Actor ActorRef, int[] Preset) Global
	ApplyPresetFloats(ActorRef, ToFloatArray(Preset))
EndFunction

int Function GetVersion(String asID) Global
	Return 1
EndFunction

bool Function GetEnabled(String asID) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "expoff." + asID) == ""
EndFunction

Function SetEnabled(String asID, bool abEnabled) Global
	If abEnabled
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "expoff." + asID, "")
	Else
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "expoff." + asID, "1")
	EndIf
EndFunction

int Function GetExpressionScaleMode(String asID) Global
	Return 0
EndFunction

Function SetExpressionScaleMode(String asID, int aiIdx) Global
EndFunction

String[] Function GetExpressionTags(String asID) Global
	Return SexLabInterface.ExpressionTagsOf(asID)
EndFunction

Function SetExpressionTags(String asID, String[] asNewTags) Global
EndFunction

int[] Function GetLevelCounts(String asID) Global
	Return Utility.CreateIntArray(2, 5)
EndFunction

float[] Function GetValues(String asID, bool abFemale, float afStrength) Global
	Return SexLabInterface.ExpressionPreset(asID, (afStrength * 100.0) as Int, abFemale, False)
EndFunction

float[] Function GetNthValues(String asID, bool abFemale, int n) Global
	Return SexLabInterface.ExpressionPreset(asID, n * 20, abFemale, False)
EndFunction

Function SetValues(String asID, bool abFemale, int aiLevel, float[] afValues) Global
EndFunction

Function ApplyExpression(String asExpression, Actor akActor, float afStrength) Global
	ApplyPresetFloats(akActor, SexLabInterface.ExpressionPreset(asExpression, (afStrength * 100.0) as Int, SexLabInterface.Gender(akActor) == 1, False))
EndFunction

bool Function CreateEmptyProfile(String asID) Global
	Return False
EndFunction

Function SaveExpression(String asID) Global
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

Function ApplyPresetFloatsLegacy(Actor ActorRef, float[] Preset, bool IsMouthOpen) Global
	ApplyPresetFloats(ActorRef, Preset)
	If IsMouthOpen
		OpenMouth(ActorRef)
	EndIf
EndFunction

