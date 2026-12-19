Scriptname sslVoiceFactory extends Quest hidden

sslVoiceSlots Property Slots auto hidden

int Property Male = 0 autoreadonly hidden

int Property Female = 1 autoreadonly hidden

int Property MaleFemale = -1 autoreadonly hidden

int Property Creature = 2 autoreadonly hidden

int Property CreatureMale = 2 autoreadonly hidden

int Property CreatureFemale = 3 autoreadonly hidden

Function PrepareFactory()
EndFunction

Function RegisterVoice(string Registrar)
EndFunction

sslBaseVoice Function Create(int id)
	String[] names = SexLabInterface.VoiceNames()
	If id < 0 || id >= names.Length
		Return None
	EndIf
	Return SexLabInterface.MakeVoice(names[id])
EndFunction

Function Initialize()
EndFunction

