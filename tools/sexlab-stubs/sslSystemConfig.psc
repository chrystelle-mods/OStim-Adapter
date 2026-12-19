Scriptname sslSystemConfig extends sslSystemLibrary

SexLabFramework Property SexLab auto

bool Property Enabled Hidden
	bool Function Get()
		Return True
	EndFunction
EndProperty

bool Property DebugMode Hidden
	bool Function Get()
		Return GetSettingBool("debug")
	EndFunction
EndProperty

Faction Property AnimatingFaction auto

Faction Property GenderFaction auto

Faction Property ForbiddenFaction auto

Weapon Property DummyWeapon auto

Armor Property NudeSuit auto

Armor Property CalypsStrapon auto

Form[] Property Strapons auto hidden

Spell Property SelectedSpell auto

Spell Property CumVaginalOralAnalSpell auto

Spell Property CumOralAnalSpell auto

Spell Property CumVaginalOralSpell auto

Spell Property CumVaginalAnalSpell auto

Spell Property CumVaginalSpell auto

Spell Property CumOralSpell auto

Spell Property CumAnalSpell auto

Spell Property Vaginal1Oral1Anal1 auto

Spell Property Vaginal2Oral1Anal1 auto

Spell Property Vaginal2Oral2Anal1 auto

Spell Property Vaginal2Oral1Anal2 auto

Spell Property Vaginal1Oral2Anal1 auto

Spell Property Vaginal1Oral2Anal2 auto

Spell Property Vaginal1Oral1Anal2 auto

Spell Property Vaginal2Oral2Anal2 auto

Spell Property Oral1Anal1 auto

Spell Property Oral2Anal1 auto

Spell Property Oral1Anal2 auto

Spell Property Oral2Anal2 auto

Spell Property Vaginal1Oral1 auto

Spell Property Vaginal2Oral1 auto

Spell Property Vaginal1Oral2 auto

Spell Property Vaginal2Oral2 auto

Spell Property Vaginal1Anal1 auto

Spell Property Vaginal2Anal1 auto

Spell Property Vaginal1Anal2 auto

Spell Property Vaginal2Anal2 auto

Spell Property Vaginal1 auto

Spell Property Vaginal2 auto

Spell Property Oral1 auto

Spell Property Oral2 auto

Spell Property Anal1 auto

Spell Property Anal2 auto

Keyword Property CumOralKeyword auto

Keyword Property CumAnalKeyword auto

Keyword Property CumVaginalKeyword auto

Keyword Property CumOralStackedKeyword auto

Keyword Property CumAnalStackedKeyword auto

Keyword Property CumVaginalStackedKeyword auto

Keyword Property ActorTypeNPC auto

Keyword Property SexLabActive auto

Keyword Property FurnitureBedRoll auto

Furniture Property BaseMarker auto

Package Property DoNothing auto

Sound Property OrgasmFX auto

Sound Property SquishingFX auto

Sound Property SuckingFX auto

Sound Property SexMixedFX auto

Sound[] Property HotkeyUp auto

Sound[] Property HotkeyDown auto

Static Property LocationMarker auto

FormList Property BedsList auto

FormList Property BedRollsList auto

FormList Property DoubleBedsList auto

Message Property UseBed auto

Message Property CleanSystemFinish auto

Message Property CheckSKSE auto

Message Property CheckFNIS auto

Message Property CheckSkyrim auto

Message Property CheckSexLabUtil auto

Message Property CheckPapyrusUtil auto

Message Property CheckSkyUI auto

Message Property TakeThreadControl auto

Topic Property LipSync auto

VoiceType Property SexLabVoiceM auto

VoiceType Property SexLabVoiceF auto

FormList Property SexLabVoices auto

SoundCategory Property AudioSFX auto

SoundCategory Property AudioVoice auto

Idle Property IdleReset auto

GlobalVariable Property DebugVar1 auto

GlobalVariable Property DebugVar2 auto

GlobalVariable Property DebugVar3 auto

GlobalVariable Property DebugVar4 auto

GlobalVariable Property DebugVar5 auto

bool Property RestrictAggressive auto hidden

bool Property AllowCreatures auto hidden

bool Property NPCSaveVoice auto hidden

bool Property UseStrapons auto hidden

bool Property RestrictStrapons auto hidden

bool Property RedressVictim auto hidden

bool Property RagdollEnd auto hidden

bool Property UseMaleNudeSuit auto hidden

bool Property UseFemaleNudeSuit auto hidden

