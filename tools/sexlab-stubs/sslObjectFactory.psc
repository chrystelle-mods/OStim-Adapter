Scriptname sslObjectFactory extends sslSystemLibrary

int Function Male() Global
	Return 0
EndFunction

int Function Female() Global
	Return 1
EndFunction

int Function MaleFemale() Global
	Return -1
EndFunction

int Function Creature() Global
	Return 2
EndFunction

int Function CreatureMale() Global
	Return 2
EndFunction

int Function CreatureFemale() Global
	Return 3
EndFunction

int Function Vaginal() Global
	Return 1
EndFunction

int Function Oral() Global
	Return 2
EndFunction

int Function Anal() Global
	Return 3
EndFunction

int Function VaginalOral() Global
	Return 4
EndFunction

int Function VaginalAnal() Global
	Return 5
EndFunction

int Function OralAnal() Global
	Return 6
EndFunction

int Function VaginalOralAnal() Global
	Return 7
EndFunction

Sound Function Squishing() Global
	Return None
EndFunction

Sound Function Sucking() Global
	Return None
EndFunction

Sound Function SexMix() Global
	Return None
EndFunction

Sound Function Squirting() Global
	Return None
EndFunction

int Function Phoneme() Global
	Return 0
EndFunction

int Function Modifier() Global
	Return 1
EndFunction

int Function Expression() Global
	Return 2
EndFunction

sslBaseAnimation[] Function GetOwnerAnimations(Form Owner)
	Return None
EndFunction

sslBaseAnimation Function NewAnimation(string Token, Form Owner)
	sslBaseAnimation made = SexLabInterface.MakeRequest(0, "", "", True)
	If made
		made.FUName = Token
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "token.anim." + Token, made.RequestID as String)
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "owner.anim." + Token, Owner.GetFormID() as String)
	EndIf
	Return made
EndFunction

sslBaseAnimation Function GetSetAnimation(string Token, string Callback, Form Owner)
	sslBaseAnimation found = GetAnimation(Token)
	If found
		Return found
	EndIf
	Return NewAnimation(Token, Owner)
EndFunction

sslBaseAnimation Function NewAnimationCopy(string Token, sslBaseAnimation CopyFrom, Form Owner)
	Return NewAnimation(Token, Owner)
EndFunction

sslBaseAnimation Function GetAnimation(string Token)
	If !HasAnimation(Token)
		Return None
	EndIf
	sslBaseAnimation found = SexLabInterface.MakeRequest(0, "", "", True)
	found.FUName = Token
	Return found
EndFunction

int Function FindAnimation(string Token)
	Return SexLabInterface.StringIndex(SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "token.anim."), Token)
EndFunction

bool Function HasAnimation(string Token)
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "token.anim." + Token) != ""
EndFunction

bool Function ReleaseAnimation(string Token)
	If !HasAnimation(Token)
		Return False
	EndIf
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "token.anim." + Token, "")
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "owner.anim." + Token, "")
	Return True
EndFunction

int Function ReleaseOwnerAnimations(Form Owner)
	Return SexLabInterface.ReleaseOwned("anim", Owner)
EndFunction

sslBaseAnimation Function MakeAnimationRegistered(string Token)
	Return GetAnimation(Token)
EndFunction

sslBaseVoice[] Function GetOwnerVoices(Form Owner)
	Return None
EndFunction

sslBaseVoice Function NewVoice(string Token, Form Owner)
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "token.voice." + Token, "1")
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "owner.voice." + Token, Owner.GetFormID() as String)
	Return SexLabInterface.MakeVoice(Token)
EndFunction

sslBaseVoice Function GetSetVoice(string Token, string Callback, Form Owner)
	Return NewVoice(Token, Owner)
EndFunction

sslBaseVoice Function NewVoiceCopy(string Token, sslBaseVoice CopyFrom, Form Owner)
	Return NewVoice(Token, Owner)
EndFunction

sslBaseVoice Function GetVoice(string Token)
	If !HasVoice(Token)
		Return None
	EndIf
	Return SexLabInterface.MakeVoice(Token)
EndFunction

int Function FindVoice(string Token)
	Return SexLabInterface.StringIndex(SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "token.voice."), Token)
EndFunction

bool Function HasVoice(string Token)
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "token.voice." + Token) != ""
EndFunction

bool Function ReleaseVoice(string Token)
	If !HasVoice(Token)
		Return False
	EndIf
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "token.voice." + Token, "")
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "owner.voice." + Token, "")
	Return True
EndFunction

int Function ReleaseOwnerVoices(Form Owner)
	Return SexLabInterface.ReleaseOwned("voice", Owner)
EndFunction

sslBaseVoice Function MakeVoiceRegistered(string Token)
	Return GetVoice(Token)
EndFunction

sslBaseExpression[] Function GetOwnerExpressions(Form Owner)
	Return None
EndFunction

sslBaseExpression Function NewExpression(string Token, Form Owner)
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "token.expr." + Token, "1")
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "owner.expr." + Token, Owner.GetFormID() as String)
	Return SexLabInterface.MakeExpression(Token)
EndFunction

sslBaseExpression Function GetSetExpression(string Token, string Callback, Form Owner)
	Return NewExpression(Token, Owner)
EndFunction

sslBaseExpression Function NewExpressionCopy(string Token, sslBaseExpression CopyFrom, Form Owner)
	Return NewExpression(Token, Owner)
EndFunction

sslBaseExpression Function GetExpression(string Token)
	If !HasExpression(Token)
		Return None
	EndIf
	Return SexLabInterface.MakeExpression(Token)
EndFunction

int Function FindExpression(string Token)
	Return SexLabInterface.StringIndex(SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "token.expr."), Token)
EndFunction

bool Function HasExpression(string Token)
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "token.expr." + Token) != ""
EndFunction

bool Function ReleaseExpression(string Token)
	If !HasExpression(Token)
		Return False
	EndIf
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "token.expr." + Token, "")
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "owner.expr." + Token, "")
	Return True
EndFunction

int Function ReleaseOwnerExpressions(Form Owner)
	Return SexLabInterface.ReleaseOwned("expr", Owner)
EndFunction

sslBaseExpression Function MakeExpressionRegistered(string Token)
	Return GetExpression(Token)
EndFunction

Function SendCallback(string Token, int Slot, Form CallbackForm = none, ReferenceAlias CallbackAlias = none) Global
EndFunction

Function Setup()
EndFunction

Function Cleanup()
EndFunction

sslBaseAnimation Function CopyAnimation(sslBaseAnimation Copy, sslBaseAnimation Orig)
	Return Copy
EndFunction

sslBaseVoice Function CopyVoice(sslBaseVoice Copy, sslBaseVoice Orig)
	Return Copy
EndFunction

sslBaseExpression Function CopyExpression(sslBaseExpression Copy, sslBaseExpression Orig)
	Return Copy
EndFunction

int Function Misc() Global
	Return 0
EndFunction

int Function Sexual() Global
	Return 1
EndFunction

int Function Foreplay() Global
	Return 2
EndFunction

