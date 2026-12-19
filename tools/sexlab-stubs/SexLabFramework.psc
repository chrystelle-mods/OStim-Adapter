Scriptname SexLabFramework extends Quest

string Property ModName auto

bool Property Enabled Hidden
	bool Function Get()
		Return True
	EndFunction
EndProperty

bool Property IsRunning Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

int Property ActiveAnimations Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

bool Property AllowCreatures Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property CreatureGenders Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

sslBaseAnimation[] Property Animations Hidden
	sslBaseAnimation[] Function Get()
		Return None
	EndFunction
EndProperty

sslBaseAnimation[] Property CreatureAnimations Hidden
	sslBaseAnimation[] Function Get()
		Return None
	EndFunction
EndProperty

sslBaseVoice[] Property Voices Hidden
	sslBaseVoice[] Function Get()
		Return None
	EndFunction
EndProperty

sslBaseExpression[] Property Expressions Hidden
	sslBaseExpression[] Function Get()
		Return None
	EndFunction
EndProperty

sslThreadController[] Property Threads Hidden
	sslThreadController[] Function Get()
		Return None
	EndFunction
EndProperty

sslSystemConfig Property Config Hidden
	sslSystemConfig Function Get()
		Return (Self as Quest) as sslSystemConfig
	EndFunction
EndProperty

Faction Property AnimatingFaction Hidden
	Faction Function Get()
		Return Game.GetFormFromFile(0x00E50F, "SexLab.esm") as Faction
	EndFunction
EndProperty

Actor Property PlayerRef Hidden
	Actor Function Get()
		Return Game.GetPlayer()
	EndFunction
EndProperty

sslActorLibrary Property ActorLib Hidden
	sslActorLibrary Function Get()
		Return (Self as Quest) as sslActorLibrary
	EndFunction
EndProperty

sslThreadLibrary Property ThreadLib Hidden
	sslThreadLibrary Function Get()
		Return (Self as Quest) as sslThreadLibrary
	EndFunction
EndProperty

sslActorStats Property Stats Hidden
	sslActorStats Function Get()
		Return (Self as Quest) as sslActorStats
	EndFunction
EndProperty

sslThreadSlots Property ThreadSlots Hidden
	sslThreadSlots Function Get()
		Return (Self as Quest) as sslThreadSlots
	EndFunction
EndProperty

sslAnimationSlots Property AnimSlots Hidden
	sslAnimationSlots Function Get()
		Return (Self as Quest) as sslAnimationSlots
	EndFunction
EndProperty

sslCreatureAnimationSlots Property CreatureSlots Hidden
	sslCreatureAnimationSlots Function Get()
		Return Game.GetFormFromFile(0x0664FB, "SexLab.esm") as sslCreatureAnimationSlots
	EndFunction
EndProperty

sslVoiceSlots Property VoiceSlots Hidden
	sslVoiceSlots Function Get()
		Return (Self as Quest) as sslVoiceSlots
	EndFunction
EndProperty

sslExpressionSlots Property ExpressionSlots Hidden
	sslExpressionSlots Function Get()
		Return (Self as Quest) as sslExpressionSlots
	EndFunction
EndProperty

sslObjectFactory Property Factory Hidden
	sslObjectFactory Function Get()
		Return (Self as Quest) as sslObjectFactory
	EndFunction
EndProperty

int Function GetVersion()
	Return SexLabUtil.GetVersion()
EndFunction

string Function GetStringVer()
	Return SexLabUtil.GetStringVer()
EndFunction

sslThreadModel Function NewThread(float TimeOut = 30.0)
	Int threadId = SexLabInterface.ReserveThread(TimeOut)
	If threadId < 0
		Return None
	EndIf
	Return SexLabInterface.ThreadQuest(threadId) as sslThreadModel
EndFunction

int Function StartSex(Actor[] Positions, sslBaseAnimation[] Anims, Actor Victim = none, ObjectReference CenterOn = none, bool AllowBed = true, string Hook = "")
	Return SexLabInterface.Start(Positions, SexLabInterface.RequestOf(Anims), Victim, AllowBed, Hook, -1, SexLabInterface.ScenesOf(Anims))
EndFunction

sslThreadController Function QuickStart(Actor Actor1, Actor Actor2 = none, Actor Actor3 = none, Actor Actor4 = none, Actor Actor5 = none, Actor Victim = none, string Hook = "", string AnimationTags = "")
	Actor[] positions = SexLabInterface.ActorArray(Actor1, Actor2, Actor3, Actor4, Actor5)
	sslBaseAnimation[] anims = SexLabInterface.Requested(positions.Length, AnimationTags, "", False)
	Int tid = SexLabInterface.Start(positions, SexLabInterface.RequestOf(anims), Victim, True, Hook)
	If tid < 0
		Return None
	EndIf
	Return SexLabInterface.ThreadQuest(tid) as sslThreadController
EndFunction

int Function GetGender(Actor ActorRef)
	Return SexLabInterface.Gender(ActorRef)
EndFunction

Function TreatAsMale(Actor ActorRef)
	ActorLib.TreatAsMale(ActorRef)
EndFunction

Function TreatAsFemale(Actor ActorRef)
	ActorLib.TreatAsFemale(ActorRef)
EndFunction

Function TreatAsGender(Actor ActorRef, bool AsFemale)
	ActorLib.TreatAsGender(ActorRef, AsFemale)
EndFunction

Function ClearForcedGender(Actor ActorRef)
	ActorLib.ClearForcedGender(ActorRef)
EndFunction

int[] Function GenderCount(Actor[] Positions)
	Return ActorLib.GenderCount(Positions)
EndFunction

int[] Function TransGenderCount(Actor[] Positions)
	Int[] out = Utility.CreateIntArray(3)
	Int i = 0
	While Positions && i < Positions.Length
		Int t = ActorLib.GetTrans(Positions[i])
		If t >= 0 && t < 3
			out[t] = out[t] + 1
		ElseIf t >= 3
			out[2] = out[2] + 1
		EndIf
		i += 1
	EndWhile
	Return out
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

int Function TransMaleCount(Actor[] Positions)
	Return TransGenderCount(Positions)[0]
EndFunction

int Function TransFemaleCount(Actor[] Positions)
	Return TransGenderCount(Positions)[1]
EndFunction

int Function TransCreatureCount(Actor[] Positions)
	Return TransGenderCount(Positions)[2]
EndFunction

int Function ValidateActor(Actor ActorRef)
	Return ActorLib.ValidateActor(ActorRef)
EndFunction

bool Function IsValidActor(Actor ActorRef)
	Return ActorLib.IsValidActor(ActorRef)