bool Property UndressAnimation auto hidden

bool Property UseLipSync auto hidden

bool Property UseExpressions auto hidden

bool Property RefreshExpressions auto hidden

bool Property ScaleActors auto hidden

bool Property UseCum auto hidden

bool Property AllowFFCum auto hidden

bool Property DisablePlayer auto hidden

bool Property AutoTFC auto hidden

bool Property AutoAdvance auto hidden

bool Property ForeplayStage auto hidden

bool Property OrgasmEffects auto hidden

bool Property RaceAdjustments auto hidden

bool Property BedRemoveStanding auto hidden

bool Property UseCreatureGender auto hidden

bool Property LimitedStrip auto hidden

bool Property RestrictSameSex auto hidden

bool Property RestrictGenderTag auto hidden

bool Property SeparateOrgasms auto hidden

bool Property RemoveHeelEffect auto hidden

bool Property AdjustTargetStage auto hidden

bool Property ShowInMap auto hidden

bool Property DisableTeleport auto hidden

bool Property SeedNPCStats auto hidden

bool Property DisableScale auto hidden

bool Property FixVictimPos auto hidden

bool Property ForceSort auto hidden

int Property AnimProfile auto hidden

int Property AskBed auto hidden

int Property NPCBed auto hidden

int Property OpenMouthSize auto hidden

int Property UseFade auto hidden

int Property Backwards auto hidden

int Property AdjustStage auto hidden

int Property AdvanceAnimation auto hidden

int Property ChangeAnimation auto hidden

int Property ChangePositions auto hidden

int Property AdjustChange auto hidden

int Property AdjustForward auto hidden

int Property AdjustSideways auto hidden

int Property AdjustUpward auto hidden

int Property RealignActors auto hidden

int Property MoveScene auto hidden

int Property RestoreOffsets auto hidden

int Property RotateScene auto hidden

int Property EndAnimation auto hidden

int Property ToggleFreeCamera auto hidden

int Property TargetActor auto hidden

int Property AdjustSchlong auto hidden

float Property CumTimer auto hidden

float Property ShakeStrength auto hidden

float Property AutoSUCSM auto hidden

float Property MaleVoiceDelay auto hidden

float Property FemaleVoiceDelay auto hidden

float Property ExpressionDelay auto hidden

float Property VoiceVolume auto hidden

float Property SFXDelay auto hidden

float Property SFXVolume auto hidden

float Property LeadInCoolDown auto hidden

bool[] Property StripMale auto hidden

bool[] Property StripFemale auto hidden

bool[] Property StripLeadInFemale auto hidden

bool[] Property StripLeadInMale auto hidden

bool[] Property StripVictim auto hidden

bool[] Property StripAggressor auto hidden

float[] Property StageTimer auto hidden

float[] Property StageTimerLeadIn auto hidden

float[] Property StageTimerAggr auto hidden

float[] Property OpenMouthMale auto hidden

float[] Property OpenMouthFemale auto hidden

float[] Property BedOffset auto hidden

bool Property HasHDTHeels auto hidden

bool Property HasNiOverride auto hidden

bool Property HasFrostfall auto hidden

bool Property HasSchlongs auto hidden

bool Property HasMFGFix auto hidden

FormList Property FrostExceptions auto hidden

Actor Property TargetRef auto hidden

Actor[] Property TargetRefs auto hidden

int Property LipsPhoneme auto hidden

bool Property LipsFixedValue auto hidden

int Property LipsMinValue auto hidden

int Property LipsMaxValue auto hidden

int Property LipsSoundTime auto hidden

float Property LipsMoveTime auto hidden

Faction Property BardExcludeFaction auto

ReferenceAlias Property BardBystander1 auto

ReferenceAlias Property BardBystander2 auto

ReferenceAlias Property BardBystander3 auto

ReferenceAlias Property BardBystander4 auto

ReferenceAlias Property BardBystander5 auto

bool Property bRestrictAggressive Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bAllowCreatures Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bUseStrapons Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bRedressVictim Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bRagdollEnd Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bUndressAnimation Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bScaleActors Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bUseCum Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bAllowFFCum Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bDisablePlayer Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bAutoTFC Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bAutoAdvance Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bForeplayStage Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bOrgasmEffects Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

int Property CLIMAXTYPE_SCENE = 0 AutoReadOnly

int Property CLIMAXTYPE_LEGACY = 1 AutoReadOnly

int Property CLIMAXTYPE_SLSO = 2 AutoReadOnly

