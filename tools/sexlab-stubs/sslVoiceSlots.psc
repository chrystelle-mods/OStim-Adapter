Scriptname sslVoiceSlots extends Quest

int Property Slotted auto hidden

sslBaseVoice[] Property Voices Hidden
	sslBaseVoice[] Function Get()
		Return None
	EndFunction
EndProperty

sslSystemConfig Property Config auto

Actor Property PlayerRef auto

string[] Property Registry Hidden
	string[] Function Get()
		Return None
	EndFunction
EndProperty

sslBaseVoice[] Function FilterTaggedVoices(sslBaseVoice[] VoiceList, string[] Tags, bool HasTag = true) Global
	Int n = 0
	If VoiceList
		n = VoiceList.Length
	EndIf
	Bool[] keep = Utility.CreateBoolArray(n)
	Int count = 0
	Int i = 0
	While i < n
		keep[i] = VoiceList[i] && VoiceList[i].HasOneTag(Tags) == HasTag
		If keep[i]
			count += 1
		EndIf
		i += 1
	EndWhile
	sslBaseVoice[] out = sslUtility.VoiceArray(count)
	Int j = 0
	i = 0
	While i < n
		If keep[i]
			out[j] = VoiceList[i]
			j += 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseVoice[] Function GetAllGender(int Gender)
	Return SexLabInterface.VoiceObjects(SexLabInterface.VoicesForGender(Gender))
EndFunction

sslBaseVoice Function PickGender(int Gender = 1)
	String[] names = SexLabInterface.VoicesForGender(Gender)
	If names.Length == 0
		Return None
	EndIf
	Return SexLabInterface.MakeVoice(names[Utility.RandomInt(0, names.Length - 1)])
EndFunction

sslBaseVoice Function PickVoice(Actor ActorRef)
	String saved = GetSavedVoice(ActorRef)
	If saved != ""
		Return SexLabInterface.MakeVoice(saved)
	EndIf
	Return SexLabInterface.MakeVoice(SelectVoice(ActorRef))
EndFunction

sslBaseVoice Function GetByTags(string Tags, string TagsSuppressed = "", bool RequireAll = true)
	sslBaseVoice[] list = GetAllByTags(Tags, TagsSuppressed, RequireAll)
	If !list || list.Length == 0
		Return None
	EndIf
	Return list[Utility.RandomInt(0, list.Length - 1)]
EndFunction

sslBaseVoice[] Function GetAllByTags(string Tags, string TagsSuppressed = "", bool RequireAll = true)
	String[] names = SexLabInterface.VoiceNames()
	String[] wanted = sslUtility.ArgString(Tags)
	String[] blocked = sslUtility.ArgString(TagsSuppressed)
	String picked = ""
	Int i = 0
	While i < names.Length
		If SexLabInterface.CheckTagList(SexLabInterface.VoiceTagsOf(names[i]), wanted, RequireAll, False) && SexLabInterface.CheckTagList(SexLabInterface.VoiceTagsOf(names[i]), blocked, False, True)
			picked = SexLabInterface.CsvAppend(picked, names[i])
		EndIf
		i += 1
	EndWhile
	Return SexLabInterface.VoiceObjects(StringUtil.Split(picked, ","))
EndFunction

sslBaseVoice Function PickByRaceKey(string RaceKey)
	Return SexLabInterface.MakeVoice(SelectVoiceByRace(RaceKey))
EndFunction

int Function FindSaved(Actor ActorRef)
	Return SexLabInterface.StringIndex(SexLabInterface.VoiceNames(), GetSavedVoice(ActorRef))
EndFunction

sslBaseVoice Function GetSaved(Actor ActorRef)
	String saved = GetSavedVoice(ActorRef)
	If saved == ""
		Return None
	EndIf
	Return SexLabInterface.MakeVoice(saved)
EndFunction

string Function GetSavedName(Actor ActorRef)
	Return GetSavedVoice(ActorRef)
EndFunction

Function SaveVoice(Actor ActorRef, sslBaseVoice Saving)
	If Saving
		StoreVoice(ActorRef, Saving.Name)
	EndIf
EndFunction

Function ForgetVoice(Actor ActorRef)
	DeleteVoice(ActorRef)
EndFunction

bool Function HasCustomVoice(Actor ActorRef)
	Return GetSavedVoice(ActorRef) != ""
EndFunction

sslBaseVoice[] Function GetList(bool[] Valid)
	String[] names = SexLabInterface.VoiceNames()
	String picked = ""
	Int i = 0
	While Valid && i < Valid.Length && i < names.Length
		If Valid[i]
			picked = SexLabInterface.CsvAppend(picked, names[i])
		EndIf
		i += 1
	EndWhile
	Return SexLabInterface.VoiceObjects(StringUtil.Split(picked, ","))
EndFunction

