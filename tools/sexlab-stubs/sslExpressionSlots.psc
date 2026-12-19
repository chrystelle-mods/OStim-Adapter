Scriptname sslExpressionSlots extends Quest

int Property Slotted auto hidden

sslBaseExpression[] Property Expressions Hidden
	sslBaseExpression[] Function Get()
		Return None
	EndFunction
EndProperty

sslSystemConfig Property Config auto

Actor Property PlayerRef auto

int Property STATUS_NONE = 0 AutoReadOnly Hidden

int Property STATUS_SUBMISSIVE = 1 AutoReadOnly Hidden

int Property STATUS_DOMINANT = 2 AutoReadOnly Hidden

String[] Property Registry
	String[] Function Get()
		Return None
	EndFunction
EndProperty

sslBaseExpression Function PickExpression(Actor ActorRef, Actor VictimRef = none)
	Return PickByStatus(ActorRef, VictimRef == ActorRef, VictimRef && VictimRef != ActorRef)
EndFunction

sslBaseExpression Function PickByStatus(Actor ActorRef, bool IsVictim = false, bool IsAggressor = false)
	sslBaseExpression[] list = GetByStatus(ActorRef, IsVictim, IsAggressor)
	If !list || list.Length == 0
		Return None
	EndIf
	Return list[Utility.RandomInt(0, list.Length - 1)]
EndFunction

sslBaseExpression[] Function GetByStatus(Actor ActorRef, bool IsVictim = false, bool IsAggressor = false)
	Return SexLabInterface.ExpressionObjects(SexLabInterface.ExpressionsForStatus(IsVictim, IsAggressor))
EndFunction

sslBaseExpression Function RandomByTag(string Tag, bool ForFemale = true)
	sslBaseExpression[] list = GetByTag(Tag, ForFemale)
	If !list || list.Length == 0
		Return None
	EndIf
	Return list[Utility.RandomInt(0, list.Length - 1)]
EndFunction

sslBaseExpression[] Function GetByTag(string Tag, bool ForFemale = true)
	Return SexLabInterface.ExpressionObjects(SexLabInterface.ExpressionsWithTag(Tag))
EndFunction

sslBaseExpression Function SelectRandom(bool[] Valid)
	sslBaseExpression[] list = GetList(Valid)
	If !list || list.Length == 0
		Return None
	EndIf
	Return list[Utility.RandomInt(0, list.Length - 1)]
EndFunction

sslBaseExpression[] Function GetList(bool[] Valid)
	String[] names = SexLabInterface.ExpressionNames()
	String picked = ""
	Int i = 0
	While Valid && i < Valid.Length && i < names.Length
		If Valid[i]
			picked = SexLabInterface.CsvAppend(picked, names[i])
		EndIf
		i += 1
	EndWhile
	Return SexLabInterface.ExpressionObjects(StringUtil.Split(picked, ","))
EndFunction

string[] Function GetNames(sslBaseExpression[] SlotList)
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

sslBaseExpression Function GetBySlot(int index)
	String[] names = SexLabInterface.ExpressionNames()
	If index < 0 || index >= names.Length
		Return None
	EndIf
	Return SexLabInterface.MakeExpression(names[index])
EndFunction

bool Function IsRegistered(string Registrar)
	Return SexLabInterface.StringIndex(SexLabInterface.ExpressionNames(), Registrar) >= 0
EndFunction

int Function FindByRegistrar(string Registrar)
	Return SexLabInterface.StringIndex(SexLabInterface.ExpressionNames(), Registrar)
EndFunction

int Function FindByName(string FindName)
	Return SexLabInterface.StringIndex(SexLabInterface.ExpressionNames(), FindName)
EndFunction

sslBaseExpression Function GetByName(string FindName)
	If SexLabInterface.StringIndex(SexLabInterface.ExpressionNames(), FindName) < 0
		Return None
	EndIf
	Return SexLabInterface.MakeExpression(FindName)
EndFunction

sslBaseExpression Function GetbyRegistrar(string Registrar)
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
	Return SexLabInterface.ExpressionNames()
EndFunction

sslBaseExpression[] Function GetSlots(int page = 1, int perpage = 125)
	Return SexLabInterface.ExpressionObjects(SexLabInterface.ExpressionNames())
EndFunction

Function RegisterSlots()
EndFunction

int Function Register(string Registrar)
	Return FindByName(Registrar)
EndFunction

sslBaseExpression Function RegisterExpression(string Registrar, Form CallbackForm = none, ReferenceAlias CallbackAlias = none)
	Return SexLabInterface.MakeExpression(Registrar)
EndFunction

bool Function UnregisterExpression(string Registrar)
	Return False
EndFunction

Function Setup()
EndFunction

Function Log(string msg)
	Debug.Trace("[SexLab] ExpressionSlots: " + msg)
EndFunction

bool Function TestSlots()
	Return True
EndFunction

String[] Function GetAllProfileIDs() Global
	Return SexLabInterface.ExpressionNames()
EndFunction

String[] Function GetExpressionsByStatus(Actor akActor, int aiVictimStatus) Global
	Return SexLabInterface.ExpressionsForStatus(aiVictimStatus == 1, aiVictimStatus == 2)
EndFunction

String[] Function GetExpressionsByTags(Actor akActor, String asTags) Global
	Return SexLabInterface.ExpressionsWithTag(asTags)
EndFunction

Function SyncBackend()
EndFunction

int Function FindEmpty()
	Return -1
EndFunction