Spell[] Property MatchMakerSpells Auto

bool Property MatchMaker Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property SetAnimSpeedByEnjoyment Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property SubmissivePlayer Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property SubmissiveTarget Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property EnjInterText Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

float Property AdjustStepSize Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

int Property ClimaxType Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

string Property RequiredTags Hidden
	string Function Get()
		Return ""
	EndFunction
	Function Set(string aValue)
	EndFunction
EndProperty

string Property ExcludedTags Hidden
	string Function Get()
		Return ""
	EndFunction
	Function Set(string aValue)
	EndFunction
EndProperty

string Property OptionalTags Hidden
	string Function Get()
		Return ""
	EndFunction
	Function Set(string aValue)
	EndFunction
EndProperty

int Property ToggleThreadControl Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property ModifierKey Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property ToggleSceneHUD Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property FocusSceneHUD Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property ToggleSceneGraph Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

float Property MenuScaleMult Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property MenuTextScaleMult Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

bool Property HideHUD Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ElementAnimSpeed Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ElementEnjBars Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ElementOffsetAdjust Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ElementSceneSelect Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ElementThreadConfig Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ElementDebugNode Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

int Property HOOKID_STARTING = 0 AutoReadOnly

int Property HOOKID_STAGESTART = 1 AutoReadOnly

int Property HOOKID_STAGEEND = 2 AutoReadOnly

int Property HOOKID_END = 3 AutoReadOnly

ImageSpaceModifier Property FadeToBlackAndBackImod Auto

ImageSpaceModifier Property BlurAndBackImod Auto

string[] Property NameAllInteractions Hidden
	string[] Function Get()
		Return None
	EndFunction
EndProperty

bool Property InternalEnjoymentEnabled Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

float Property EnjRaiseMultInter Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

bool Property NoStaminaEndsScene Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property MaleOrgasmEndsScene Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property DomMustOrgasm Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property PlayerMustOrgasm Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property HighEnjOrgasmWait Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

int Property MaxNoPainOrgasmMale Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property MaxNoPainOrgasmFemale Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property NoPainRequiredTime Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property NoPainRequiredXP Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

float Property EnjMultVictim Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property EnjMultAggressor Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property EnjMultSub Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property EnjMultDom Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property PainHugePPMult Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

bool Property GameEnabled Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

int Property GameRaiseEnjKey Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property GameHoldbackKey Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property GameStaminaCost Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property GameMagickaCost Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

int Property GameEnjAdjAmount Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

bool Property GameRequiredOnHighEnj Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property GameSpamDelayPenalty Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

int Property VRIK_FPP_HMD = 0 AutoReadOnly

int Property VRIK_FPP_FREE = 1 AutoReadOnly

int Property VRIK_TPP_FREE = 2 AutoReadOnly

bool Property HasVRIK Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property UseGestures Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property GestureHaptics Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property ScaleVRBody Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property OrgasmWhiteout Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

int Property POVModeVR Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

bool Property LockHeight Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Property TrackHead Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

int Property TrackHands Hidden
	int Function Get()
		Return 0
	EndFunction
	Function Set(int aValue)
	EndFunction
EndProperty

float Property HeightAdjustSpeed Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property DistanceHideHead Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property DistanceNearClip Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property LockHmdDistance Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property LockHmdTolerance Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

float Property LockHmdSpeed Hidden
	float Function Get()
		Return 0.0
	EndFunction
	Function Set(float aValue)
	EndFunction
EndProperty

int Function GetVersion()
	Return SexLabUtil.GetVersion()
EndFunction

string Function GetStringVer()
	Return SexLabUtil.GetStringVer()
EndFunction

float Function GetVoiceDelay(bool IsFemale = false, int Stage = 1, bool IsSilent = false)
	Return 3.0
EndFunction

bool[] Function GetStrip(bool IsFemale, bool IsLeadIn = false, bool IsAggressive = false, bool IsVictim = false)
	Return Utility.CreateBoolArray(33, True)
EndFunction

bool Function UsesNudeSuit(bool IsFemale)
	Return False
EndFunction

bool Function HasCreatureInstall()
	Return Game.GetModByName("OCreatures.esp") != 255
EndFunction

float[] Function GetOpenMouthPhonemes(bool isFemale)
	Float[] out = Utility.CreateFloatArray(16)
	Int i = 0
	While i < 16
		String value = SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "mouth." + (isFemale as Int) + "." + i)
		If value != ""
			out[i] = value as Float
		EndIf
		i += 1
	EndWhile
	If SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "mouth." + (isFemale as Int) + ".set") == ""
		out[1] = 0.8
	EndIf
	Return out
