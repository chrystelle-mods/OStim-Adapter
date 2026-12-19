Scriptname SexLabUtil hidden

int Function GetVersion() Global
	Return 16603
EndFunction

string Function GetStringVer() Global
	Return "1.66d AE"
EndFunction

bool Function SexLabIsActive() Global
	Return GetAPI() != None
EndFunction

bool Function SexLabIsReady() Global
	SexLabFramework api = GetAPI()
	Return api != None && api.Enabled
EndFunction

SexLabFramework Function GetAPI() Global
	Return Game.GetFormFromFile(0xD62, "SexLab.esm") as SexLabFramework
EndFunction

sslSystemConfig Function GetConfig() Global
	Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslSystemConfig
EndFunction

int Function StartSex(actor[] sexActors, sslBaseAnimation[] anims, actor victim = none, ObjectReference centerOn = none, bool allowBed = true, string hook = "") Global
	Return SexLabUtil.GetAPI().StartSex(sexActors, anims, victim, centerOn, allowBed, hook)
EndFunction

sslThreadModel Function NewThread(float timeout = 30.0) Global
	Return SexLabUtil.GetAPI().NewThread(timeout)
EndFunction

sslThreadController Function QuickStart(actor a1, actor a2 = none, actor a3 = none, actor a4 = none, actor a5 = none, actor victim = none, string hook = "", string animationTags = "") Global
	Return SexLabUtil.GetAPI().QuickStart(a1, a2, a3, a4, a5, victim, hook, animationTags)
EndFunction

string Function ActorName(Actor ActorRef) Global
	If !ActorRef
		Return ""
	EndIf
	Return ActorRef.GetLeveledActorBase().GetName()
EndFunction

int Function GetGender(Actor ActorRef) Global
	Return SexLabInterface.Gender(ActorRef)
EndFunction

bool Function IsActorActive(Actor ActorRef) Global
	Return SexLabInterface.IsActorActive(ActorRef)
EndFunction

bool Function IsValidActor(Actor ActorRef) Global
	Return SexLabInterface.IsValidActor(ActorRef)
EndFunction

bool Function HasCreature(Actor ActorRef) Global
	Return ActorRef && SexLabInterface.RaceKey(ActorRef.GetLeveledActorBase().GetRace()) != ""
EndFunction

bool Function HasRace(Race RaceRef) Global
	Return SexLabInterface.RaceKey(RaceRef) != ""
EndFunction

string Function MakeGenderTag(Actor[] Positions) Global
	Int f = SexLabInterface.CountGender(Positions, 1)
	Int m = SexLabInterface.CountGender(Positions, 0)
	Int c = SexLabInterface.CountGender(Positions, 2)
	Return GetGenderTag(f, m, c)
EndFunction

string Function GetGenderTag(int Females = 0, int Males = 0, int Creatures = 0) Global
	String out = ""
	Int i = 0
	While i < Females
		out += "F"
		i += 1
	EndWhile
	i = 0
	While i < Males
		out += "M"
		i += 1
	EndWhile
	i = 0
	While i < Creatures
		out += "C"
		i += 1
	EndWhile
	Return out
EndFunction

string Function GetReverseGenderTag(int Females = 0, int Males = 0, int Creatures = 0) Global
	String out = ""
	Int i = 0
	While i < Creatures
		out += "C"
		i += 1
	EndWhile
	i = 0
	While i < Males
		out += "M"
		i += 1
	EndWhile
	i = 0
	While i < Females
		out += "F"
		i += 1
	EndWhile
	Return out
EndFunction

bool Function IsActor(Form FormRef) Global
	Return FormRef as Actor != None
EndFunction

bool Function IsImportant(Actor ActorRef, bool Strict = false) Global
	If !ActorRef
		Return False
	EndIf
	ActorBase base = ActorRef.GetLeveledActorBase()
	Return ActorRef.IsEssential() || base.IsEssential() || (Strict && (base.IsProtected() || base.IsUnique()))
EndFunction

int Function GetPluginVersion() Global
	Return GetVersion()
EndFunction

bool Function HasKeywordSub(form ObjRef, string LookFor) Global
	If !ObjRef || LookFor == ""
		Return False
	EndIf
	Int i = ObjRef.GetNumKeywords()
	While i > 0
		i -= 1
		Keyword k = ObjRef.GetNthKeyword(i)
		If k && StringUtil.Find(k.GetString(), LookFor) >= 0
			Return True
		EndIf
	EndWhile
	Return False
EndFunction

string Function RemoveSubString(string InputString, string RemoveString) Global
	Return sslUtility.RemoveString(InputString, RemoveString)
