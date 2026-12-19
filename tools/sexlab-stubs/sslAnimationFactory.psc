Scriptname sslAnimationFactory extends Quest hidden

sslAnimationSlots Property Slots auto hidden

int Property Male = 0 autoreadonly hidden

int Property Female = 1 autoreadonly hidden

int Property Creature = 2 autoreadonly hidden

int Property CreatureMale = 2 autoreadonly hidden

int Property CreatureFemale = 3 autoreadonly hidden

int Property Vaginal = 1 autoreadonly hidden

int Property Oral = 2 autoreadonly hidden

int Property Anal = 3 autoreadonly hidden

int Property VaginalOral = 4 autoreadonly hidden

int Property VaginalAnal = 5 autoreadonly hidden

int Property OralAnal = 6 autoreadonly hidden

int Property VaginalOralAnal = 7 autoreadonly hidden

int Property Misc = 0 autoreadonly hidden

int Property Sexual = 1 autoreadonly hidden

int Property Foreplay = 2 autoreadonly hidden

Sound Property Squishing auto hidden

Sound Property Sucking auto hidden

Sound Property SexMix auto hidden

Sound Property Squirting auto hidden

bool Property IsCreatureFactory auto hidden

Function PrepareFactory()
EndFunction

Function PrepareFactoryCreatures()
EndFunction

Function RegisterAnimation(string Registrar)
EndFunction

sslBaseAnimation Function Create(int id)
	String sceneId = SexLabInterface.SceneIdAt(id)
	If sceneId == ""
		Return None
	EndIf
	Return SexLabInterface.MakeSceneProxy(sceneId, "", "", True)
EndFunction

Function Initialize()
EndFunction

Function RegisterOtherCategories()
EndFunction

Function RegisterCategory(string Category)
EndFunction

sslBaseAnimation Function RegisterJSON(string Filename)
	Return None
EndFunction

bool Function ValidateJSON(string Filename)
	Return False
EndFunction

Sound Function StringSFX(string sfx)
	Return None
EndFunction

Function FactoryLog(string msg)
	Debug.Trace("[SexLab] AnimationFactory: " + msg)
EndFunction

