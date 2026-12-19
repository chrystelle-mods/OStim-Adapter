Scriptname sslActorLibrary extends sslSystemLibrary

Faction Property AnimatingFaction auto hidden

Faction Property GenderFaction auto hidden

Faction Property ForbiddenFaction auto hidden

Weapon Property DummyWeapon auto hidden

Armor Property NudeSuit auto hidden

Spell Property CumVaginalOralAnalSpell auto hidden

Spell Property CumOralAnalSpell auto hidden

Spell Property CumVaginalOralSpell auto hidden

Spell Property CumVaginalAnalSpell auto hidden

Spell Property CumVaginalSpell auto hidden

Spell Property CumOralSpell auto hidden

Spell Property CumAnalSpell auto hidden

Spell Property Vaginal1Oral1Anal1 auto hidden

Spell Property Vaginal2Oral1Anal1 auto hidden

Spell Property Vaginal2Oral2Anal1 auto hidden

Spell Property Vaginal2Oral1Anal2 auto hidden

Spell Property Vaginal1Oral2Anal1 auto hidden

Spell Property Vaginal1Oral2Anal2 auto hidden

Spell Property Vaginal1Oral1Anal2 auto hidden

Spell Property Vaginal2Oral2Anal2 auto hidden

Spell Property Oral1Anal1 auto hidden

Spell Property Oral2Anal1 auto hidden

Spell Property Oral1Anal2 auto hidden

Spell Property Oral2Anal2 auto hidden

Spell Property Vaginal1Oral1 auto hidden

Spell Property Vaginal2Oral1 auto hidden

Spell Property Vaginal1Oral2 auto hidden

Spell Property Vaginal2Oral2 auto hidden

Spell Property Vaginal1Anal1 auto hidden

Spell Property Vaginal2Anal1 auto hidden

Spell Property Vaginal1Anal2 auto hidden

Spell Property Vaginal2Anal2 auto hidden

Spell Property Vaginal1 auto hidden

Spell Property Vaginal2 auto hidden

Spell Property Oral1 auto hidden

Spell Property Oral2 auto hidden

Spell Property Anal1 auto hidden

Spell Property Anal2 auto hidden

Keyword Property CumOralKeyword auto hidden

Keyword Property CumAnalKeyword auto hidden

Keyword Property CumVaginalKeyword auto hidden

Keyword Property CumOralStackedKeyword auto hidden

Keyword Property CumAnalStackedKeyword auto hidden

Keyword Property CumVaginalStackedKeyword auto hidden

Keyword Property ActorTypeNPC auto hidden

Furniture Property BaseMarker auto hidden

Package Property DoNothing auto hidden

float Property fMaleVoiceDelay Hidden
	float Function Get()
		Return 0.0
	EndFunction
EndProperty

float Property fFemaleVoiceDelay Hidden
	float Function Get()
		Return 0.0
	EndFunction
EndProperty

float Property fVoiceVolume Hidden
	float Function Get()
		Return 0.0
	EndFunction
EndProperty

float Property fCumTimer Hidden
	float Function Get()
		Return 0.0
	EndFunction
EndProperty

bool Property bDisablePlayer Hidden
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

bool Property bUseStrapons Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bReDressVictim Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bRagdollEnd Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bUseMaleNudeSuit Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bUseFemaleNudeSuit Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property bUndressAnimation Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool[] Property bStripMale Hidden
	bool[] Function Get()
		Return None
	EndFunction
EndProperty

bool[] Property bStripFemale Hidden
	bool[] Function Get()
		Return None
	EndFunction
EndProperty

bool[] Property bStripLeadInFemale Hidden
	bool[] Function Get()
		Return None
	EndFunction
EndProperty

bool[] Property bStripLeadInMale Hidden
	bool[] Function Get()
		Return None
	EndFunction
EndProperty

bool[] Property bStripVictim Hidden
	bool[] Function Get()
		Return None
	EndFunction
EndProperty

bool[] Property bStripAggressor Hidden
	bool[] Function Get()
		Return None
	EndFunction