EndFunction

Function PrintConsole(string output) Global
	SexLabInterface.PrintConsole(output)
EndFunction

Function VehicleFixMode(int mode) Global
EndFunction

float Function FloatIfElse(bool isTrue, float returnTrue, float returnFalse = 0.0) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

int Function IntIfElse(bool isTrue, int returnTrue, int returnFalse = 0) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

string Function StringIfElse(bool isTrue, string returnTrue, string returnFalse = "") Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

Form Function FormIfElse(bool isTrue, Form returnTrue, Form returnFalse = none) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

Actor Function ActorIfElse(bool isTrue, Actor returnTrue, Actor returnFalse = none) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

ObjectReference Function ObjectIfElse(bool isTrue, ObjectReference returnTrue, ObjectReference returnFalse = none) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

ReferenceAlias Function AliasIfElse(bool isTrue, ReferenceAlias returnTrue, ReferenceAlias returnFalse = none) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

Actor[] Function MakeActorArray(Actor Actor1 = none, Actor Actor2 = none, Actor Actor3 = none, Actor Actor4 = none, Actor Actor5 = none) Global
	Return SexLabInterface.ActorArray(Actor1, Actor2, Actor3, Actor4, Actor5)
EndFunction

int Function IntMinMaxValue(int[] searchArray, bool findHighestValue = true) Global
	Int i = IntMinMaxIndex(searchArray, findHighestValue)
	If i < 0
		Return 0
	EndIf
	Return searchArray[i]
EndFunction

int Function IntMinMaxIndex(int[] searchArray, bool findHighestValue = true) Global
	If !searchArray || searchArray.Length == 0
		Return -1
	EndIf
	Int best = 0
	Int i = 1
	While i < searchArray.Length
		If (findHighestValue && searchArray[i] > searchArray[best]) || (!findHighestValue && searchArray[i] < searchArray[best])
			best = i
		EndIf
		i += 1
	EndWhile
	Return best
EndFunction

float Function FloatMinMaxValue(float[] searchArray, bool findHighestValue = true) Global
	Int i = FloatMinMaxIndex(searchArray, findHighestValue)
	If i < 0
		Return 0.0
	EndIf
	Return searchArray[i]
EndFunction

int Function FloatMinMaxIndex(float[] searchArray, bool findHighestValue = true) Global
	If !searchArray || searchArray.Length == 0
		Return -1
	EndIf
	Int best = 0
	Int i = 1
	While i < searchArray.Length
		If (findHighestValue && searchArray[i] > searchArray[best]) || (!findHighestValue && searchArray[i] < searchArray[best])
			best = i
		EndIf
		i += 1
	EndWhile
	Return best
EndFunction

float Function GetCurrentGameRealTime() Global
	GlobalVariable scale = Game.GetFormFromFile(0x3A, "Skyrim.esm") as GlobalVariable
	Float rate = 20.0
	If scale && scale.GetValue() > 0.0
		rate = scale.GetValue()
	EndIf
	Return Utility.GetCurrentGameTime() * 86400.0 / rate
EndFunction

float Function GetCurrentGameTimeHours() Global
	Return Utility.GetCurrentGameTime() * 24.0
EndFunction

float Function GetCurrentGameTimeMinutes() Global
	Return Utility.GetCurrentGameTime() * 1440.0
EndFunction

float Function GetCurrentGameTimeSeconds() Global
	Return Utility.GetCurrentGameTime() * 86400.0
EndFunction

Function Wait(float seconds) Global
	Utility.Wait(seconds)
EndFunction

Function Log(string msg, string source, string type = "NOTICE", string display = "trace", bool minimal = true) Global
	String line = "[SexLab] " + source + " " + type + ": " + msg
	Debug.Trace(line)
	If StringUtil.Find(display, "console") >= 0
		SexLabInterface.PrintConsole(line)
	EndIf
	If StringUtil.Find(display, "notif") >= 0
		Debug.Notification(msg)
	EndIf
EndFunction

Function DebugLog(string Log, string Type = "NOTICE", bool DebugMode = false) Global
	Debug.Trace("[SexLab] " + Type + ": " + Log)
	If DebugMode
		SexLabInterface.PrintConsole("[SexLab] " + Type + ": " + Log)
	EndIf
EndFunction

float Function Timer(float Timestamp, string Log) Global
	Float now = Utility.GetCurrentRealTime()
	Debug.Trace("[SexLab] Timer " + Log + ": " + (now - Timestamp) + "s")
	Return now
EndFunction