string[] Function GetNames(sslBaseVoice[] SlotList)
	Int n = 0
	If SlotList
		n = SlotList.Length
	EndIf
	String[] out = Utility.CreateStringArray(n)
	Int i = 0
	While i < n
		If SlotList[i]
			out[i] = SlotList[i].Name
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseVoice Function GetBySlot(int index)
	String[] names = SexLabInterface.VoiceNames()
	If index < 0 || index >= names.Length
		Return None
	EndIf
	Return SexLabInterface.MakeVoice(names[index])
EndFunction

bool Function IsRegistered(string Registrar)
	Return SexLabInterface.StringIndex(SexLabInterface.VoiceNames(), Registrar) >= 0
EndFunction

int Function FindByRegistrar(string Registrar)
	Return SexLabInterface.StringIndex(SexLabInterface.VoiceNames(), Registrar)
EndFunction

int Function FindByName(string FindName)
	Return SexLabInterface.StringIndex(SexLabInterface.VoiceNames(), FindName)
EndFunction

sslBaseVoice Function GetByName(string FindName)
	If SexLabInterface.StringIndex(SexLabInterface.VoiceNames(), FindName) < 0
		Return None
	EndIf
	Return SexLabInterface.MakeVoice(FindName)
EndFunction

sslBaseVoice Function GetbyRegistrar(string Registrar)
	Return GetByName(Registrar)
EndFunction

int Function PageCount(int perpage = 125)
	Return 1
EndFunction

int Function FindPage(string Registrar, int perpage = 125)
	If FindByName(Registrar) < 0
		Return -1
	EndIf
	Return 1
EndFunction

string[] Function GetSlotNames(int page = 1, int perpage = 125)
	Return SexLabInterface.VoiceNames()
EndFunction

sslBaseVoice[] Function GetSlots(int page = 1, int perpage = 125)
	Return SexLabInterface.VoiceObjects(SexLabInterface.VoiceNames())
EndFunction

string[] Function GetNormalSlotNames(bool WithRandom = false)
	If WithRandom
		Return sslUtility.MergeStringArray(SexLabInterface.VoiceNames(), Utility.CreateStringArray(1, "Random"))
	EndIf
	Return SexLabInterface.VoiceNames()
EndFunction

int Function GetCount(int flag = 0)
	Return SexLabInterface.VoiceNames().Length
EndFunction

Function RegisterSlots()
EndFunction

int Function Register(string Registrar)
	Return FindByName(Registrar)
EndFunction

sslBaseVoice Function RegisterVoice(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return SexLabInterface.MakeVoice(Registrar)
EndFunction

bool Function UnregisterVoice(string Registrar)
	Return False
EndFunction

Function Setup()
EndFunction

Function Log(string msg)
	Debug.Trace("[SexLab] VoiceSlots: " + msg)
EndFunction

bool Function TestSlots()
	Return True
EndFunction

String Function SelectVoice(Actor akActor) Global
	String saved = GetSavedVoice(akActor)
	If saved != ""
		Return saved
	EndIf
	String[] names = SexLabInterface.VoicesForGender(SexLabInterface.Gender(akActor))
	If names.Length == 0
		Return ""
	EndIf
	Return names[Utility.RandomInt(0, names.Length - 1)]
EndFunction

String Function SelectVoiceByTags(Actor akActor, String asTags) Global
	Return SelectVoiceByTagsA(akActor, sslUtility.ArgString(asTags))
EndFunction

String Function SelectVoiceByTagsA(Actor akActor, String[] asTags) Global
	String[] names = SexLabInterface.VoicesForGender(SexLabInterface.Gender(akActor))
	Int i = 0
	While i < names.Length
		If SexLabInterface.CheckTagList(SexLabInterface.VoiceTagsOf(names[i]), asTags, True, False)
			Return names[i]
		EndIf
		i += 1
	EndWhile
	Return SelectVoice(akActor)
EndFunction

String Function GetSavedVoice(Actor akActor) Global
	Return SexLabInterface.GetFormValue(akActor, "voice")
EndFunction

Function StoreVoice(Actor akActor, String asVoice) Global
	SexLabInterface.SetFormValue(akActor, "voice", asVoice)
EndFunction

Function DeleteVoice(Actor akActor) Global
	SexLabInterface.SetFormValue(akActor, "voice", "")
EndFunction

String[] Function GetAllVoices(String asRaceKey) Global
	If asRaceKey == "" || asRaceKey == "Human"
		Return SexLabInterface.VoiceNames()
	EndIf
	Return Utility.CreateStringArray(0)
EndFunction

Actor[] Function GetAllCachedUniqueActorsSorted(Actor akSecondPriority) Global
	Return SexLabInterface.ActorsWithValue("voice")
EndFunction

String Function SelectVoiceByRace(String asRaceKey) Global
	String[] names = SexLabInterface.VoiceNames()
	If names.Length == 0 || (asRaceKey != "" && asRaceKey != "Human")
		Return ""
	EndIf
	Return names[Utility.RandomInt(0, names.Length - 1)]
EndFunction

Function SyncBackend()
EndFunction

int Function FindEmpty()
	Return -1
EndFunction