EndProperty

String Property ACTIVE_SET_PREFIX = "SexLabActiveSet" AutoReadOnly Hidden

String Property ACTIVE_LAYER_PREFIX = "SexLabActiveLayer" AutoReadOnly Hidden

String Property LAST_APPLIED_TIME_PREFIX = "SexLabLastAppliedTime" AutoReadOnly Hidden

String Property LAST_APPLIED_TEXTURE_PREFIX = "SexLabLastAppliedTexture" AutoReadOnly Hidden

String Property APPLIED_TEXTURE_LIST = "SexLabAppliedTextureList" AutoReadOnly Hidden

int Property FX_ALL = -1 AutoReadOnly Hidden

int Property FX_VAGINAL = 0 AutoReadOnly Hidden

int Property FX_ANAL = 1 AutoReadOnly Hidden

int Property FX_ORAL = 2 AutoReadOnly Hidden

int Property MAX_FX_TYPES Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

Spell Property abCumFX Auto

Function ApplyCum(Actor ActorRef, int CumID)
	AddCum(ActorRef, CumID == 1 || CumID == 4 || CumID == 5 || CumID == 7, CumID == 2 || CumID == 4 || CumID == 6 || CumID == 7, CumID == 3 || CumID == 5 || CumID == 6 || CumID == 7)
EndFunction

Function ClearCum(Actor ActorRef)
	SexLabInterface.ClearFormValues(ActorRef, "cum.")
EndFunction

Function AddCum(Actor ActorRef, bool Vaginal = true, bool Oral = true, bool Anal = true)
	If !ActorRef
		Return
	EndIf
	If Vaginal
		SexLabInterface.SetFormValue(ActorRef, "cum.v", ((SexLabInterface.GetFormValue(ActorRef, "cum.v") as Int) + 1) as String)
	EndIf
	If Oral
		SexLabInterface.SetFormValue(ActorRef, "cum.o", ((SexLabInterface.GetFormValue(ActorRef, "cum.o") as Int) + 1) as String)
	EndIf
	If Anal
		SexLabInterface.SetFormValue(ActorRef, "cum.a", ((SexLabInterface.GetFormValue(ActorRef, "cum.a") as Int) + 1) as String)
	EndIf
	SexLabInterface.SetFormValue(ActorRef, "cum.t", Utility.GetCurrentGameTime() as String)
EndFunction

int Function CountCum(Actor ActorRef, bool Vaginal = true, bool Oral = true, bool Anal = true)
	If !ActorRef
		Return 0
	EndIf
	Int total = 0
	If Vaginal
		total += SexLabInterface.GetFormValue(ActorRef, "cum.v") as Int
	EndIf
	If Oral
		total += SexLabInterface.GetFormValue(ActorRef, "cum.o") as Int
	EndIf
	If Anal
		total += SexLabInterface.GetFormValue(ActorRef, "cum.a") as Int
	EndIf
	Return total
EndFunction

Function legacy_AddCum(Actor ActorRef, bool Vaginal = true, bool Oral = true, bool Anal = true)
	AddCum(ActorRef, Vaginal, Oral, Anal)
EndFunction

Form[] Function StripActor(Actor ActorRef, Actor VictimRef = none, bool DoAnimate = true, bool LeadIn = false)
	Return SexLabInterface.StripMask(ActorRef, -1, True, True)
EndFunction

Function MakeNoStrip(Form ItemRef)
	SexLabInterface.SetStripFlag(ItemRef, -1)
EndFunction

Function MakeAlwaysStrip(Form ItemRef)
	SexLabInterface.SetStripFlag(ItemRef, 1)
EndFunction

Function ClearStripOverride(Form ItemRef)
	SexLabInterface.SetStripFlag(ItemRef, 0)
EndFunction

Function ResetStripOverrides()
	SexLabInterface.ClearStripFlags()
EndFunction

bool Function IsNoStrip(Form ItemRef)
	Return SexLabInterface.GetStripFlag(ItemRef) < 0
