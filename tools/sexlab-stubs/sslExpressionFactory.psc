Scriptname sslExpressionFactory extends Quest hidden

sslExpressionSlots Property Slots auto hidden

int Property Male = 0 autoreadonly hidden

int Property Female = 1 autoreadonly hidden

int Property MaleFemale = -1 autoreadonly hidden

int Property Phoneme = 0 autoreadonly hidden

int Property Modifier = 16 autoreadonly hidden

int Property Expression = 30 autoreadonly hidden

Function PrepareFactory()
EndFunction

Function RegisterExpression(string Registrar)
EndFunction

sslBaseExpression Function Create(int id)
	String[] names = SexLabInterface.ExpressionNames()
	If id < 0 || id >= names.Length
		Return None
	EndIf
	Return SexLabInterface.MakeExpression(names[id])
EndFunction

Function Initialize()
EndFunction