EndFunction

bool Function SetOpenMouthPhonemes(bool isFemale, float[] Phonemes)
	Int i = 0
	While Phonemes && i < Phonemes.Length && i < 16
		SetOpenMouthPhoneme(isFemale, i, Phonemes[i])
		i += 1
	EndWhile
	Return True
EndFunction

bool Function SetOpenMouthPhoneme(bool isFemale, int id, float value)
	If id < 0 || id >= 16
		Return False
	EndIf
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "mouth." + (isFemale as Int) + "." + id, value as String)
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "mouth." + (isFemale as Int) + ".set", "1")
	Return True
EndFunction

int Function GetOpenMouthExpression(bool isFemale)
	String value = SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "mouthexpr." + (isFemale as Int))
	If value == ""
		Return 16
	EndIf
	Return value as Int
EndFunction

bool Function SetOpenMouthExpression(bool isFemale, int value)
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "mouthexpr." + (isFemale as Int), value as String)
	Return True
EndFunction

bool Function AddCustomBed(Form BaseBed, int BedType = 0)
	If !BaseBed
		Return False
	EndIf
	SexLabInterface.SetFormValue(BaseBed, "bedtype", BedType as String)
	Return True
EndFunction

bool Function SetCustomBedOffset(Form BaseBed, float Forward = 0.0, float Sideward = 0.0, float Upward = 37.0, float Rotation = 0.0)
	If !BaseBed
		Return False
	EndIf
	SexLabInterface.SetFormValue(BaseBed, "bedoffset", Forward + "," + Sideward + "," + Upward + "," + Rotation)
	Return True
EndFunction

bool Function ClearCustomBedOffset(Form BaseBed)
	If !BaseBed
		Return False
	EndIf
	SexLabInterface.SetFormValue(BaseBed, "bedoffset", "")
	Return True
EndFunction

float[] Function GetBedOffsets(Form BaseBed)
	Float[] out = Utility.CreateFloatArray(4)
	out[2] = 37.0
	String stored = ""
	If BaseBed
		stored = SexLabInterface.GetFormValue(BaseBed, "bedoffset")
	EndIf
	If stored != ""
		String[] parts = StringUtil.Split(stored, ",")
		Int i = 0
		While i < parts.Length && i < 4
			out[i] = parts[i] as Float
			i += 1
		EndWhile
	EndIf
	Return out
EndFunction

Form Function GetStrapon()
	Form[] list = SexLabInterface.Strapons()
	If list.Length == 0
		Return None
	EndIf
	Return list[Utility.RandomInt(0, list.Length - 1)]
EndFunction

Form Function WornStrapon(Actor ActorRef)
	Form[] list = SexLabInterface.Strapons()
	Int i = 0
	While ActorRef && i < list.Length
		If ActorRef.IsEquipped(list[i])
			Return list[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

bool Function HasStrapon(Actor ActorRef)
	Form[] list = SexLabInterface.Strapons()
	Int i = 0
	While ActorRef && i < list.Length
		If ActorRef.GetItemCount(list[i]) > 0
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

Form Function PickStrapon(Actor ActorRef)
	Form[] list = SexLabInterface.Strapons()
	Int i = 0
	While ActorRef && i < list.Length
		If ActorRef.GetItemCount(list[i]) > 0
			Return list[i]
		EndIf
		i += 1
	EndWhile
	Return GetStrapon()
EndFunction

Form Function EquipStrapon(Actor ActorRef)
	Form strapon = PickStrapon(ActorRef)
	If ActorRef && strapon
		If ActorRef.GetItemCount(strapon) == 0
			ActorRef.AddItem(strapon, 1, True)
		EndIf
		ActorRef.EquipItem(strapon, False, True)
	EndIf
	Return strapon
EndFunction

Function UnequipStrapon(Actor ActorRef)
	Form strapon = WornStrapon(ActorRef)
	If strapon
		ActorRef.UnequipItem(strapon, False, True)
	EndIf
EndFunction

Function LoadStrapons()
EndFunction

Armor Function LoadStrapon(string esp, int id)
	Armor strapon = Game.GetFormFromFile(id, esp) as Armor
	If strapon
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "strapon." + strapon.GetFormID(), "1")
	EndIf
	Return strapon
EndFunction

Function SetTargetActor()
EndFunction

Function AddTargetActor(Actor ActorRef)
EndFunction

sslThreadController Function GetThreadControlled()
	Return None
