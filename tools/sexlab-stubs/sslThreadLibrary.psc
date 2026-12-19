Scriptname sslThreadLibrary extends sslSystemLibrary

FormList Property BedsList auto hidden

FormList Property DoubleBedsList auto hidden

FormList Property BedRollsList auto hidden

Keyword Property FurnitureBedRoll auto hidden

int Property BedType_None = 0 AutoReadOnly

int Property BedType_BedRoll = 1 AutoReadOnly

int Property BedType_Single = 2 AutoReadOnly

int Property BedType_Double = 3 AutoReadOnly

bool Function CheckActor(Actor CheckRef, int CheckGender = -1)
	If !SexLabInterface.IsValidActor(CheckRef)
		Return False
	EndIf
	Return CheckGender < 0 || SexLabInterface.Gender(CheckRef) == CheckGender
EndFunction

Actor Function FindAvailableActor(ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, string RaceKey = "")
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, RaceKey, None, True, 0, True)
EndFunction

Actor Function FindAvailableActorInFaction(Faction FactionRef, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, bool HasFaction = True, string RaceKey = "", bool JustSameFloor = False)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, RaceKey, FactionRef, HasFaction, 0, True)
EndFunction

Actor Function FindAvailableActorWornForm(int slotMask, ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, bool AvoidNoStripKeyword = True, bool HasWornForm = True, string RaceKey = "", bool JustSameFloor = False)
	Return SexLabInterface.FindOne(CenterRef, Radius, FindGender, IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, RaceKey, None, True, slotMask, HasWornForm)
EndFunction

Actor[] Function FindAvailablePartners(actor[] Positions, int total, int males = -1, int females = -1, float radius = 10000.0)
	Actor[] out = Positions
	If !out
		out = SexLabInterface.ActorsOfSize(0)
	EndIf
	Int need = total - out.Length
	If need <= 0 || !Positions || Positions.Length == 0
		Return out
	EndIf
	Int wantMales = males
	Int wantFemales = females
	Actor[] found = SexLabInterface.FindActors(Positions[0], radius, -1, Positions, "", None, True, 0, True)
	Int i = 0
	While i < found.Length && need > 0
		Int g = SexLabInterface.Gender(found[i])
		Bool take = True
		If g == 0 && wantMales == 0
			take = False
		ElseIf g == 1 && wantFemales == 0
			take = False
		EndIf
		If take
			out = sslUtility.PushActor(found[i], out)
			need -= 1
			If g == 0 && wantMales > 0
				wantMales -= 1
			ElseIf g == 1 && wantFemales > 0
				wantFemales -= 1
			EndIf
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

Actor[] Function FindAnimationPartners(sslBaseAnimation Animation, ObjectReference CenterRef, float Radius = 5000.0, Actor IncludedRef1 = none, Actor IncludedRef2 = none, Actor IncludedRef3 = none, Actor IncludedRef4 = none)
	Actor[] out = SexLabUtil.MakeActorArray(IncludedRef1, IncludedRef2, IncludedRef3, IncludedRef4)
	Int want = 2
	If Animation && Animation.PositionCount > 0
		want = Animation.PositionCount
	EndIf
	Int need = want - out.Length
	If need <= 0
		Return out
	EndIf
	Actor[] found = SexLabInterface.FindActors(CenterRef, Radius, -1, out, "", None, True, 0, True)
	Int i = 0
	While i < found.Length && need > 0
		out = sslUtility.PushActor(found[i], out)
		need -= 1
		i += 1
	EndWhile
	Return out
EndFunction

Actor[] Function SortActors(Actor[] Positions, bool FemaleFirst = true)
	Return SexLabInterface.SortByGender(Positions, FemaleFirst)
EndFunction

bool Function IsLesserGender(int i, int n)
	Return i < n
EndFunction

Actor[] Function SortActors_Legacy(Actor[] Positions, bool FemaleFirst = true)
	Return SexLabInterface.SortByGender(Positions, FemaleFirst)
EndFunction

Actor[] Function SortActorsByAnimation(actor[] Positions, sslBaseAnimation Animation = none)
	Return Positions
EndFunction

int Function FindNext(Actor[] Positions, sslBaseAnimation Animation, int offset, bool FindCreature)
	Return -1
EndFunction

Actor[] Function SortCreatures(actor[] Positions, sslBaseAnimation Animation = none)
	Return Positions
EndFunction

bool Function IsBedRoll(ObjectReference BedRef)
	Return SexLabInterface.FurnitureIsA(BedRef, "bedroll")
EndFunction

bool Function IsDoubleBed(ObjectReference BedRef)
	Return SexLabInterface.FurnitureIsA(BedRef, "doublebed")
EndFunction

bool Function IsSingleBed(ObjectReference BedRef)
	Return SexLabInterface.FurnitureIsA(BedRef, "singlebed")
EndFunction

int Function GetBedType(ObjectReference BedRef)
	Return GetBedTypeImpl(BedRef)
EndFunction

bool Function IsBedAvailable(ObjectReference BedRef)
	Return BedRef && !BedRef.IsDisabled() && !BedRef.IsFurnitureInUse(True)
EndFunction

bool Function CheckBed(ObjectReference BedRef, bool IgnoreUsed = true)
	If !SexLabInterface.FurnitureIsA(BedRef, "bed") || BedRef.IsDisabled()
		Return False
	EndIf
	Return IgnoreUsed || !BedRef.IsFurnitureInUse(True)
EndFunction

bool Function LeveledAngle(ObjectReference ObjectRef, float Tolerance = 5.0)
	If !ObjectRef
		Return False
	EndIf
	Float x = ObjectRef.GetAngleX()
	Float y = ObjectRef.GetAngleY()
	Return x <= Tolerance && x >= -Tolerance && y <= Tolerance && y >= -Tolerance
