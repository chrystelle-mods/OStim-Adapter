Scriptname sslBaseObject extends ReferenceAlias hidden

sslSystemConfig Property Config auto hidden

int Property SlotID auto hidden

string Property Name Hidden
	string Function Get()
		If FUName != ""
			Return FUName
		EndIf
		sslBaseAnimation anim = Self as sslBaseAnimation
		If anim
			Return SexLabInterface.ProxyName(anim.RequestID)
		EndIf
		Return ""
	EndFunction
EndProperty

bool Property Enabled auto hidden

string Property Registry auto hidden

bool Property Registered Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

Form Property Storage auto hidden

bool Property Ephemeral Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property Saved Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

String Property GOTTA_LOVE_PEOPLE_WHO_THINK_REGISTRATION_FUNCTIONS_ARE_JUST_DECORATION = "This variable exists because certain mods (Im aware only of one though, which is unfortunately a little too popular to just ignore it) registers SSL objects manually, that is, without using the pre-established registration functions. This creates a little bit of an issue with the backwards compatibility function P+ has implemented, since there is no clear entry point where registration of legacy objects happens (and if Im just stupid and it does exist (which it probably does), it is too complicated and time intensive to properly isolate without risking issues with mods that do follow the intended registration process and thus delaying work on more important aspects of the framework). Thus, this variable serves the sole purpose of acting as a marker, to let the framework now that the setting of the registry in this call, and the next following one, should be ignored by the system, that is, it will not attempt to create a new legacy object in the main system, which may have happened otherwise, creating an error in either the .dll log or in the Papyrus log due to the uniqueness property of the object then being harmed (as the frameworks 'official' way of integrating would have already created the object explicitely beforehand)" AutoReadOnly Hidden

string[] Property Tags Hidden
	string[] Function Get()
		Return None
	EndFunction
	Function Set(string[] aValue)
	EndFunction
EndProperty

string[] Function GetRawTags()
	Return GetTags()
EndFunction

string[] Function GetTags()
	sslBaseAnimation anim = Self as sslBaseAnimation
	If anim
		Return sslUtility.MergeStringArray(FUTags, SexLabInterface.ProxyTags(anim.RequestID))
	EndIf
	Return FUTags
EndFunction

bool Function HasTag(string Tag)
	If FUTags && FUTags.Find(Tag) >= 0
		Return True
	EndIf
	sslBaseAnimation anim = Self as sslBaseAnimation
	Return anim && SexLabInterface.ProxyHasTag(anim.RequestID, Tag)
EndFunction

bool Function AddTag(string Tag)
	If Tag == "" || HasTag(Tag)
		Return False
	EndIf
	FUTags = sslUtility.PushString(Tag, FUTags)
	Return True
EndFunction

bool Function RemoveTag(string Tag)
	If !FUTags || FUTags.Find(Tag) < 0
		Return False
	EndIf
	FUTags[FUTags.Find(Tag)] = ""
	FUTags = sslUtility.ClearEmpty(FUTags)
	Return True
EndFunction

Function AddTags(string[] TagList)
	Int i = 0
	While TagList && i < TagList.Length
		AddTag(TagList[i])
		i += 1
	EndWhile
EndFunction

Function SetTags(string TagList)
	AddTags(sslUtility.ArgString(TagList))
EndFunction

bool Function ToggleTag(string Tag)
	If HasTag(Tag)
		RemoveTag(Tag)
		Return False
	EndIf
	AddTag(Tag)
	Return True
EndFunction

bool Function AddTagConditional(string Tag, bool AddTag)
	If AddTag
		Self.AddTag(Tag)
	Else
		RemoveTag(Tag)
	EndIf
	Return AddTag
EndFunction

bool Function CheckTags(string[] CheckTags, bool RequireAll = true, bool Suppress = false)
	Return SexLabInterface.CheckTagList(GetTags(), CheckTags, RequireAll, Suppress)
EndFunction

bool Function ParseTags(string[] TagList, bool RequireAll = true)
	If RequireAll
		Return HasAllTag(TagList)
	EndIf
	Return HasOneTag(TagList)
EndFunction

bool Function TagSearch(string[] TagList, string[] Suppress, bool RequireAll)
	If Suppress && HasOneTag(Suppress)
		Return False
	EndIf
	Return !TagList || TagList.Length == 0 || ParseTags(TagList, RequireAll)
EndFunction

bool Function HasOneTag(string[] TagList)
	Int i = 0
	While TagList && i < TagList.Length
		If TagList[i] != "" && HasTag(TagList[i])
			Return True
		EndIf
		i += 1
	EndWhile
	Return False
EndFunction

bool Function HasAllTag(string[] TagList)
	Int i = 0
	While TagList && i < TagList.Length
		If TagList[i] != "" && !HasTag(TagList[i])
			Return False
		EndIf
		i += 1
	EndWhile
	Return True
EndFunction

Function MakeEphemeral(string Token, Form OwnerForm)
EndFunction

string Function Key(string type = "")
	Return "FU." + Name + "." + type
EndFunction

Function Log(string Log, string Type = "NOTICE")
	Debug.Trace("[SexLab] " + Name + " " + Type + ": " + Log)
EndFunction

Function Save(int id = -1)
EndFunction

Function Initialize()
EndFunction

String Function _GetName()
	Return Name
EndFunction

Function _SetName(String aSet)
	FUName = aSet
EndFunction

bool Function _GetEnabled()
	Return True
EndFunction

Function _SetEnabled(bool aSet)
EndFunction

String Function _GetRegistryID()
	sslBaseAnimation anim = Self as sslBaseAnimation
	If anim
		Return SexLabInterface.ProxyScene(anim.RequestID)
	EndIf
	Return Name
EndFunction

Function _SetRegistryID(String asSet)
EndFunction

String[] Function _GetTags()
	Return GetTags()
EndFunction

Function _SetTags(String[] asSet)
	FUTags = asSet
EndFunction

String Property FUName Auto Hidden
String[] Property FUTags Auto Hidden