EndFunction

bool Function IsAlwaysStrip(Form ItemRef)
	Return SexLabInterface.GetStripFlag(ItemRef) > 0
EndFunction

bool Function IsStrippable(Form ItemRef)
	Return ItemRef && SexLabInterface.GetStripFlag(ItemRef) >= 0 && (ItemRef as Armor || ItemRef as Weapon || ItemRef as Ammo || ItemRef as Light)
EndFunction

bool Function ContinueStrip(Form ItemRef, bool DoStrip = true)
	Int flag = SexLabInterface.GetStripFlag(ItemRef)
	If flag < 0
		Return False
	ElseIf flag > 0
		Return True
	EndIf
	Return DoStrip
EndFunction

Form Function StripSlot(Actor ActorRef, int SlotMask)
	If !ActorRef
		Return None
	EndIf
	Form item = ActorRef.GetWornForm(SlotMask)
	If item && IsStrippable(item)
		ActorRef.UnequipItem(item, False, True)
		Return item
	EndIf
	Return None
EndFunction

Form[] Function StripSlots(Actor ActorRef, bool[] Strip, bool DoAnimate = false, bool AllowNudesuit = true)
	If !ActorRef || !Strip
		Return None
	EndIf
	Int mask = 0
	Int i = 0
	While i < Strip.Length && i < 32
		If Strip[i]
			mask = Math.LogicalOr(mask, Math.LeftShift(1, i))
		EndIf
		i += 1
	EndWhile
	Return SexLabInterface.StripMask(ActorRef, mask, Strip.Length > 32 && Strip[32], True)
EndFunction

Function UnstripActor(Actor ActorRef, Form[] Stripped, bool IsVictim = false)
	Int i = 0
	While ActorRef && Stripped && i < Stripped.Length
		If Stripped[i] && ActorRef.GetItemCount(Stripped[i]) > 0
			ActorRef.EquipItem(Stripped[i], False, True)
		EndIf
		i += 1
	EndWhile
EndFunction

int Function ValidateActor(Actor ActorRef)
	Return SexLabInterface.ValidateActor(ActorRef)
EndFunction

bool Function CanAnimate(Actor ActorRef)
	Int code = SexLabInterface.ValidateActor(ActorRef)
	Return code != -1 && code != -2 && code != -18
EndFunction

bool Function IsValidActor(Actor ActorRef)
	Return SexLabInterface.ValidateActor(ActorRef) == 1
EndFunction

Function ForbidActor(Actor ActorRef)
	Faction forbidden = Game.GetFormFromFile(0x049068, "SexLab.esm") as Faction
	If ActorRef && forbidden
		ActorRef.AddToFaction(forbidden)
	EndIf
EndFunction

Function AllowActor(Actor ActorRef)
	Faction forbidden = Game.GetFormFromFile(0x049068, "SexLab.esm") as Faction
	If ActorRef && forbidden
		ActorRef.RemoveFromFaction(forbidden)
	EndIf
EndFunction

bool Function IsForbidden(Actor ActorRef)
	Faction forbidden = Game.GetFormFromFile(0x049068, "SexLab.esm") as Faction
	Return ActorRef && forbidden && ActorRef.IsInFaction(forbidden)
EndFunction

Function TreatAsMale(Actor ActorRef)
	SexLabInterface.SetForcedSex(ActorRef, 0)
EndFunction

Function TreatAsFemale(Actor ActorRef)
	SexLabInterface.SetForcedSex(ActorRef, 1)
EndFunction

Function ClearForcedGender(Actor ActorRef)
	SexLabInterface.SetForcedSex(ActorRef, -1)
EndFunction

Function TreatAsGender(Actor ActorRef, bool AsFemale)
	SexLabInterface.SetForcedSex(ActorRef, AsFemale as Int)
EndFunction

int Function GetTrans(Actor ActorRef)
	If SexLabInterface.GetForcedSex(ActorRef) < 0
		Return -1
	EndIf
	Return SexLabInterface.Gender(ActorRef)