EndFunction

bool Function SameFloor(ObjectReference BedRef, float Z, float Tolerance = 15.0)
	If !BedRef
		Return False
	EndIf
	Float dz = BedRef.GetPositionZ() - Z
	Return dz <= Tolerance && dz >= -Tolerance
EndFunction

ObjectReference Function FindBed(ObjectReference CenterRef, float Radius = 1000.0, bool IgnoreUsed = true, ObjectReference IgnoreRef1 = none, ObjectReference IgnoreRef2 = none)
	ObjectReference[] beds = SexLabInterface.FindFurniture(CenterRef, Radius, 0.0, "bed")
	Int i = 0
	While i < beds.Length
		If beds[i] != IgnoreRef1 && beds[i] != IgnoreRef2 && CheckBed(beds[i], IgnoreUsed)
			Return beds[i]
		EndIf
		i += 1
	EndWhile
	Return None
EndFunction

Function TrackActor(Actor ActorRef, string Callback)
	SexLabInterface.TrackForm(ActorRef, Callback, True)
EndFunction

Function TrackFaction(Faction FactionRef, string Callback)
	SexLabInterface.TrackForm(FactionRef, Callback, True)
EndFunction

Function UntrackActor(Actor ActorRef, string Callback)
	SexLabInterface.TrackForm(ActorRef, Callback, False)
EndFunction

Function UntrackFaction(Faction FactionRef, string Callback)
	SexLabInterface.TrackForm(FactionRef, Callback, False)
EndFunction

bool Function IsActorTracked(Actor ActorRef)
	Return SexLabInterface.IsTracked(ActorRef)
EndFunction

Function SendTrackedEvent(Actor ActorRef, string Hook = "", int id = -1)
	SexLabInterface.SendTrackedEvent(ActorRef, Hook, id)
EndFunction

Function SetupActorEvent(Actor ActorRef, string Callback, int id = -1)
	SexLabInterface.MakeTrackingEvent(ActorRef, Callback, id)
EndFunction

Function Setup()
EndFunction

ObjectReference[] Function FindBeds(ObjectReference akCenterRef, float afRadius = 4096.0, float afRadiusZ = 512.0) Global
	Return SexLabInterface.FindFurniture(akCenterRef, afRadius, afRadiusZ, "bed")
EndFunction

int Function GetBedTypeImpl(ObjectReference akReference) Global
	If SexLabInterface.FurnitureIsA(akReference, "bedroll")
		Return 1
	ElseIf SexLabInterface.FurnitureIsA(akReference, "singlebed")
		Return 2
	ElseIf SexLabInterface.FurnitureIsA(akReference, "doublebed")
		Return 3
	ElseIf SexLabInterface.FurnitureIsA(akReference, "bed")
		Return 2
	EndIf
	Return 0
EndFunction

bool Function IsBed(ObjectReference akReference) Global
	Return SexLabInterface.FurnitureIsA(akReference, "bed")
EndFunction

ObjectReference Function GetNearestUnusedBed(ObjectReference akCenterRef, float afRadius)
	Return FindBed(akCenterRef, afRadius, False)
EndFunction

Actor[] Function SortActorsByAnimationImpl(String asSceneID, Actor[] akPositions, Actor[] akVictims)
	Return akPositions
EndFunction

Actor[] Function FindAvailableActors(ObjectReference CenterRef, float Radius = 5000.0, int FindGender = -1, Actor IgnoreRef1 = none, Actor IgnoreRef2 = none, Actor IgnoreRef3 = none, Actor IgnoreRef4 = none, string RaceKey = "")
	Return SexLabInterface.FindActors(CenterRef, Radius, FindGender, SexLabInterface.ActorArray(IgnoreRef1, IgnoreRef2, IgnoreRef3, IgnoreRef4, None), RaceKey, None, True, 0, True)
EndFunction

Actor[] Function FindAnimationPartnersImpl(String asAnimID, ObjectReference akCenterRef, float afRadius, Actor[] akIncludes)
	Actor[] out = akIncludes
	If !out
		out = SexLabInterface.ActorsOfSize(0)
	EndIf
	If out.Length >= 2
		Return out
	EndIf
	Actor[] found = SexLabInterface.FindActors(akCenterRef, afRadius, -1, out, "", None, True, 0, True)
	If found.Length > 0
		out = sslUtility.PushActor(found[0], out)
	EndIf
	Return out
EndFunction

Function TrackActorImpl(Actor akActor, String asCallback, bool abTrack) Global
	SexLabInterface.TrackForm(akActor, asCallback, abTrack)
EndFunction

Function TrackFactionImpl(Faction akFaction, String asCallback, bool abTrack) Global
	SexLabInterface.TrackForm(akFaction, asCallback, abTrack)
EndFunction

bool Function IsActorTrackedImpl(Actor akActor) Global
	Return SexLabInterface.IsTracked(akActor)
EndFunction

String[] Function GetAllTrackingEvents(Actor akTrackedActor, String asHook) Global
	String[] callbacks = SexLabInterface.TrackedCallbacks(akTrackedActor)
	Int i = 0
	While i < callbacks.Length
		callbacks[i] = callbacks[i] + "_" + asHook
		i += 1
	EndWhile
	Return callbacks
EndFunction

Function SendTrackingEvents(Actor akActor, string asHook, int aiID) Global
	SexLabInterface.SendTrackedEvent(akActor, asHook, aiID)
EndFunction

Function MakeTrackingEvent(Actor akActor, string asCallback, int aiID) Global
	SexLabInterface.MakeTrackingEvent(akActor, asCallback, aiID)
EndFunction

