Scriptname sslSystemLibrary extends Quest hidden

sslSystemConfig Property Config Hidden
	sslSystemConfig Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslSystemConfig
	EndFunction
EndProperty

sslActorLibrary Property ActorLib Hidden
	sslActorLibrary Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslActorLibrary
	EndFunction
EndProperty

sslThreadLibrary Property ThreadLib Hidden
	sslThreadLibrary Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslThreadLibrary
	EndFunction
EndProperty

sslActorStats Property Stats Hidden
	sslActorStats Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslActorStats
	EndFunction
EndProperty

sslThreadSlots Property ThreadSlots Hidden
	sslThreadSlots Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslThreadSlots
	EndFunction
EndProperty

sslAnimationSlots Property AnimSlots Hidden
	sslAnimationSlots Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslAnimationSlots
	EndFunction
EndProperty

sslCreatureAnimationSlots Property CreatureSlots Hidden
	sslCreatureAnimationSlots Function Get()
		Return Game.GetFormFromFile(0x0664FB, "SexLab.esm") as sslCreatureAnimationSlots
	EndFunction
EndProperty

sslVoiceSlots Property VoiceSlots Hidden
	sslVoiceSlots Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslVoiceSlots
	EndFunction
EndProperty

sslExpressionSlots Property ExpressionSlots Hidden
	sslExpressionSlots Function Get()
		Return Game.GetFormFromFile(0xD62, "SexLab.esm") as sslExpressionSlots
	EndFunction
EndProperty

Actor Property PlayerRef auto

bool Property InDebugMode auto hidden

Function LoadLibs(bool Forced = false)
EndFunction

Function Setup()
EndFunction

Function Log(string msg, string Type = "NOTICE")
	Debug.Trace("[SexLab] " + Type + ": " + msg)
EndFunction