EndFunction

bool Function IsActorActive(Actor ActorRef)
	Return SexLabInterface.IsActorActive(ActorRef)
EndFunction

Function ForbidActor(Actor ActorRef)
	ActorLib.ForbidActor(ActorRef)
EndFunction

Function AllowActor(Actor ActorRef)
	ActorLib.AllowActor(ActorRef)
EndFunction

bool Function IsForbidden(Actor ActorRef)
	Return ActorLib.IsForbidden(ActorRef)
EndFunction

Actor Function FindAvailableActor(ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, "", None, True, 0, True)
EndFunction

Actor Function FindAvailableActorByFaction(Faction FactionRef, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, bool HasFaction = True)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, "", FactionRef, HasFaction, 0, True)
EndFunction

Actor Function FindAvailableActorWornForm(int slotMask, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, bool AvoidNoStripKeyword = True, bool HasWornForm = True)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, "", None, True, slotMask, HasWornForm)
EndFunction

Actor Function FindAvailableCreature(string RaceKey, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = 2, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, RaceKey, None, True, 0, True)
EndFunction

Actor Function FindAvailableCreatureByFaction(string RaceKey, Faction FactionRef, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, bool HasFaction = True)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, RaceKey, FactionRef, HasFaction, 0, True)
EndFunction

Actor Function FindAvailableCreatureWornForm(string RaceKey, int slotMask, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, bool AvoidNoStripKeyword = True, bool HasWornForm = True)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, RaceKey, None, True, slotMask, HasWornForm)
EndFunction

Actor[] Function FindAvailablePartners(Actor[] Positions, int TotalActors, int Males = -1, int Females = -1, float Radius = 10000.0)
	Return ThreadLib.FindAvailablePartners(Positions, TotalActors, Males, Females, Radius)
EndFunction

Actor[] Function SortActors(Actor[] Positions, bool FemaleFirst = true)
	Return ThreadLib.SortActors(Positions, FemaleFirst)
EndFunction

Actor[] Function SortActorsByAnimation(Actor[] Positions, sslBaseAnimation Animation = none)
	Return ThreadLib.SortActorsByAnimation(Positions, Animation)
EndFunction

Actor[] Function SortCreatures(Actor[] Positions, sslBaseAnimation Animation = none)
	Return ThreadLib.SortCreatures(Positions, Animation)
EndFunction

Function AddCum(Actor ActorRef, bool Vaginal = true, bool Oral = true, bool Anal = true)
	ActorLib.AddCum(ActorRef, Vaginal, Oral, Anal)
EndFunction

Function ClearCum(Actor ActorRef)
	ActorLib.ClearCum(ActorRef)
EndFunction

int Function CountCum(Actor ActorRef, bool Vaginal = true, bool Oral = true, bool Anal = true)
	Return ActorLib.CountCum(ActorRef, Vaginal, Oral, Anal)
EndFunction

int Function CountCumVaginal(Actor ActorRef)
	Return ActorLib.CountCum(ActorRef, True, False, False)
EndFunction

int Function CountCumOral(Actor ActorRef)
	Return ActorLib.CountCum(ActorRef, False, True, False)
EndFunction

int Function CountCumAnal(Actor ActorRef)
	Return ActorLib.CountCum(ActorRef, False, False, True)
EndFunction

Form[] Function StripActor(Actor ActorRef, Actor VictimRef = none, bool DoAnimate = true, bool LeadIn = false)
	Return ActorLib.StripActor(ActorRef, VictimRef, DoAnimate, LeadIn)
EndFunction

Form[] Function StripSlots(Actor ActorRef, bool[] Strip, bool DoAnimate = false, bool AllowNudesuit = true)
	Return ActorLib.StripSlots(ActorRef, Strip, DoAnimate, AllowNudesuit)
EndFunction

Function UnstripActor(Actor ActorRef, Form[] Stripped, bool IsVictim = false)
	ActorLib.UnstripActor(ActorRef, Stripped, IsVictim)
EndFunction

bool Function IsStrippable(Form ItemRef)
	Return ActorLib.IsStrippable(ItemRef)
EndFunction

Form Function StripSlot(Actor ActorRef, int SlotMask)
	Return ActorLib.StripSlot(ActorRef, SlotMask)
EndFunction

Form Function WornStrapon(Actor ActorRef)
	Return Config.WornStrapon(ActorRef)
EndFunction

bool Function HasStrapon(Actor ActorRef)
	Return Config.HasStrapon(ActorRef)
EndFunction

Form Function PickStrapon(Actor ActorRef)
	Return Config.PickStrapon(ActorRef)
EndFunction

Form Function EquipStrapon(Actor ActorRef)
	Return Config.EquipStrapon(ActorRef)
EndFunction

Function UnequipStrapon(Actor ActorRef)
	Config.UnequipStrapon(ActorRef)
EndFunction

Armor Function LoadStrapon(string esp, int id)
	Return Config.LoadStrapon(esp, id)
EndFunction

bool Function CheckBardAudience(Actor ActorRef, bool RemoveFromAudience = true)
	Return Config.CheckBardAudience(ActorRef, RemoveFromAudience)
EndFunction

ObjectReference Function FindBed(ObjectReference CenterRef, float Radius = 1000.0, bool IgnoreUsed = true, ObjectReference IgnoreRef1 = none, ObjectReference IgnoreRef2 = none)
	Return ThreadLib.FindBed(CenterRef, Radius, IgnoreUsed, IgnoreRef1, IgnoreRef2)
EndFunction

bool Function IsBedRoll(ObjectReference BedRef)
	Return ThreadLib.IsBedRoll(BedRef)
EndFunction

bool Function IsDoubleBed(ObjectReference BedRef)
	Return ThreadLib.IsDoubleBed(BedRef)
EndFunction

bool Function IsSingleBed(ObjectReference BedRef)
	Return ThreadLib.IsSingleBed(BedRef)
EndFunction

bool Function IsBedAvailable(ObjectReference BedRef)
	Return ThreadLib.IsBedAvailable(BedRef)
EndFunction

bool Function AddCustomBed(Form BaseBed, int BedType = 0)
	Return Config.AddCustomBed(BaseBed, BedType)
EndFunction

bool Function SetCustomBedOffset(Form BaseBed, float Forward = 30.0, float Sideward = 0.0, float Upward = 37.0, float Rotation = 0.0)
	Return Config.SetCustomBedOffset(BaseBed, Forward, Sideward, Upward, Rotation)
EndFunction

bool Function ClearCustomBedOffset(Form BaseBed)
	Return Config.ClearCustomBedOffset(BaseBed)
