Scriptname sslSystemAlias extends ReferenceAlias

SexLabFramework Property SexLab auto

sslSystemConfig Property Config auto

sslActorLibrary Property ActorLib auto

sslThreadLibrary Property ThreadLib auto

sslActorStats Property Stats auto

sslThreadSlots Property ThreadSlots auto

sslAnimationSlots Property AnimSlots auto

sslCreatureAnimationSlots Property CreatureSlots auto

sslVoiceSlots Property VoiceSlots auto

sslExpressionSlots Property ExpressionSlots auto

sslObjectFactory Property Factory auto

int Property CurrentVersion Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

bool Property IsInstalled Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property UpdatePending Hidden
	bool Function Get()
		Return False
	EndFunction
EndProperty

bool Property PreloadDone Hidden
	bool Function Get()
		Return False
	EndFunction
	Function Set(bool aValue)
	EndFunction
EndProperty

bool Function SetupSystem()
	Return True
EndFunction

Function SendVersionEvent(string VersionEvent)
EndFunction

Function CleanTrackedActors()
EndFunction

Function CleanTrackedFactions()
EndFunction

Function CleanActorStorage()
EndFunction

Function ClearFromActorStorage(Form FormRef)
EndFunction

bool Function IsActor(Form FormRef) Global
	Return SexLabUtil.IsActor(FormRef)
EndFunction

bool Function IsImportant(Actor ActorRef, bool Strict = false) Global
	Return SexLabUtil.IsImportant(ActorRef, Strict)
EndFunction

Function Log(string Log, string Type = "NOTICE")
	Debug.Trace("[SexLab] " + Type + ": " + Log)
EndFunction

Function LogAll(string Log)
	Debug.Trace("[SexLab] " + Log)
EndFunction

Function MenuWait()
EndFunction

Function LoadLibs(bool Forced = false)
EndFunction

