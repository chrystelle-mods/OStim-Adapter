Scriptname sslThreadSlots extends Quest

sslSystemConfig Property Config auto

SexLabFramework Property SexLab auto hidden

sslThreadController[] Property Threads Hidden
	sslThreadController[] Function Get()
		Return None
	EndFunction
EndProperty

sslThreadModel Function PickModel(float TimeOut = 30.0)
	Return SexLabUtil.GetAPI().NewThread(TimeOut)
EndFunction

sslThreadController Function GetController(int tid)
	Return SexLabInterface.ThreadQuest(tid) as sslThreadController
EndFunction

int Function FindActorController(Actor ActorRef)
	Return SexLabInterface.ThreadOfActor(ActorRef)
EndFunction

sslThreadController Function GetActorController(Actor ActorRef)
	Return SexLabInterface.Controller(SexLabInterface.ThreadOfActor(ActorRef))
EndFunction

bool Function IsRunning()
	Return ActiveThreads() > 0
EndFunction

int Function ActiveThreads()
	Int count = 0
	Int i = 0
	While i < 15
		If SexLabInterface.ThreadRunning(i)
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

Function StopThread(sslThreadController Slot)
	If Slot
		Slot.EndAnimation(False)
	EndIf
EndFunction

Function StopAll()
	Int i = 0
	While i < 15
		If SexLabInterface.ThreadRunning(i)
			OThread.Stop(SexLabInterface.ThreadOStimId(i))
		EndIf
		i += 1
	EndWhile
EndFunction

Function Setup()
EndFunction

bool Function TestSlots()
	Return True
EndFunction

Function Log(string msg)
	Debug.Trace("[SexLab] ThreadSlots: " + msg)
EndFunction

int Function GetTotalThreadCount() Global
	Return 15
EndFunction

SexLabThread Function GetThread(int aiThreadID)
	Return SexLabInterface.ThreadQuest(aiThreadID) as SexLabThread
EndFunction

SexLabThread Function GetThreadByActor(Actor akActor)
	Int t = SexLabInterface.ThreadOfActor(akActor)
	If t < 0
		Return None
	EndIf
	Return SexLabInterface.ThreadQuest(t) as SexLabThread
EndFunction

Function InstallSlots()
EndFunction