EndFunction

float[] Function GetBedOffsets(Form BaseBed)
	Return Config.GetBedOffsets(BaseBed)
EndFunction

sslThreadController Function GetController(int tid)
	Return SexLabInterface.ThreadQuest(tid) as sslThreadController
EndFunction

int Function FindActorController(Actor ActorRef)
	Return SexLabInterface.ThreadOfActor(ActorRef)
EndFunction

int Function FindPlayerController()
	Return SexLabInterface.ThreadOfActor(Game.GetPlayer())
EndFunction

sslThreadController Function GetActorController(Actor ActorRef)
	Return SexLabInterface.Controller(SexLabInterface.ThreadOfActor(ActorRef))
EndFunction

sslThreadController Function GetPlayerController()
	Return SexLabInterface.Controller(SexLabInterface.ThreadOfActor(Game.GetPlayer()))
EndFunction

Function TrackActor(Actor ActorRef, string Callback)
	ThreadLib.TrackActor(ActorRef, Callback)
EndFunction

Function UntrackActor(Actor ActorRef, string Callback)
	ThreadLib.UntrackActor(ActorRef, Callback)
EndFunction

Function TrackFaction(Faction FactionRef, string Callback)
	ThreadLib.TrackFaction(FactionRef, Callback)
EndFunction

Function UntrackFaction(Faction FactionRef, string Callback)
	ThreadLib.UntrackFaction(FactionRef, Callback)
EndFunction

Function SendTrackedEvent(Actor ActorRef, string Hook, int id = -1)
	ThreadLib.SendTrackedEvent(ActorRef, Hook, id)
EndFunction

bool Function IsActorTracked(Actor ActorRef)
	Return ThreadLib.IsActorTracked(ActorRef)
EndFunction

sslBaseAnimation[] Function GetAnimationsByTags(int ActorCount, string Tags, string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagSuppress, RequireAll, "", -1, -1, 0)
EndFunction

sslBaseAnimation[] Function GetAnimationsByType(int ActorCount, int Males = -1, int Females = -1, int StageCount = -1, bool Aggressive = false, bool Sexual = true)
	Return AnimSlots.GetByType(ActorCount, Males, Females, StageCount, Aggressive, Sexual)
EndFunction

sslBaseAnimation[] Function PickAnimationsByActors(Actor[] Positions, int Limit = 64, bool Aggressive = false)
	Return AnimSlots.PickByActors(Positions, Limit, Aggressive)
EndFunction

sslBaseAnimation[] Function GetAnimationsByDefault(int Males, int Females, bool IsAggressive = false, bool UsingBed = false, bool RestrictAggressive = true)
	Return AnimSlots.GetByDefault(Males, Females, IsAggressive, UsingBed, RestrictAggressive)
EndFunction

