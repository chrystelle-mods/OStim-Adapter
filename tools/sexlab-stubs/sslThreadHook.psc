Scriptname sslThreadHook extends ReferenceAlias

SexLabFramework Property SexLab auto hidden

sslSystemConfig Property SexLabConfig auto hidden

bool Property HasActorFilter Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property HasTagFilter Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property IsHookFiltered Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Function AnimationStarting(sslThreadModel Thread)
	Return False
EndFunction

bool Function AnimationPrepare(sslThreadController Thread)
	Return False
EndFunction

bool Function StageStart(sslThreadController Thread)
	Return False
EndFunction

bool Function StageEnd(sslThreadController Thread)
	Return False
EndFunction

bool Function AnimationEnding(sslThreadController Thread)
	Return False
EndFunction

bool Function AnimationEnd(sslThreadController Thread)
	Return False
EndFunction

Function AddActorFilter(Actor _FilteredRef)
	If _FilteredRef && (!FUActorFilters || FUActorFilters.Find(_FilteredRef) < 0)
		FUActorFilters = sslUtility.PushActor(_FilteredRef, FUActorFilters)
	EndIf
EndFunction

Function RemoveActorFilter(Actor _FilteredRef)
	FUActorFilters = SexLabInterface.Without(FUActorFilters, _FilteredRef)
EndFunction

Function ClearAllActorFilters()
	FUActorFilters = None
EndFunction

Actor[] Function GetFilteredActors()
	Return FUActorFilters
EndFunction

bool Function IsActorFiltered(Actor _FilteredRef)
	Return FUActorFilters && FUActorFilters.Find(_FilteredRef) >= 0
EndFunction

bool Function ActorFilterMatch(Actor[] _ActorList)
	If !FUActorFilters || FUActorFilters.Length == 0
		Return True
	EndIf
	Int i = 0
	While _ActorList && i < _ActorList.Length
		If FUActorFilters.Find(_ActorList[i]) >= 0
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

Function AddTagFilter(string _FilteredTag)
	If _FilteredTag != "" && (!FUTagFilters || FUTagFilters.Find(_FilteredTag) < 0)
		FUTagFilters = sslUtility.PushString(_FilteredTag, FUTagFilters)
	EndIf
EndFunction

Function RemoveTagFilter(string _FilteredTag)
	If !FUTagFilters
		Return
	EndIf
	Int i = FUTagFilters.Find(_FilteredTag)
	If i >= 0
		FUTagFilters[i] = ""
		FUTagFilters = sslUtility.ClearEmpty(FUTagFilters)
	EndIf
EndFunction

Function ClearAllTagFilters()
	FUTagFilters = None
EndFunction

string[] Function GetFilteredTags()
	Return FUTagFilters
EndFunction

bool Function IsTagFiltered(string _FilteredTag)
	Return FUTagFilters && FUTagFilters.Find(_FilteredTag) >= 0
EndFunction

bool Function TagFilterMatch(string[] _TagList)
	If !FUTagFilters || FUTagFilters.Length == 0
		Return True
	EndIf
	Int i = 0
	While _TagList && i < _TagList.Length
		If FUTagFilters.Find(_TagList[i]) >= 0
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

bool Function CanRunHook(Actor[] _ActorList, string[] _TagList)
	Return ActorFilterMatch(_ActorList) && TagFilterMatch(_TagList)
EndFunction

Function OnStartUp()
EndFunction

Function OnAnimationStarting(SexLabThread akThread)
EndFunction

Function OnStageStart(SexLabThread akThread)
EndFunction

Function OnStageEnd(SexLabThread akThread)
EndFunction

Function OnAnimationEnd(SexLabThread akThread)
EndFunction

Actor[] FUActorFilters
String[] FUTagFilters

Event OnInit()
	SexLabInterface.RegisterHook(Self, True)
	OnStartUp()
EndEvent