EndFunction

int[] Function GetTransAll(Actor[] Positions)
	Int n = 0
	If Positions
		n = Positions.Length
	EndIf
	Int[] out = Utility.CreateIntArray(n)
	Int i = 0
	While i < n
		out[i] = GetTrans(Positions[i])
		i += 1
	EndWhile
	Return out
EndFunction

int[] Function TransCount(Actor[] Positions)
	Int[] out = Utility.CreateIntArray(3)
	Int i = 0
	While Positions && i < Positions.Length
		Int t = GetTrans(Positions[i])
		If t == 0
			out[0] = out[0] + 1
		ElseIf t == 1
			out[1] = out[1] + 1
		ElseIf t >= 2
			out[2] = out[2] + 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

int Function GetGender(Actor ActorRef)
	Return SexLabInterface.Gender(ActorRef)
EndFunction

int[] Function GetGendersAll(Actor[] Positions)
	Int n = 0
	If Positions
		n = Positions.Length
	EndIf
	Int[] out = Utility.CreateIntArray(n)
	Int i = 0
	While i < n
		out[i] = SexLabInterface.Gender(Positions[i])
		i += 1
	EndWhile
	Return out
EndFunction

int[] Function GenderCount(Actor[] Positions)
	Int[] out = Utility.CreateIntArray(3)
	out[0] = SexLabInterface.CountGender(Positions, 0)
	out[1] = SexLabInterface.CountGender(Positions, 1)
	out[2] = SexLabInterface.CountGender(Positions, 2)
	Return out
EndFunction

bool Function IsCreature(Actor ActorRef)
	Return SexLabInterface.Gender(ActorRef) >= 2
EndFunction

int Function MaleCount(Actor[] Positions)
	Return SexLabInterface.CountGender(Positions, 0)
EndFunction

int Function FemaleCount(Actor[] Positions)
	Return SexLabInterface.CountGender(Positions, 1)
EndFunction

int Function CreatureCount(Actor[] Positions)
	Return SexLabInterface.CountGender(Positions, 2)
EndFunction

int Function CreatureMaleCount(Actor[] Positions)
	Int count = 0
	Int i = 0
	While Positions && i < Positions.Length
		If SexLabInterface.Gender(Positions[i]) == 2
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CreatureFemaleCount(Actor[] Positions)
	Int count = 0
	Int i = 0
	While Positions && i < Positions.Length
		If SexLabInterface.Gender(Positions[i]) == 3
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

string Function MakeGenderTag(Actor[] Positions)
	Return SexLabUtil.MakeGenderTag(Positions)
EndFunction

string Function GetGenderTag(int Females = 0, int Males = 0, int Creatures = 0)
	Return SexLabUtil.GetGenderTag(Females, Males, Creatures)
EndFunction

Function Setup()
EndFunction

Function AddCumFx(Actor akActor, int aiType)
	AddCum(akActor, aiType == FX_VAGINAL || aiType == FX_ALL, aiType == FX_ORAL || aiType == FX_ALL, aiType == FX_ANAL || aiType == FX_ALL)
EndFunction

Function RemoveCumFx(Actor akTarget, int aiType)
	If aiType == FX_ALL || aiType < 0
		ClearCum(akTarget)
	ElseIf aiType == FX_VAGINAL
		SexLabInterface.SetFormValue(akTarget, "cum.v", "")
	ElseIf aiType == FX_ORAL
		SexLabInterface.SetFormValue(akTarget, "cum.o", "")
	ElseIf aiType == FX_ANAL
		SexLabInterface.SetFormValue(akTarget, "cum.a", "")
	EndIf
EndFunction

int Function CountCumFx(Actor akActor, int aiType)
	Return CountCum(akActor, aiType == FX_VAGINAL || aiType == FX_ALL || aiType < 0, aiType == FX_ORAL || aiType == FX_ALL || aiType < 0, aiType == FX_ANAL || aiType == FX_ALL || aiType < 0)