sslBaseAnimation[] Function GetAnimationsByDefaultTags(int Males, int Females, bool IsAggressive = false, bool UsingBed = false, bool RestrictAggressive = true, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return AnimSlots.GetByDefaultTags(Males, Females, IsAggressive, UsingBed, RestrictAggressive, Tags, TagsSuppressed, RequireAll)
EndFunction

sslBaseAnimation Function GetAnimationByName(string FindName)
	Return AnimSlots.GetByName(FindName)
EndFunction

sslBaseAnimation Function GetAnimationByRegistry(string Registry)
	Return AnimSlots.GetbyRegistrar(Registry)
EndFunction

int Function FindAnimationByName(string FindName)
	Return AnimSlots.FindByName(FindName)
EndFunction

int Function GetAnimationCount(bool IgnoreDisabled = true)
	Return AnimSlots.GetCount(IgnoreDisabled)
EndFunction

string Function MakeAnimationGenderTag(Actor[] Positions)
	Return ActorLib.MakeGenderTag(Positions)
EndFunction

string Function GetGenderTag(int Females = 0, int Males = 0, int Creatures = 0)
	Return ActorLib.GetGenderTag(Females, Males, Creatures)
EndFunction

sslBaseAnimation[] Function MergeAnimationLists(sslBaseAnimation[] List1, sslBaseAnimation[] List2)
	Return sslUtility.MergeAnimationLists(List1, List2)
EndFunction

sslBaseAnimation[] Function RemoveTagged(sslBaseAnimation[] Anims, string Tags)
	Return AnimSlots.RemoveTagged(Anims, Tags)
EndFunction

int Function CountTag(sslBaseAnimation[] Anims, string Tags)
	Return AnimSlots.CountTag(Anims, Tags)
EndFunction

int Function CountTagUsage(string Tags, bool IgnoreDisabled = true)
	Return AnimSlots.CountTagUsage(Tags, IgnoreDisabled)
EndFunction

int Function CountCreatureTagUsage(string Tags, bool IgnoreDisabled = true)
	Return SexLabInterface.SceneCount(-1, Tags, "", False, "", -1) - SexLabInterface.SceneCount(-1, Tags, "", False, "", 0)
EndFunction

string[] Function GetAllAnimationTags(int ActorCount = -1, bool IgnoreDisabled = true)
	Return AnimSlots.GetAllTags(ActorCount, IgnoreDisabled)
EndFunction

string[] Function GetAllAnimationTagsInArray(sslBaseAnimation[] List)
	Return sslUtility.GetAllAnimationTagsInArray(List)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByRace(int ActorCount, Race RaceRef)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, SexLabInterface.RaceKey(RaceRef), -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByRaceTags(int ActorCount, Race RaceRef, string Tags, string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagSuppress, RequireAll, SexLabInterface.RaceKey(RaceRef), -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByRaceGenders(int ActorCount, Race RaceRef, int MaleCreatures = 0, int FemaleCreatures = 0, bool ForceUse = false)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, SexLabInterface.RaceKey(RaceRef), -1, -1, MaleCreatures + FemaleCreatures)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByRaceGendersTags(int ActorCount, Race RaceRef, int MaleCreatures = 0, int FemaleCreatures = 0, string Tags, string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagSuppress, RequireAll, SexLabInterface.RaceKey(RaceRef), -1, -1, MaleCreatures + FemaleCreatures)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByRaceKey(int ActorCount, string RaceKey)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, RaceKey, -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByRaceKeyTags(int ActorCount, string RaceKey, string Tags, string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagSuppress, RequireAll, RaceKey, -1, -1, -1)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByActors(int ActorCount, Actor[] Positions)
	Return SexLabInterface.FindAnims(ActorCount, "", "", True, SexLabInterface.CreatureKeyOf(Positions), -1, -1, SexLabInterface.CountGender(Positions, 2))
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByActorsTags(int ActorCount, Actor[] Positions, string Tags, string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagSuppress, RequireAll, SexLabInterface.CreatureKeyOf(Positions), -1, -1, SexLabInterface.CountGender(Positions, 2))
EndFunction

sslBaseAnimation Function GetCreatureAnimationByName(string FindName)
	String sceneId = SexLabInterface.SceneByName(FindName)
	If sceneId == ""
		Return None
	EndIf
	Return SexLabInterface.MakeSceneProxy(sceneId, "", "", True)
EndFunction

sslBaseAnimation Function GetCreatureAnimationByRegistry(string Registry)
	String sceneId = SexLabInterface.SceneByName(Registry)
	If sceneId == ""
		Return None
	EndIf
	Return SexLabInterface.MakeSceneProxy(sceneId, "", "", True)
EndFunction

bool Function HasCreatureRaceAnimation(Race CreatureRace, int ActorCount = -1, int Gender = -1)
	Return SexLabInterface.SceneCount(ActorCount, "", "", True, SexLabInterface.RaceKey(CreatureRace), -1) > 0
EndFunction

bool Function HasCreatureRaceKeyAnimation(string RaceKey, int ActorCount = -1, int Gender = -1)
	Return SexLabInterface.SceneCount(ActorCount, "", "", True, RaceKey, -1) > 0
EndFunction

bool Function AllowedCreature(Race CreatureRace)
	Return SexLabInterface.RaceKey(CreatureRace) != ""
EndFunction

bool Function AllowedCreatureCombination(Race CreatureRace, Race CreatureRace2)
	String a = SexLabInterface.RaceKey(CreatureRace)
	Return a != "" && a == SexLabInterface.RaceKey(CreatureRace2)
EndFunction

string[] Function GetAllCreatureAnimationTags(int ActorCount = -1, bool IgnoreDisabled = true)
	Return SexLabInterface.SceneAllTags(ActorCount, True, False)
EndFunction

string[] Function GetAllBothAnimationTags(int ActorCount = -1, bool IgnoreDisabled = true)
	Return SexLabInterface.SceneAllTags(ActorCount, True, True)
EndFunction

sslBaseVoice Function PickVoice(Actor ActorRef)
	Return VoiceSlots.PickVoice(ActorRef)
EndFunction

sslBaseVoice Function GetVoice(Actor ActorRef)
	Return VoiceSlots.PickVoice(ActorRef)
EndFunction

Function SaveVoice(Actor ActorRef, sslBaseVoice Saving)
	VoiceSlots.SaveVoice(ActorRef, Saving)
EndFunction

Function ForgetVoice(Actor ActorRef)
	VoiceSlots.ForgetVoice(ActorRef)
EndFunction

sslBaseVoice Function GetSavedVoice(Actor ActorRef)
	Return VoiceSlots.GetSaved(ActorRef)
EndFunction

bool Function HasCustomVoice(Actor ActorRef)
	Return VoiceSlots.HasCustomVoice(ActorRef)
EndFunction

sslBaseVoice Function GetVoiceByGender(int Gender)
	Return VoiceSlots.PickGender(Gender)
EndFunction

sslBaseVoice[] Function GetVoicesByGender(int Gender)
	Return VoiceSlots.GetAllGender(Gender)
EndFunction

sslBaseVoice Function GetVoiceByName(string FindName)
	Return VoiceSlots.GetByName(FindName)
EndFunction

int Function FindVoiceByName(string FindName)
	Return VoiceSlots.FindByName(FindName)
EndFunction

sslBaseVoice Function GetVoiceBySlot(int slot)
	Return VoiceSlots.GetBySlot(slot)
EndFunction

sslBaseVoice Function GetVoiceByTags(string Tags, string TagSuppress = "", bool RequireAll = true)
	Return VoiceSlots.GetByTags(Tags, TagSuppress, RequireAll)
EndFunction

sslBaseVoice[] Function GetVoicesByTags(string Tags, string TagSuppress = "", bool RequireAll = true)
	Return VoiceSlots.GetAllByTags(Tags, TagSuppress, RequireAll)
EndFunction

sslBaseExpression Function PickExpression(Actor ActorRef, Actor VictimRef = none)
	Return ExpressionSlots.PickExpression(ActorRef, VictimRef)
EndFunction

sslBaseExpression Function PickExpressionByStatus(Actor ActorRef, bool IsVictim = false, bool IsAggressor = false)
	Return ExpressionSlots.PickByStatus(ActorRef, IsVictim, IsAggressor)
EndFunction

sslBaseExpression[] Function GetExpressionsByStatus(Actor ActorRef, bool IsVictim = false, bool IsAggressor = false)
	Return ExpressionSlots.GetByStatus(ActorRef, IsVictim, IsAggressor)
EndFunction

sslBaseExpression Function PickExpressionsByTag(Actor ActorRef, string Tag)
	Return ExpressionSlots.RandomByTag(Tag, SexLabInterface.Gender(ActorRef) != 0)
EndFunction

sslBaseExpression[] Function GetExpressionsByTag(Actor ActorRef, string Tag)
	Return ExpressionSlots.GetByTag(Tag, SexLabInterface.Gender(ActorRef) != 0)
EndFunction

sslBaseExpression Function GetExpressionByName(string findName)
	Return ExpressionSlots.GetByName(findName)
EndFunction

int Function FindExpressionByName(string findName)
	Return ExpressionSlots.FindByName(findName)
EndFunction

sslBaseExpression Function GetExpressionBySlot(int slot)
	Return ExpressionSlots.GetBySlot(slot)
EndFunction

Function OpenMouth(Actor ActorRef)
	sslBaseExpression.OpenMouth(ActorRef)
EndFunction

Function CloseMouth(Actor ActorRef)
	sslBaseExpression.CloseMouth(ActorRef)
EndFunction

bool Function IsMouthOpen(Actor ActorRef)
	Return sslBaseExpression.IsMouthOpen(ActorRef)
EndFunction

float[] Function GetCurrentMFG(Actor ActorRef)
	Return sslBaseExpression.GetCurrentMFG(ActorRef)
EndFunction

Function ClearMFG(Actor ActorRef)
	sslBaseExpression.ClearMFG(ActorRef)
EndFunction

Function ClearPhoneme(Actor ActorRef)
	sslBaseExpression.ClearPhoneme(ActorRef)
EndFunction

Function ClearModifier(Actor ActorRef)
	sslBaseExpression.ClearModifier(ActorRef)
EndFunction

Function ApplyPresetFloats(Actor ActorRef, float[] Preset)
	sslBaseExpression.ApplyPresetFloats(ActorRef, Preset)
EndFunction

int Function GetEnjoyment(int tid, Actor ActorRef)
	Return OActor.GetExcitement(ActorRef) as Int
EndFunction

bool Function IsVictim(int tid, Actor ActorRef)
	Return ActorRef && SexLabInterface.ThreadVictim(tid) == ActorRef
EndFunction

bool Function IsAggressor(int tid, Actor ActorRef)
	sslThreadController thread = GetController(tid)
	Return thread && thread.IsAggressor(ActorRef)
EndFunction

bool Function IsUsingStrapon(int tid, Actor ActorRef)
	sslThreadController thread = GetController(tid)
	Return thread && thread.IsUsingStrapon(ActorRef)
EndFunction

bool Function PregnancyRisk(int tid, Actor ActorRef, bool AllowFemaleCum = false, bool AllowCreatureCum = false)
	sslThreadController thread = GetController(tid)
	Return thread && thread.PregnancyRisk(ActorRef, AllowFemaleCum, AllowCreatureCum)
EndFunction

int Function RegisterStat(string Name, string Value, string Prepend = "", string Append = "")
	Return Stats.RegisterStat(Name, Value, Prepend, Append)
EndFunction

Function Alter(string Name, string NewName = "", string Value = "", string Prepend = "", string Append = "")
	Stats.Alter(Name, NewName, Value, Prepend, Append)
EndFunction

int Function FindStat(string Name)
	Return Stats.FindStat(Name)
EndFunction

string Function GetActorStat(Actor ActorRef, string Name)
	Return Stats.GetStat(ActorRef, Name)
EndFunction

int Function GetActorStatInt(Actor ActorRef, string Name)
	Return Stats.GetStatInt(ActorRef, Name)
EndFunction

float Function GetActorStatFloat(Actor ActorRef, string Name)
	Return Stats.GetStatFloat(ActorRef, Name)
EndFunction

string Function SetActorStat(Actor ActorRef, string Name, string Value)
	Stats.SetStat(ActorRef, Name, Value)
	Return Value
EndFunction

int Function ActorAdjustBy(Actor ActorRef, string Name, int AdjustBy)
	Return Stats.AdjustBy(ActorRef, Name, AdjustBy)
EndFunction

string Function GetActorStatFull(Actor ActorRef, string Name)
	Return Stats.GetStatFull(ActorRef, Name)
EndFunction

string Function GetStatFull(string Name)
	Return Stats.GetStatFull(PlayerRef, Name)
EndFunction

string Function GetStat(string Name)
	Return Stats.GetStat(PlayerRef, Name)
EndFunction

int Function GetStatInt(string Name)
	Return Stats.GetStatInt(PlayerRef, Name)
EndFunction

float Function GetStatFloat(string Name)
	Return Stats.GetStatFloat(PlayerRef, Name)
EndFunction

string Function SetStat(string Name, string Value)
	Stats.SetStat(PlayerRef, Name, Value)
	Return Value
EndFunction

int Function AdjustBy(string Name, int AdjustBy)
	Return Stats.AdjustBy(PlayerRef, Name, AdjustBy)
EndFunction

int Function CalcSexuality(bool IsFemale, int males, int females)
	Return Stats.CalcSexuality(IsFemale, males, females)
EndFunction

int Function CalcLevel(float total, float curve = 0.65)
	Return Stats.CalcLevel(total, curve)
EndFunction

string Function ParseTime(int time)
	Return Stats.ParseTime(time)
EndFunction

int Function PlayerSexCount(Actor ActorRef)
	Return Stats.PlayerSexCount(ActorRef)
EndFunction

bool Function HadPlayerSex(Actor ActorRef)
	Return Stats.HadPlayerSex(ActorRef)
EndFunction

Actor Function MostUsedPlayerSexPartner()
	Return Stats.MostUsedPlayerSexPartner()
EndFunction

Actor[] Function MostUsedPlayerSexPartners(int MaxActors = 5)
	Return Stats.MostUsedPlayerSexPartners(MaxActors)
EndFunction

Actor Function LastSexPartner(Actor ActorRef)
	Return Stats.LastSexPartner(ActorRef)
EndFunction

bool Function HasHadSexTogether(Actor ActorRef1, Actor ActorRef2)
	Return Stats.HasHadSexTogether(ActorRef1, ActorRef2)
EndFunction

Actor Function LastAggressor(Actor ActorRef)
	Return Stats.LastAggressor(ActorRef)
EndFunction

bool Function WasVictimOf(Actor VictimRef, Actor AggressorRef)
	Return Stats.WasVictimOf(VictimRef, AggressorRef)
EndFunction

Actor Function LastVictim(Actor ActorRef)
	Return Stats.LastVictim(ActorRef)
EndFunction

bool Function WasAggressorTo(Actor AggressorRef, Actor VictimRef)
	Return Stats.WasAggressorTo(AggressorRef, VictimRef)
EndFunction

float Function AdjustPurity(Actor ActorRef, float amount)
	Return Stats.AdjustPurity(ActorRef, amount)
EndFunction

Function SetSexuality(Actor ActorRef, int amount)
	SexLabStatistics.SetStatistic(ActorRef, 16, amount as Float)
EndFunction

Function SetSexualityStraight(Actor ActorRef)
	SexLabStatistics.SetSexuality(ActorRef, 0)
EndFunction

Function SetSexualityBisexual(Actor ActorRef)
	SexLabStatistics.SetSexuality(ActorRef, 2)
EndFunction

Function SetSexualityGay(Actor ActorRef)
	SexLabStatistics.SetSexuality(ActorRef, 1)
EndFunction

int Function GetSexuality(Actor ActorRef)
	Return Stats.GetSexuality(ActorRef)
EndFunction

string Function GetSexualityTitle(Actor ActorRef)
	Return Stats.GetSexualityTitle(ActorRef)
EndFunction

string Function GetSkillTitle(Actor ActorRef, string Skill)
	Return Stats.GetSkillTitle(ActorRef, Skill)
EndFunction

int Function GetSkill(Actor ActorRef, string Skill)
	Return Stats.GetSkill(ActorRef, Skill)
EndFunction

int Function GetSkillLevel(Actor ActorRef, string Skill)
	Return Stats.GetSkillLevel(ActorRef, Skill)
EndFunction

float Function GetPurity(Actor ActorRef)
	Return Stats.GetPurity(ActorRef)
EndFunction

int Function GetPurityLevel(Actor ActorRef)
	Return Stats.GetPurityLevel(ActorRef)
EndFunction

string Function GetPurityTitle(Actor ActorRef)
	Return Stats.GetPurityTitle(ActorRef)
EndFunction

bool Function IsPure(Actor ActorRef)
	Return Stats.IsPure(ActorRef)
EndFunction

bool Function IsLewd(Actor ActorRef)
	Return Stats.IsLewd(ActorRef)
EndFunction

bool Function IsStraight(Actor ActorRef)
	Return Stats.IsStraight(ActorRef)
EndFunction

bool Function IsBisexual(Actor ActorRef)
	Return Stats.IsBisexual(ActorRef)
EndFunction

bool Function IsGay(Actor ActorRef)
	Return Stats.IsGay(ActorRef)
EndFunction

int Function SexCount(Actor ActorRef)
	Return Stats.SexCount(ActorRef)
EndFunction

bool Function HadSex(Actor ActorRef)
	Return Stats.HadSex(ActorRef)
EndFunction

float Function LastSexGameTime(Actor ActorRef)
	Return Stats.LastSexGameTime(ActorRef)
EndFunction

float Function DaysSinceLastSex(Actor ActorRef)
	Return Stats.DaysSinceLastSex(ActorRef)
EndFunction

float Function HoursSinceLastSex(Actor ActorRef)
	Return Stats.HoursSinceLastSex(ActorRef)
EndFunction

float Function MinutesSinceLastSex(Actor ActorRef)
	Return Stats.MinutesSinceLastSex(ActorRef)
EndFunction

float Function SecondsSinceLastSex(Actor ActorRef)
	Return Stats.SecondsSinceLastSex(ActorRef)
EndFunction

string Function LastSexTimerString(Actor ActorRef)
	Return Stats.LastSexTimerString(ActorRef)
EndFunction

float Function LastSexRealTime(Actor ActorRef)
	Return Stats.LastSexRealTime(ActorRef)
EndFunction

float Function DaysSinceLastSexRealTime(Actor ActorRef)
	Return Stats.DaysSinceLastSexRealTime(ActorRef)
EndFunction

float Function HoursSinceLastSexRealTime(Actor ActorRef)
	Return Stats.HoursSinceLastSexRealTime(ActorRef)
EndFunction

float Function MinutesSinceLastSexRealTime(Actor ActorRef)
	Return Stats.MinutesSinceLastSexRealTime(ActorRef)
EndFunction

float Function SecondsSinceLastSexRealTime(Actor ActorRef)
	Return Stats.SecondsSinceLastSexRealTime(ActorRef)
EndFunction

string Function LastSexTimerStringRealTime(Actor ActorRef)
	Return Stats.LastSexTimerStringRealTime(ActorRef)
EndFunction

float Function AdjustPlayerPurity(float amount)
	Return Stats.AdjustPurity(PlayerRef, amount)
EndFunction

int Function GetPlayerPurityLevel()
	Return Stats.GetPurityLevel(PlayerRef)
EndFunction

string Function GetPlayerPurityTitle()
	Return Stats.GetPurityTitle(PlayerRef)
EndFunction

string Function GetPlayerSexualityTitle()
	Return Stats.GetSexualityTitle(PlayerRef)
EndFunction

int Function GetPlayerSkillLevel(string Skill)
	Return Stats.GetSkillLevel(PlayerRef, Skill)
EndFunction

string Function GetPlayerSkillTitle(string Skill)
	Return Stats.GetSkillTitle(PlayerRef, Skill)
EndFunction

sslBaseAnimation Function RegisterAnimation(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return AnimSlots.RegisterAnimation(Registrar, CallbackForm, CallbackAlias)
EndFunction

sslBaseAnimation Function RegisterCreatureAnimation(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return SexLabInterface.MakeRequest(0, "", "", True)
EndFunction

sslBaseVoice Function RegisterVoice(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return VoiceSlots.RegisterVoice(Registrar, CallbackForm, CallbackAlias)
EndFunction

sslBaseExpression Function RegisterExpression(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return ExpressionSlots.RegisterExpression(Registrar, CallbackForm, CallbackAlias)
EndFunction

sslBaseAnimation Function NewAnimationObject(string Token, Form Owner)
	Return Factory.NewAnimation(Token, Owner)
EndFunction

sslBaseVoice Function NewVoiceObject(string Token, Form Owner)
	Return Factory.NewVoice(Token, Owner)
EndFunction

sslBaseExpression Function NewExpressionObject(string Token, Form Owner)
	Return Factory.NewExpression(Token, Owner)
EndFunction

sslBaseAnimation Function GetSetAnimationObject(string Token, string Callback, Form Owner)
	Return Factory.GetSetAnimation(Token, Callback, Owner)
EndFunction

sslBaseVoice Function GetSetVoiceObject(string Token, string Callback, Form Owner)
	Return Factory.GetSetVoice(Token, Callback, Owner)
EndFunction

sslBaseExpression Function GetSetExpressionObject(string Token, string Callback, Form Owner)
	Return Factory.GetSetExpression(Token, Callback, Owner)
EndFunction

sslBaseAnimation Function NewAnimationObjectCopy(string Token, sslBaseAnimation CopyFrom, Form Owner)
	Return Factory.NewAnimationCopy(Token, CopyFrom, Owner)
EndFunction

sslBaseVoice Function NewVoiceObjectCopy(string Token, sslBaseVoice CopyFrom, Form Owner)
	Return Factory.NewVoiceCopy(Token, CopyFrom, Owner)
EndFunction

sslBaseExpression Function NewExpressionObjectCopy(string Token, sslBaseExpression CopyFrom, Form Owner)
	Return Factory.NewExpressionCopy(Token, CopyFrom, Owner)
EndFunction

sslBaseAnimation Function GetAnimationObject(string Token)
	Return Factory.GetAnimation(Token)
EndFunction

sslBaseVoice Function GetVoiceObject(string Token)
	Return Factory.GetVoice(Token)
EndFunction

sslBaseExpression Function GetExpressionObject(string Token)
	Return Factory.GetExpression(Token)
EndFunction

sslBaseAnimation[] Function GetOwnerAnimations(Form Owner)
	Return Factory.GetOwnerAnimations(Owner)
EndFunction

sslBaseVoice[] Function GetOwnerVoices(Form Owner)
	Return Factory.GetOwnerVoices(Owner)
EndFunction

sslBaseExpression[] Function GetOwnerExpressions(Form Owner)
	Return Factory.GetOwnerExpressions(Owner)
EndFunction

bool Function HasAnimationObject(string Token)
	Return Factory.HasAnimation(Token)
EndFunction

bool Function HasVoiceObject(string Token)
	Return Factory.HasVoice(Token)
EndFunction

bool Function HasExpressionObject(string Token)
	Return Factory.HasExpression(Token)
EndFunction

bool Function ReleaseAnimationObject(string Token)
	Return Factory.ReleaseAnimation(Token)
EndFunction

bool Function ReleaseVoiceObject(string Token)
	Return Factory.ReleaseVoice(Token)
EndFunction

bool Function ReleaseExpressionObject(string Token)
	Return Factory.ReleaseExpression(Token)
EndFunction

int Function ReleaseOwnerAnimations(Form Owner)
	Return Factory.ReleaseOwnerAnimations(Owner)
EndFunction

int Function ReleaseOwnerVoices(Form Owner)
	Return Factory.ReleaseOwnerVoices(Owner)
EndFunction

int Function ReleaseOwnerExpressions(Form Owner)
	Return Factory.ReleaseOwnerExpressions(Owner)
EndFunction

sslBaseAnimation Function MakeAnimationRegistered(string Token)
	Return Factory.MakeAnimationRegistered(Token)
EndFunction

sslBaseVoice Function MakeVoiceRegistered(string Token)
	Return Factory.MakeVoiceRegistered(Token)
EndFunction

sslBaseExpression Function MakeExpressionRegistered(string Token)
	Return Factory.MakeExpressionRegistered(Token)
EndFunction

bool Function RemoveRegisteredAnimation(string Registrar)
	Return AnimSlots.UnregisterAnimation(Registrar)
EndFunction

bool Function RemoveRegisteredCreatureAnimation(string Registrar)
	String id = SexLabInterface.SceneByName(Registrar)
	If id == ""
		Return False
	EndIf
	SexLabInterface.SetSceneEnabled(id, False)
	Return True
EndFunction

bool Function RemoveRegisteredVoice(string Registrar)
	Return VoiceSlots.UnregisterVoice(Registrar)
EndFunction

bool Function RemoveRegisteredExpression(string Registrar)
	Return ExpressionSlots.UnregisterExpression(Registrar)
EndFunction

Actor[] Function MakeActorArray(Actor Actor1 = none, Actor Actor2 = none, Actor Actor3 = none, Actor Actor4 = none, Actor Actor5 = none)
	Return SexLabUtil.MakeActorArray(Actor1, Actor2, Actor3, Actor4, Actor5)
EndFunction

sslThreadController Function HookController(string argString)
	Return SexLabInterface.ThreadQuest(argString as Int) as sslThreadController
EndFunction

sslBaseAnimation Function HookAnimation(string argString)
	Return SexLabInterface.ThreadAnimation(argString as Int)
EndFunction

int Function HookStage(string argString)
	Return SexLabInterface.ThreadStage(argString as Int)
EndFunction

Actor Function HookVictim(string argString)
	Return SexLabInterface.ThreadVictim(argString as Int)
EndFunction

Actor[] Function HookActors(string argString)
	Return SexLabInterface.ThreadActors(argString as Int)
EndFunction

float Function HookTime(string argString)
	sslThreadController thread = GetController(argString as Int)
	If !thread
		Return 0.0
	EndIf
	Return thread.GetTimeTotal()
EndFunction

bool Function HasCreatureAnimation(Race CreatureRace, int Gender = -1)
	Return SexLabInterface.SceneCount(-1, "", "", True, SexLabInterface.RaceKey(CreatureRace), -1) > 0
EndFunction

sslBaseAnimation[] Function GetAnimationsByTag(int ActorCount, string Tag1, string Tag2 = "", string Tag3 = "", string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, sslUtility.MakeArgs(",", Tag1, Tag2, Tag3), TagSuppress, RequireAll, "", -1, -1, 0)
EndFunction

sslBaseAnimation[] Function GetCreatureAnimationsByTags(int ActorCount, string Tags, string TagSuppress = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagSuppress, RequireAll, "", -1, -1, -1)
EndFunction

sslBaseVoice Function GetVoiceByTag(string Tag1, string Tag2 = "", string TagSuppress = "", bool RequireAll = true)
	Return VoiceSlots.GetByTags(sslUtility.MakeArgs(",", Tag1, Tag2), TagSuppress, RequireAll)
EndFunction

Function ApplyCum(Actor ActorRef, int CumID)
	ActorLib.ApplyCum(ActorRef, CumID)
EndFunction

form Function StripWeapon(Actor ActorRef, bool RightHand = true)
	If !ActorRef
		Return None
	EndIf
	Form held = ActorRef.GetEquippedObject(RightHand as Int)
	If held
		ActorRef.UnequipItem(held, False, True)
	EndIf
	Return held
EndFunction

sslBaseExpression Function RandomExpressionByTag(string Tag)
	Return ExpressionSlots.RandomByTag(Tag)
EndFunction

Function ApplyPreset(Actor ActorRef, int[] Preset)
	sslBaseExpression.ApplyPreset(ActorRef, Preset)
EndFunction

bool Function IsImpure(Actor ActorRef)
	Return Stats.IsLewd(ActorRef)
EndFunction

int Function GetPlayerStatLevel(string Skill)
	Return Stats.GetSkillLevel(PlayerRef, Skill)
EndFunction

Function Setup()
EndFunction

Function Log(string Log, string Type = "NOTICE")
	Debug.Trace("[SexLab] " + Type + ": " + Log)
EndFunction

SexLabThread Function StartScene(Actor[] akPositions, String asTags, Actor akSubmissive = none, ObjectReference akCenter = none, int aiFurniture = 1, String asHook = "")
	Actor[] subs = SexLabInterface.ActorsOfSize(0)
	If akSubmissive
		subs = sslUtility.PushActor(akSubmissive, subs)
	EndIf
	Return StartSceneA(akPositions, asTags, subs, akCenter, aiFurniture, asHook)
EndFunction

SexLabThread Function StartSceneA(Actor[] akPositions, String asTags, Actor[] akSubmissives, ObjectReference akCenter = none, int aiFurniture = 1, String asHook = "")
	sslThreadModel thread = NewThread()
	If !thread || !akPositions
		Return None
	EndIf
	If !thread.AddActorsA(akPositions, akSubmissives)
		thread.Initialize()
		Return None
	EndIf
	thread.SetAnimations(SexLabInterface.RequestFromTags(akPositions.Length, asTags))
	thread.SetFurnitureStatus(aiFurniture)
	thread.SetHook(asHook)
	Return thread.StartThread()
EndFunction

SexLabThread Function StartSceneEx(Actor[] akPositions, String[] asScenes, Actor akSubmissive = none, String asContext = "",      ObjectReference akCenter = none, int aiFurniture = 1, String asHook = "")
	Actor[] subs = SexLabInterface.ActorsOfSize(0)
	If akSubmissive
		subs = sslUtility.PushActor(akSubmissive, subs)
	EndIf
	Return StartSceneImpl(akPositions, asScenes, asContext, subs, akCenter, aiFurniture, asHook)
EndFunction

SexLabThread Function StartSceneExA(Actor[] akPositions, String[] asScenes, Actor[] akSubmissives, String asContext = "",      ObjectReference akCenter = none, int aiFurniture = 1, String asHook = "")
	Return StartSceneImpl(akPositions, asScenes, asContext, akSubmissives, akCenter, aiFurniture, asHook)
EndFunction

SexLabThread Function StartSceneQuick(Actor akActor1, Actor akActor2 = none, Actor akActor3 = none, Actor akActor4 = none, Actor akActor5 = none,                                          Actor akSubmissive = none, String asTags = "", String asHook = "")
	Return StartScene(SexLabUtil.MakeActorArray(akActor1, akActor2, akActor3, akActor4, akActor5), asTags, akSubmissive, None, 1, asHook)
EndFunction

SexLabThread Function GetThread(int aiThreadID)
	Return ThreadSlots.GetThread(aiThreadID)
EndFunction

SexLabThread Function GetThreadByActor(Actor akActor)
	Return ThreadSlots.GetThreadByActor(akActor)
EndFunction

bool Function RegisterHook(SexLabThreadHook akHook)
	If !akHook
		Return False
	EndIf
	SexLabInterface.RegisterHook(akHook, True)
	Return True
EndFunction

bool Function UnregisterHook(SexLabThreadHook akHook)
	If !akHook
		Return False
	EndIf
	SexLabInterface.RegisterHook(akHook, False)
	Return True
EndFunction

bool Function IsHooked(SexLabThreadHook akHook)
	Return akHook && SexLabInterface.AliasIndex(SexLabInterface.RegisteredHooks(), akHook) >= 0
EndFunction

int Function GetSex(Actor akActor)
	Return SexLabUtil.GetSex(akActor)
EndFunction

int[] Function GetSexAll(Actor[] akPositions)
	Return sslActorLibrary.GetSexAll(akPositions)
EndFunction

Function TreatAsSex(Actor akActor, int aiSexTag)
	ActorLib.TreatAsSex(akActor, aiSexTag)
EndFunction

Function TreatAsFuta(Actor ActorRef)
	ActorLib.TreatAsSex(ActorRef, 2)
EndFunction

Function ClearForcedSex(Actor akActor)
	ActorLib.ClearForcedSex(akActor)
EndFunction

int[] Function CountSexAll(Actor[] akPositions)
	Return sslActorLibrary.CountSexAll(akPositions)
EndFunction

int Function CountMale(Actor[] akPositions)
	Return sslActorLibrary.CountMale(akPositions)
EndFunction

int Function CountFemale(Actor[] akPositions)
	Return sslActorLibrary.CountFemale(akPositions)
EndFunction

int Function CountFuta(Actor[] akPositions)
	Return sslActorLibrary.CountFuta(akPositions)
EndFunction

int Function CountCreatures(Actor[] akPositions)
	Return sslActorLibrary.CountCreatures(akPositions)
EndFunction

int Function CountCrtMale(Actor[] akPositions)
	Return sslActorLibrary.CountCrtMale(akPositions)
EndFunction

int Function CountCrtFemale(Actor[] akPositions)
	Return sslActorLibrary.CountCrtFemale(akPositions)
EndFunction

Function AddCumFx(Actor akActor, int aiType)
	ActorLib.AddCumFx(akActor, aiType)
EndFunction

Function AddCumFxLayers(Actor akActor, int aiType, int aiLayers)
	Int i = 0
	While i < aiLayers
		ActorLib.AddCumFx(akActor, aiType)
		i += 1
	EndWhile
EndFunction

Function RemoveCumFx(Actor akActor, int aiType = -1)
	ActorLib.RemoveCumFx(akActor, aiType)
EndFunction

int Function CountCumFx(Actor ActorRef, int aiType = -1)
	Return ActorLib.CountCumFx(ActorRef, aiType)
EndFunction

Function LoadStraponEx(Armor akStrapon)
	Config.LoadStraponEx(akStrapon)
EndFunction

String Function SelectVoice(Actor akActor)
	Return sslVoiceSlots.SelectVoice(akActor)
EndFunction

String Function SelectVoiceByTags(Actor akActor, String asTags)
	Return sslVoiceSlots.SelectVoiceByTags(akActor, asTags)
EndFunction

String Function SelectVoiceByTagsA(Actor akActor, String[] asTags)
	Return sslVoiceSlots.SelectVoiceByTagsA(akActor, asTags)
EndFunction

Function StoreVoice(Actor akActor, String asVoice)
	sslVoiceSlots.StoreVoice(akActor, asVoice)
EndFunction

bool Function HasStoredVoice(Actor akActor)
	Return sslVoiceSlots.GetSavedVoice(akActor) != ""
EndFunction

String Function GetStoredVoice(Actor akActor)
	Return sslVoiceSlots.GetSavedVoice(akActor)
EndFunction

Function ClearVoice(Actor akActor)
	sslVoiceSlots.DeleteVoice(akActor)
EndFunction

Actor[] Function SortActorsByScene(String asSceneID, Actor[] akPositions, Actor[] akSubmissives)
	SexlabRegistry.SortBySceneA(akPositions, akSubmissives, asSceneID)
	Return akPositions
EndFunction

SexLabThread Function StartSceneImpl(Actor[] akPositions, String[] asScenes, String asContext, Actor[] akSubmissive, ObjectReference akCenter, int aiFurniture, String asHook)
	sslThreadModel thread = NewThread()
	If !thread
		Return None
	EndIf
	If !thread.AddActorsA(akPositions, akSubmissive)
		thread.Initialize()
		Return None
	EndIf
	If asScenes && asScenes.Length > 0
		thread.SetScenes(asScenes)
	EndIf
	String[] contexts = StringUtil.Split(asContext, ",")
	Int i = 0
	While i < contexts.Length
		thread.AddContext(sslUtility.Trim(contexts[i]))
		i += 1
	EndWhile
	thread.SetFurnitureStatus(aiFurniture)
	thread.SetHook(asHook)
	Return thread.StartThread()
EndFunction

Function LogDisabled(String asFunc)
EndFunction

