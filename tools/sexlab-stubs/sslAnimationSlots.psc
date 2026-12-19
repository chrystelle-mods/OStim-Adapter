Scriptname sslAnimationSlots extends Quest

int Property Slotted auto hidden

sslBaseAnimation[] Property Animations Hidden
	sslBaseAnimation[] Function Get()
		Return None
	EndFunction
EndProperty

Actor Property PlayerRef auto

sslSystemConfig Property Config auto

sslActorLibrary Property ActorLib auto

sslThreadLibrary Property ThreadLib auto

string Property JLoaders auto hidden

string Property CacheID auto hidden

sslBaseAnimation[] Function GetByTags(int ActorCount, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, Tags, TagsSuppressed, RequireAll, "", -1, -1, 0)
EndFunction

sslBaseAnimation[] Function GetByCommonTags(int ActorCount, string CommonTags, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	Return SexLabInterface.FindAnims(ActorCount, sslUtility.MakeArgs(",", CommonTags, Tags), TagsSuppressed, RequireAll, "", -1, -1, 0)
EndFunction

sslBaseAnimation[] Function GetByType(int ActorCount, int Males = -1, int Females = -1, int StageCount = -1, bool Aggressive = false, bool Sexual = true)
	String tags = ""
	If Aggressive
		tags = "Aggressive"
	EndIf
	Return SexLabInterface.FindAnims(ActorCount, tags, "", True, "", Males, Females, 0)
EndFunction

sslBaseAnimation[] Function PickByActors(Actor[] Positions, int Limit = 64, bool Aggressive = false)
	If !Positions
		Return None
	EndIf
	String tags = ""
	If Aggressive
		tags = "Aggressive"
	EndIf
	Int creatures = SexLabInterface.CountGender(Positions, 2)
	Return SexLabInterface.FindAnims(Positions.Length, tags, "", True, SexLabInterface.CreatureKeyOf(Positions), SexLabInterface.CountGender(Positions, 0), SexLabInterface.CountGender(Positions, 1), creatures)
EndFunction

sslBaseAnimation[] Function GetByDefault(int Males, int Females, bool IsAggressive = false, bool UsingBed = false, bool RestrictAggressive = true)
	Return GetByDefaultTags(Males, Females, IsAggressive, UsingBed, RestrictAggressive, "", "", True)
EndFunction

sslBaseAnimation[] Function GetByDefaultTags(int Males, int Females, bool IsAggressive = false, bool UsingBed = false, bool RestrictAggressive = true, string Tags, string TagsSuppressed = "", bool RequireAll = true)
	String wanted = Tags
	String blocked = TagsSuppressed
	If IsAggressive
		wanted = sslUtility.MakeArgs(",", wanted, "Aggressive")
	ElseIf RestrictAggressive
		blocked = sslUtility.MakeArgs(",", blocked, "Aggressive")
	EndIf
	Return SexLabInterface.FindAnims(Males + Females, wanted, blocked, RequireAll, "", Males, Females, 0)
EndFunction

sslBaseAnimation Function GetBySlot(int index)
	String sceneId = SexLabInterface.SceneIdAt(index)
	If sceneId == ""
		Return None
	EndIf
	Return SexLabInterface.MakeSceneProxy(sceneId, "", "", True)
EndFunction

sslBaseAnimation Function GetByName(string FindName)
	String sceneId = SexLabInterface.SceneByName(FindName)
	If sceneId == ""
		Return None
	EndIf
	Return SexLabInterface.MakeSceneProxy(sceneId, "", "", True)
EndFunction

sslBaseAnimation Function GetbyRegistrar(string Registrar)
	String sceneId = SexLabInterface.SceneByName(Registrar)
	If sceneId == ""
		Return None
	EndIf
	Return SexLabInterface.MakeSceneProxy(sceneId, "", "", True)
EndFunction

int Function FindByRegistrar(string Registrar)
	Return SexLabInterface.SceneIndexOf(SexLabInterface.SceneByName(Registrar))
EndFunction

int Function FindByName(string FindName)
	Return SexLabInterface.SceneIndexOf(SexLabInterface.SceneByName(FindName))
EndFunction

bool Function IsRegistered(string Registrar)
	Return SexLabInterface.SceneByName(Registrar) != ""
EndFunction

sslBaseAnimation[] Function GetList(bool[] Valid)
	String out = ""
	Int i = 0
	While Valid && i < Valid.Length
		If Valid[i]
			out = SexLabInterface.CsvAppend(out, SexLabInterface.SceneIdAt(i))
		EndIf
		i += 1
	EndWhile
	Return SexLabInterface.ProxiesFor(StringUtil.Split(out, ","), "", "", True)
EndFunction

string[] Function GetNames(sslBaseAnimation[] SlotList)
	Return sslUtility.GetAnimationNames(SlotList)
EndFunction

int Function CountTag(sslBaseAnimation[] Anims, string Tags)
	String[] wanted = sslUtility.ArgString(Tags)
	Int count = 0
	Int i = 0
	While Anims && i < Anims.Length
		If Anims[i] && Anims[i].HasOneTag(wanted)
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function GetCount(bool IgnoreDisabled = true)
	Return SexLabInterface.SceneCount(-1, "", "", True, "", 0)
EndFunction

int Function FindFirstTagged(string Tags, bool IgnoreDisabled = true, bool Reverse = false)
	String[] ids = SexLabInterface.SceneIds(-1, Tags, "", False, "", -1, -1, 0, 1)
	If ids.Length == 0
		Return -1
	EndIf
	Return SexLabInterface.SceneIndexOf(ids[0])
EndFunction

int Function CountTagUsage(string Tags, bool IgnoreDisabled = true)
	Return SexLabInterface.SceneCount(-1, Tags, "", False, "", 0)
EndFunction

string[] Function GetAllTags(int ActorCount = -1, bool IgnoreDisabled = true)
	Return SexLabInterface.SceneAllTags(ActorCount, False, True)
EndFunction

Function ClearAnimCache()
EndFunction

bool Function ValidateCache()
	Return True
EndFunction

bool Function IsCached(string CacheName)
	Return False
EndFunction

sslBaseAnimation[] Function CheckCache(string CacheName)
	Return None
EndFunction

Function CacheAnims(string CacheName, sslBaseAnimation[] Anims)
EndFunction

sslBaseAnimation[] Function GetCacheSlot(int i)
	Return None
EndFunction

int Function OldestCache()
	Return 0
EndFunction

Function InvalidateByAnimation(sslBaseAnimation removing)
EndFunction

Function InvalidateByTags(string Tags)
EndFunction

Function InvalidateBySlot(int i)
EndFunction

string Function CacheInfo(int i)
	Return ""
EndFunction

Function OutputCacheLog()
EndFunction

int Function PageCount(int perpage = 125)
	If perpage <= 0
		Return 1
	EndIf
	Return (SexLabInterface.SceneTotal() + perpage - 1) / perpage
EndFunction

int Function FindPage(string Registrar, int perpage = 125)
	Int index = SexLabInterface.SceneIndexOf(SexLabInterface.SceneByName(Registrar))
	If index < 0 || perpage <= 0
		Return -1
	EndIf
	Return index / perpage + 1
EndFunction

string[] Function GetSlotNames(int page = 1, int perpage = 125)
	String[] out = Utility.CreateStringArray(0)
	Int start = (page - 1) * perpage
	Int i = start
	While i < start + perpage && i < SexLabInterface.SceneTotal()
		out = sslUtility.PushString(SexLabInterface.SceneName(SexLabInterface.SceneIdAt(i)), out)
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseAnimation[] Function GetSlots(int page = 1, int perpage = 125)
	String ids = ""
	Int start = (page - 1) * perpage
	Int i = start
	While i < start + perpage && i < SexLabInterface.SceneTotal() && i < start + 128
		ids = SexLabInterface.CsvAppend(ids, SexLabInterface.SceneIdAt(i))
		i += 1
	EndWhile
	Return SexLabInterface.ProxiesFor(StringUtil.Split(ids, ","), "", "", True)
EndFunction

Function RegisterSlots()
EndFunction

int Function Register(string Registrar)
	Return SexLabInterface.SceneIndexOf(SexLabInterface.SceneByName(Registrar))
EndFunction

sslBaseAnimation Function RegisterAnimation(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return SexLabInterface.MakeRequest(0, "", "", True)
EndFunction

bool Function UnregisterAnimation(string Registrar)
	String id = SexLabInterface.SceneByName(Registrar)
	If id == ""
		Return False
	EndIf
	SexLabInterface.SetSceneEnabled(id, False)
	Return True
EndFunction

bool Function IsSuppressed(string Registrar)
	String id = SexLabInterface.SceneByName(Registrar)
	Return id != "" && !SexLabInterface.SceneEnabled(id)
EndFunction

Function NeverRegister(string Registrar)
	SexLabInterface.SetSceneEnabled(SexLabInterface.SceneByName(Registrar), False)
EndFunction

Function AllowRegister(string Registrar)
	SexLabInterface.SetSceneEnabled(SexLabInterface.SceneByName(Registrar), True)
EndFunction

int Function ClearSuppressed()
	Return 0
EndFunction

int Function GetDisabledCount()
	Return 0
EndFunction

int Function GetSuppressedCount()
	Return 0
EndFunction

int Function SuppressDisabled()
	Return 0
EndFunction

string[] Function GetSuppressedList()
	Return Utility.CreateStringArray(0)
EndFunction

Function PreloadCategoryLoaders()
EndFunction

Function Setup()
EndFunction

string[] Function GetTagCache(bool IgnoreCache = false)
	Return SexLabInterface.SceneAllTags(-1, False, True)
EndFunction

bool Function HasTagCache(string Tag ,bool IgnoreCache = false)
	Return SexLabInterface.SceneCount(-1, Tag, "", True, "", 0) > 0
EndFunction

Function ClearTagCache()
EndFunction

Function DoCache()
EndFunction

Function Log(string msg)
	Debug.Trace("[SexLab] AnimSlots: " + msg)
EndFunction

bool Function TestSlots()
	Return True
EndFunction

sslBaseAnimation[] Function RemoveTagged(sslBaseAnimation[] Anims, string Tags)
	Return sslUtility.RemoveTaggedAnimations(Anims, sslUtility.ArgString(Tags))
EndFunction

sslBaseAnimation[] Function MergeLists(sslBaseAnimation[] List1, sslBaseAnimation[] List2)
	Return sslUtility.MergeAnimationLists(List1, List2)
EndFunction

bool[] Function FindTagged(sslBaseAnimation[] Anims, string Tags)
	Return sslUtility.FindTaggedAnimations(Anims, sslUtility.ArgString(Tags))
EndFunction

String[] Function CreateProxyArray(int aiReturnSize, int aiOnlyCreatures, String asTags = "", String asPackage = "") Global
	Int creatures = 0
	If aiOnlyCreatures > 0
		creatures = -1
	EndIf
	Return SexLabInterface.SceneIds(-1, asTags, "", True, "", -1, -1, creatures, aiReturnSize)
EndFunction

String[] Function GetAllPackages() Global
	Return Utility.CreateStringArray(0)
EndFunction

String[] Function GetByTagsImpl(int aiActorCount, String[] asTags)
	Return SexLabInterface.SceneIds(aiActorCount, SexLabInterface.JoinStrings(asTags), "", True, "", -1, -1, 0, 32)
EndFunction

String[] Function GetByTypeImpl(int aiActorCount, int aiMales, int aiFemales, String[] asTags)
	Return SexLabInterface.SceneIds(aiActorCount, SexLabInterface.JoinStrings(asTags), "", True, "", aiMales, aiFemales, 0, 32)
EndFunction

String[] Function PickByActorsImpl(Actor[] akActors, String[] asTags)
	Return SexLabInterface.SceneIds(akActors.Length, SexLabInterface.JoinStrings(asTags), "", True, SexLabInterface.CreatureKeyOf(akActors), -1, -1, SexLabInterface.CountGender(akActors, 2), 32)
EndFunction

Function SyncBackEnd()
EndFunction

sslBaseAnimation Function GetSetAnimation(String asScene)
	Return SexLabInterface.MakeSceneProxy(asScene, "", "", True)
EndFunction

sslBaseAnimation[] Function AsBaseAnimation(String[] asSceneIDs)
	Return SexLabInterface.ProxiesFor(asSceneIDs, "", "", True)
EndFunction

int Function GetCrtSpecifier()
	Return 0
EndFunction