Function EnableFreeCamera(bool Enabling = true, float sucsm = 5.0) Global
	SexLabInterface.SetFreeCamera(Enabling)
EndFunction

SexLabThread Function StartScene(Actor[] akPositions, String asTags, Actor akSubmissive = none, ObjectReference akCenter = none,  																		int aiFurniture = 1, String asHook = "") Global
	Return SexLabUtil.GetAPI().StartScene(akPositions, asTags, akSubmissive, akCenter, aiFurniture, asHook)
EndFunction

SexLabThread Function StartSceneEx(Actor[] akPositions, String[] asAnims, Actor akSubmissive = none, String asContext = "", ObjectReference akCenter = none,  																		int aiFurniture = 1, String asHook = "") Global
	Return SexLabUtil.GetAPI().StartSceneEx(akPositions, asAnims, akSubmissive, asContext, akCenter, aiFurniture, asHook)
EndFunction

SexLabThread Function StartSceneQuick(Actor akActor1, Actor akActor2 = none, Actor akActor3 = none, Actor akActor4 = none, Actor akActor5 = none,                                          Actor akSubmissive = none, String asTags = "", String asHook = "") Global
	Return SexLabUtil.GetAPI().StartSceneQuick(akActor1, akActor2, akActor3, akActor4, akActor5, akSubmissive, asTags, asHook)
EndFunction

int[] Function GetVersionPack() Global
	Int[] out = Utility.CreateIntArray(3)
	out[0] = 1
	out[1] = 66
	out[2] = 3
	Return out
EndFunction

bool Function IsGamePausedOrFrozen() Global
	Return Utility.IsInMenuMode()
EndFunction

bool Function IsGodModeEnabled() Global
	Return SexLabInterface.IsGodMode()
EndFunction

String Function GetTranslation(String asStr) Global
	Return asStr
EndFunction

String[] Function ShuffleStringArray(String[] asArray, String asSetFirst = "", int aiMaxLen = 128) Global
	Int n = 0
	If asArray
		n = asArray.Length
	EndIf
	String[] out = Utility.CreateStringArray(n)
	Int i = 0
	While i < n
		out[i] = asArray[i]
		i += 1
	EndWhile
	i = n
	While i > 1
		i -= 1
		Int j = Utility.RandomInt(0, i)
		String tmp = out[i]
		out[i] = out[j]
		out[j] = tmp
	EndWhile
	If asSetFirst != ""
		i = 0
		While i < n
			If out[i] == asSetFirst
				out[i] = out[0]
				out[0] = asSetFirst
				i = n
			EndIf
			i += 1
		EndWhile
	EndIf
	If aiMaxLen > 0 && n > aiMaxLen
		Return Utility.ResizeStringArray(out, aiMaxLen)
	EndIf
	Return out
EndFunction

Function HideElementsGameHUD(bool abHide = true) Global
EndFunction

String[] Function MergeSplitTags(String asTags, String asTagsSuppress, bool abRequireAll) Global
	String[] wanted = sslUtility.ClearEmpty(sslUtility.ArgString(asTags))
	String[] blocked = sslUtility.ClearEmpty(sslUtility.ArgString(asTagsSuppress))
	String[] out = Utility.CreateStringArray(wanted.Length + blocked.Length)
	Int i = 0
	While i < wanted.Length
		If abRequireAll
			out[i] = wanted[i]
		Else
			out[i] = "~" + wanted[i]
		EndIf
		i += 1
	EndWhile
	Int j = 0
	While j < blocked.Length
		out[i + j] = "-" + blocked[j]
		j += 1
	EndWhile
	Return out
EndFunction

string[] Function ActorNames(Actor[] ActorRefs) Global
	Int n = 0
	If ActorRefs
		n = ActorRefs.Length
	EndIf
	String[] out = Utility.CreateStringArray(n)
	Int i = 0
	While i < n
		out[i] = ActorName(ActorRefs[i])
		i += 1
	EndWhile
	Return out
EndFunction

Function ToggleFreeCamera(int aiForceState = -1) Global
	If aiForceState < 0
		SexLabInterface.SetFreeCamera(!SexLabInterface.InFreeCamera())
	Else
		SexLabInterface.SetFreeCamera(aiForceState > 0)
	EndIf
EndFunction

Function ForceThirdPerson() Global
	Game.ForceThirdPerson()
EndFunction

Function SetActorMovement(Actor akActor, int aiMovement) Global
EndFunction

int Function GetSex(Actor akActor) Global
	Return SexLabInterface.ActorSex(akActor)
EndFunction