EndFunction

Function GetThreadControl(sslThreadController TargetThread)
EndFunction

Function DisableThreadControl(sslThreadController TargetThread)
EndFunction

Function ToggleFreeCamera()
EndFunction

bool Function BackwardsPressed()
	Return False
EndFunction

bool Function AdjustStagePressed()
	Return False
EndFunction

bool Function IsAdjustStagePressed()
	Return False
EndFunction

bool Function MirrorPress(int mirrorkey)
	Return False
EndFunction

Function ExportProfile(int Profile = 1)
EndFunction

Function ImportProfile(int Profile = 1)
EndFunction

Function SwapToProfile(int Profile)
EndFunction

bool Function SetAdjustmentProfile(string ProfileName) Global
	Return False
EndFunction

bool Function SaveAdjustmentProfile() Global
	Return False
EndFunction

Spell Function GetHDTSpell(Actor ActorRef)
	Return None
EndFunction

bool Function CheckBardAudience(Actor ActorRef, bool RemoveFromAudience = true)
	Return False
EndFunction

bool Function BystanderClear(Actor ActorRef, ReferenceAlias BardBystander)
	Return False
EndFunction

bool Function CheckSystemPart(string CheckSystem)
	Return True
EndFunction

bool Function CheckSystem()
	Return True
EndFunction

Function Reload()
EndFunction

Function InitThreadHooks()
EndFunction

int Function RegisterThreadHook(sslThreadHook Hook)
	If !Hook
		Return -1
	EndIf
	SexLabInterface.RegisterHook(Hook, True)
	Return SexLabInterface.AliasIndex(SexLabInterface.RegisteredHooks(), Hook)
EndFunction

sslThreadHook[] Function GetThreadHooks()
	Return SexLabInterface.LegacyHooks()
EndFunction

int Function GetThreadHookCount()
	Return SexLabInterface.RegisteredHooks().Length
EndFunction

Function Setup()
EndFunction

Function SetDefaults()
EndFunction

Function ExportSettings()
EndFunction

Function ImportSettings()
EndFunction

Function ExportInt(string Name, int Value)
EndFunction

int Function ImportInt(string Name, int Value)
	Return Value
EndFunction

Function ExportBool(string Name, bool Value)
EndFunction

bool Function ImportBool(string Name, bool Value)
	Return Value
EndFunction

Function ExportFloat(string Name, float Value)
EndFunction

float Function ImportFloat(string Name, float Value)
	Return Value
EndFunction

Function ExportFloatList(string Name, float[] Values, int len)
EndFunction

float[] Function ImportFloatList(string Name, float[] Values, int len)
	Return Values
EndFunction

Function ExportBoolList(string Name, bool[] Values, int len)
EndFunction

bool[] Function ImportBoolList(string Name, bool[] Values, int len)
	Return Values
EndFunction

Function ExportAnimations()
EndFunction

Function ImportAnimations()
EndFunction

Function ExportCreatures()
EndFunction

Function ImportCreatures()
EndFunction

Function ExportExpressions()
EndFunction

Function ImportExpressions()
EndFunction

Function ExportVoices()
EndFunction

Function ImportVoices()
EndFunction

Function StoreActor(Form FormRef) Global
EndFunction

Function RemoveFade(bool forceTest = false)
EndFunction

Function ApplyFade(bool forceTest = false)
EndFunction

Function ReloadData()
EndFunction

int Function GetAnimationCount() Global
	Return SexLabInterface.SceneCount(-1, "", "", True, "", 0)
EndFunction

float[] Function GetEnjoymentFactors() Global
	Return Utility.CreateFloatArray(0)
EndFunction

float Function GetEnjoymentFactor(int aiValue) Global
	Return 1.0
EndFunction

Form[] Function GetStrippableItems(Actor akActor, bool abWornOnly) Global
	Form[] out = Utility.CreateFormArray(0)
	If !akActor
		Return out
	EndIf
	sslActorLibrary lib = SexLabUtil.GetAPI().ActorLib
	Int i = 0
	While i < 32
		Form item = akActor.GetWornForm(Math.LeftShift(1, i))
		If item && SexLabInterface.FormIndex(out, item) < 0 && lib.IsStrippable(item)
			out = sslUtility.PushForm(item, out)
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

bool Function GetSettingBool(String asSetting) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting) == "1"
EndFunction

int Function GetSettingInt(String asSetting) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting) as Int
EndFunction

float Function GetSettingFlt(String asSetting) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting) as Float
EndFunction