EndFunction

Function WriteStrip(Form akExcludeForm, bool abNeverStrip) Global
	If abNeverStrip
		SexLabInterface.SetStripFlag(akExcludeForm, -1)
	Else
		SexLabInterface.SetStripFlag(akExcludeForm, 1)
	EndIf
EndFunction

Function EraseStrip(Form akExcludeForm) Global
	SexLabInterface.SetStripFlag(akExcludeForm, 0)
EndFunction

Function EraseStripAll() Global
	SexLabInterface.ClearStripFlags()
EndFunction

int Function CheckStrip(Form akCheckForm) Global
	Return SexLabInterface.GetStripFlag(akCheckForm)
EndFunction

int Function ValidateActorImpl(Actor akActor) Global
	Return SexLabInterface.ValidateActor(akActor)
EndFunction

int[] Function GetSexAll(Actor[] akPositions) Global
	Int n = 0
	If akPositions
		n = akPositions.Length
	EndIf
	Int[] out = Utility.CreateIntArray(n)
	Int i = 0
	While i < n
		out[i] = SexLabInterface.ActorSex(akPositions[i])
		i += 1
	EndWhile
	Return out
EndFunction

Function TreatAsSex(Actor akActor, int aiSexTag)
	SexLabInterface.SetForcedSex(akActor, aiSexTag)
EndFunction

Function ClearForcedSex(Actor akActor)
	SexLabInterface.SetForcedSex(akActor, -1)
EndFunction

int[] Function CountSexAll(Actor[] akPositions) Global
	Int[] out = Utility.CreateIntArray(5)
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s >= 0 && s < 5
			out[s] = out[s] + 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

int Function CountMale(Actor[] akPositions) Global
	Int count = 0
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s == 0
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountFemale(Actor[] akPositions) Global
	Int count = 0
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s == 1
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountFuta(Actor[] akPositions) Global
	Int count = 0
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s == 2
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountCreatures(Actor[] akPositions) Global
	Int count = 0
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s == 3 || s == 4
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountCrtMale(Actor[] akPositions) Global
	Int count = 0
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s == 3
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountCrtFemale(Actor[] akPositions) Global
	Int count = 0
	Int i = 0
	While akPositions && i < akPositions.Length
		Int s = SexLabInterface.ActorSex(akPositions[i])
		If s == 4
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

Form[] Function UnequipSlots(Actor akActor, int aiSlots) Global
	Return SexLabInterface.StripMask(akActor, aiSlots, False, False)
EndFunction

String Function PickRandomFxSet(Actor akActor, int aiType) Global
	Return ""
EndFunction

int Function GetFxSetCount(int asType, String asSet) Global
	Return 0
EndFunction

Form[] Function StripActorImpl(Actor akActor, int aiSlots, bool abStripWeapons = true, bool abAnimate = false)
	Return SexLabInterface.StripMask(akActor, aiSlots, abStripWeapons, True)
EndFunction

Function BeginOverlay(Actor akTarget, int aiType)
EndFunction

Function ApplyOverlay(Actor akTarget, bool isFemale, String asArea, String asOverlaySlot, String asTexture, String asNormalTexture)
EndFunction

Function RemovePartOverlay(Actor akTarget, bool isFemale, String LastEffect)
EndFunction

int Function GetEmptySlot(Actor akTarget, bool isFemale, String asArea, String asLastEffect)
	Return 0
EndFunction

String[] Function GetAreas()
	Return None
EndFunction

int Function GetNumSlots(String Area)
	Return 0
EndFunction

String Function TypeToString(int aiType)
	If aiType == FX_VAGINAL
		Return "Vaginal"
	ElseIf aiType == FX_ORAL
		Return "Oral"
	ElseIf aiType == FX_ANAL
		Return "Anal"
	EndIf
	Return ""
EndFunction

bool Function HasVehicle(Actor akActor) Global
	Return akActor && akActor.IsOnMount()
EndFunction

