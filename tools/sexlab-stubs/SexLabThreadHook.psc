Scriptname SexLabThreadHook extends ReferenceAlias Hidden

bool Property bAutoegisterOnInit = true Auto

Function OnAnimationStarting(SexLabThread akThread)
EndFunction

Function OnStageStart(SexLabThread akThread)
EndFunction

Function OnStageEnd(SexLabThread akThread)
EndFunction

Function OnAnimationEnd(SexLabThread akThread)
EndFunction

Function Register()
	SexLabInterface.RegisterHook(Self, True)
EndFunction

Function Unregister()
	SexLabInterface.RegisterHook(Self, False)
EndFunction

bool Function IsLocked(SexLabThread akThread)
	Return akThread && SexLabInterface.ThreadGetVar(akThread.GetThreadID(), SexLabInterface.HookKey(Self)) == "1"
EndFunction

Function SetLocked(SexLabThread akThread, bool abLocked)
	If !akThread
		Return
	EndIf
	If abLocked
		SexLabInterface.ThreadSetVar(akThread.GetThreadID(), SexLabInterface.HookKey(Self), "1")
	Else
		SexLabInterface.ThreadSetVar(akThread.GetThreadID(), SexLabInterface.HookKey(Self), "")
	EndIf
EndFunction