String Function GetSettingStr(String asSetting) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting)
EndFunction

int Function GetSettingIntA(String asSetting, int n) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting + "." + n) as Int
EndFunction

float Function GetSettingFltA(String asSetting, int n) Global
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting + "." + n) as Float
EndFunction

Function SetSettingBool(String asSetting, bool abValue) Global
	If abValue
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting, "1")
	Else
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting, "0")
	EndIf
EndFunction

Function SetSettingInt(String asSetting, int aiValue) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting, aiValue as String)
EndFunction

Function SetSettingFlt(String asSetting, float aiValue) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting, aiValue as String)
EndFunction

Function SetSettingStr(String asSetting, String asValue) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting, asValue)
EndFunction

Function SetSettingIntA(String asSetting, int aiValue, int n) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting + "." + n, aiValue as String)
EndFunction

Function SetSettingFltA(String asSetting, float aiValue, int n) Global
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "setting." + asSetting + "." + n, aiValue as String)
EndFunction

Function AddRemoveMatchmakerSpells()
EndFunction

String Function ParseMMTagString() Global
	Return ""
EndFunction

String Function MergeTagString(String req, String[] add, String prefix) Global
	String out = req
	Int i = 0
	While add && i < add.Length
		If add[i] != ""
			If out != ""
				out += ","
			EndIf
			out += prefix + add[i]
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

float[] Function _GetfTimers(int aiIdx0)
	Float[] out = Utility.CreateFloatArray(5)
	out[0] = 30.0
	out[1] = 20.0
	out[2] = 15.0
	out[3] = 15.0
	out[4] = 9.0
	Return out
EndFunction

Function _SetfTimers(int aiIdx0, float[] afSet)
EndFunction

int[] Function GetStripForms(bool abFemaleOrSubmissive, bool abAggressive) Global
	Return Utility.CreateIntArray(2, -1)
EndFunction

Function ToggleThreadControl()
EndFunction

bool Function ModifierPressed()
	Return False
EndFunction

bool Function HasThreadControl(SexLabThread akThread)
	Return False
EndFunction

bool Function AddHook(SexLabThreadHook akHook)
	If !akHook
		Return False
	EndIf
	SexLabInterface.RegisterHook(akHook, True)
	Return True
EndFunction

bool Function RemoveHook(SexLabThreadHook akHook)
	If !akHook
		Return False
	EndIf
	SexLabInterface.RegisterHook(akHook, False)
	Return True
EndFunction

bool Function IsHooked(SexLabThreadHook akHook)
	Return akHook && SexLabInterface.AliasIndex(SexLabInterface.RegisteredHooks(), akHook) >= 0
EndFunction

Function RunHook(int aiHookID, SexLabThread akThread)
EndFunction

Function LoadStraponEx(Armor akStraponForm)
	If akStraponForm
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "strapon." + akStraponForm.GetFormID(), "1")
	EndIf
EndFunction

bool Function CheckForSkyrimVR() Global
	Return Game.GetModByName("SkyrimVR.esm") != 255
EndFunction

bool Function CheckForVRIK() Global
	Return Game.GetModByName("vrik.esp") != 255
EndFunction

Function ToggleVRIK(bool abEnabled, int aiPOVMode = -1)
EndFunction

Function SetPOVModeVRIK(int aiSet, bool abForced = false)
EndFunction

Function RefreshConfigsVRIK(bool abOverrideConfig=false, int aiPOVMode=-1,    int abLockHeight=-1, float afHeightAdjSpeed=-1.0, int abTrackHead=-1, int aiTrackHands=-1,    float afDistHideHead=-1.0, float afDistNearClip=-1.0, int aiLockHmdToBody=-1,    float afLockHmdDistance=-1.0, float afLockHmdTolerance=-1.0, float afLockHmdSpeed=-1.0)
EndFunction

Function ApplyConfigsVRIK(bool abEnabled)
EndFunction

int Function UpdatePositioningVRIK(int VRIKRestoreInTicks)
	Return 0
EndFunction

Function RestoreHmdVRIK()
EndFunction

Function DoWhiteOutEfffect(int aiOrgasms)
EndFunction

Function InitFootStepVariablesVR()
EndFunction

int[] Function GetStripSettings(bool IsFemale, bool IsLeadIn = false, bool IsAggressive = false, bool IsVictim = false)
	Return Utility.CreateIntArray(2, -1)
EndFunction

