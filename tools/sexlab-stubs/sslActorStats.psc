Scriptname sslActorStats extends sslSystemLibrary

int Property kForeplay Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kVaginal Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kAnal Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kOral Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kPure Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kLewd Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kMales Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kFemales Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kCreatures Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kMasturbation Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kAggressor Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kVictim Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kSexCount Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kPlayerSex Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kSexuality Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kTimeSpent Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kLastRealTime Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kLastGameTime Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kVaginalCount Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kAnalCount Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kOralCount Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Property kStatCount Hidden
	int Function Get()
		Return 0
	EndFunction
EndProperty

int Function FindStat(string Stat)
	Return SexLabInterface.StringIndex(SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "statdef."), Stat)
EndFunction

int Function RegisterStat(string Stat, string Value, string Prepend = "", string Append = "")
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statdef." + Stat, "=" + Value)
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statpre." + Stat, Prepend)
	SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statapp." + Stat, Append)
	Return FindStat(Stat)
EndFunction

int Function GetNumStats()
	Return SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "statdef.").Length
EndFunction

string Function GetNthStat(int i)
	String[] names = SexLabInterface.GetFormKeys(SexLabInterface.AnnotationStore(), "statdef.")
	If i < 0 || i >= names.Length
		Return ""
	EndIf
	Return names[i]
EndFunction

Function Alter(string Name, string NewName = "", string Value = "", string Prepend = "", string Append = "")
	String target = Name
	If NewName != "" && NewName != Name
		RegisterStat(NewName, GetStatDefault(Name), GetStatPrepend(Name), GetStatAppend(Name))
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statdef." + Name, "")
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statpre." + Name, "")
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statapp." + Name, "")
		target = NewName
	EndIf
	If Value != ""
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statdef." + target, "=" + Value)
	EndIf
	If Prepend != ""
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statpre." + target, Prepend)
	EndIf
	If Append != ""
		SexLabInterface.SetFormValue(SexLabInterface.AnnotationStore(), "statapp." + target, Append)
	EndIf
EndFunction

bool Function ClearStat(Actor ActorRef, string Stat)
	If !HasStat(ActorRef, Stat)
		Return False
	EndIf
	SexLabInterface.SetFormValue(ActorRef, "custom." + Stat, "")
	Return True
EndFunction

Function SetStat(Actor ActorRef, string Stat, string Value)
	SexLabInterface.SetFormValue(ActorRef, "custom." + Stat, Value)
EndFunction

int Function AdjustBy(Actor ActorRef, string Stat, int Adjust)
	Int value = (GetStat(ActorRef, Stat) as Int) + Adjust
	SetStat(ActorRef, Stat, value as String)
	Return value
EndFunction

bool Function HasStat(Actor ActorRef, string Stat)
	Return SexLabInterface.GetFormValue(ActorRef, "custom." + Stat) != ""
EndFunction

string Function GetStat(Actor ActorRef, string Stat)
	String value = SexLabInterface.GetFormValue(ActorRef, "custom." + Stat)
	If value == ""
		Return GetStatDefault(Stat)
	EndIf
	Return value
EndFunction

string Function GetStatString(Actor ActorRef, string Stat)
	Return GetStat(ActorRef, Stat)
EndFunction

float Function GetStatFloat(Actor ActorRef, string Stat)
	Return GetStat(ActorRef, Stat) as Float
EndFunction

int Function GetStatInt(Actor ActorRef, string Stat)
	Return GetStat(ActorRef, Stat) as Int
EndFunction

int Function GetStatLevel(Actor ActorRef, string Stat, float Curve = 0.85)
	Return CalcLevel(GetStatFloat(ActorRef, Stat), Curve)
EndFunction

string Function GetStatTitle(Actor ActorRef, string Stat, float Curve = 0.85)
	Return GetTitle(GetStatLevel(ActorRef, Stat, Curve))
EndFunction

string Function GetStatDefault(string Stat)
	String value = SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "statdef." + Stat)
	If value == ""
		Return ""
	EndIf
	Return StringUtil.Substring(value, 1)
EndFunction

string Function GetStatPrepend(string Stat)
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "statpre." + Stat)
EndFunction

string Function GetStatAppend(string Stat)
	Return SexLabInterface.GetFormValue(SexLabInterface.AnnotationStore(), "statapp." + Stat)
EndFunction

string Function GetStatFull(Actor ActorRef, string Stat)
	Return GetStatPrepend(Stat) + GetStat(ActorRef, Stat) + GetStatAppend(Stat)
EndFunction

int Function CalcSexuality(bool IsFemale, int Males, int Females)
	Int total = Males + Females
	If total <= 0
		Return 100
	EndIf
	Int opposite = Males
	If !IsFemale
		opposite = Females
	EndIf
	Return (opposite * 100) / total
EndFunction

float Function CalcLevelFloat(float Total, float Curve = 0.85)
	If Total <= 0.0
		Return 0.0
	EndIf
	Return Math.Pow(Total / 10.0, Curve)
EndFunction

int Function CalcLevel(float Total, float Curve = 0.85)
	Int level = Math.Floor(CalcLevelFloat(Total, Curve))
	If level > 6
		Return 6
	EndIf
	Return level
EndFunction

string Function ZeroFill(string num)
	If StringUtil.GetLength(num) < 2
		Return "0" + num
	EndIf
	Return num
EndFunction

string Function ParseTime(int time)
	If time < 0
		time = 0
	EndIf
	Int hours = time / 3600
	Int minutes = (time / 60) % 60
	Int seconds = time % 60
	Return ZeroFill(hours as String) + ":" + ZeroFill(minutes as String) + ":" + ZeroFill(seconds as String)
EndFunction

bool Function IsSkilled(Actor ActorRef) Global
	Return ActorRef && SexLabInterface.GetFormValue(ActorRef, "tracked") != ""
EndFunction

Function _SeedActor(Actor ActorRef, float RealTime, float GameTime) Global
	If ActorRef && SexLabInterface.GetFormValue(ActorRef, "tracked") == ""
		SexLabInterface.SetFormValue(ActorRef, "tracked", "1")
	EndIf
EndFunction

Function SeedActor(Actor ActorRef)
	_SeedActor(ActorRef, 0.0, 0.0)
EndFunction

float Function _GetSkill(Actor ActorRef, int Stat) Global
	String[] names = SexLabInterface.SkillNameList()
	If Stat < 0 || Stat >= names.Length
		Return 0.0
	EndIf
	Return SexLabInterface.SkillGet(ActorRef, names[Stat])
EndFunction

int Function GetSkill(Actor ActorRef, string Skill)
	Return SexLabInterface.SkillGet(ActorRef, Skill) as Int
EndFunction

float Function GetSkillFloat(Actor ActorRef, string Skill)
	Return SexLabInterface.SkillGet(ActorRef, Skill)
EndFunction

Function _SetSkill(Actor ActorRef, int Stat, float Value) Global
	String[] names = SexLabInterface.SkillNameList()
	If Stat >= 0 && Stat < names.Length
		SexLabInterface.SkillSet(ActorRef, names[Stat], Value)
	EndIf
EndFunction

Function SetSkill(Actor ActorRef, string Skill, int Amount)
	SexLabInterface.SkillSet(ActorRef, Skill, Amount as Float)
EndFunction

Function SetSkillFloat(Actor ActorRef, string Skill, float Amount)
	SexLabInterface.SkillSet(ActorRef, Skill, Amount)
EndFunction

float Function _AdjustSkill(Actor ActorRef, int Stat, float By) Global
	String[] names = SexLabInterface.SkillNameList()
	If Stat < 0 || Stat >= names.Length
		Return 0.0
	EndIf
	Return SexLabInterface.SkillAdjust(ActorRef, names[Stat], By)
EndFunction

Function AdjustSkill(Actor ActorRef, string Skill, int Amount)
	SexLabInterface.SkillAdjust(ActorRef, Skill, Amount as Float)
EndFunction

Function AdjustSkillFloat(Actor ActorRef, string Skill, float Amount)
	SexLabInterface.SkillAdjust(ActorRef, Skill, Amount)
EndFunction

int Function GetSkillLevel(Actor ActorRef, string Skill, float Curve = 0.85)
	Return CalcLevel(SexLabInterface.SkillGet(ActorRef, Skill), Curve)
EndFunction

string Function GetSkillTitle(Actor ActorRef, string Skill, float Curve = 0.85)
	Return GetTitle(GetSkillLevel(ActorRef, Skill, Curve))
EndFunction

string Function GetTitle(int Level)
	String[] titles = StringUtil.Split("Unskilled,Novice,Apprentice,Journeyman,Expert,Master,Grand Master", ",")
	If Level < 0
		Return titles[0]
	ElseIf Level >= titles.Length
		Return titles[titles.Length - 1]
	EndIf
	Return titles[Level]
EndFunction

float[] Function GetSkills(Actor ActorRef) Global
	String[] names = SexLabInterface.SkillNameList()
	Float[] out = Utility.CreateFloatArray(names.Length)
	Int i = 0
	While i < names.Length
		out[i] = SexLabInterface.SkillGet(ActorRef, names[i])
		i += 1
	EndWhile
	Return out
EndFunction

float[] Function GetSkillLevels(Actor ActorRef)
	Float[] out = GetSkills(ActorRef)
	Int i = 0
	While i < out.Length
		out[i] = CalcLevel(out[i]) as Float
		i += 1
	EndWhile
	Return out
EndFunction

Function AddSkillXP(Actor ActorRef, float Foreplay = 0.0, float Vaginal = 0.0, float Anal = 0.0, float Oral = 0.0)
	SexLabInterface.SkillAdjust(ActorRef, "Foreplay", Foreplay)
	SexLabInterface.SkillAdjust(ActorRef, "Vaginal", Vaginal)
	SexLabInterface.SkillAdjust(ActorRef, "Anal", Anal)
	SexLabInterface.SkillAdjust(ActorRef, "Oral", Oral)
EndFunction

int Function GetPure(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "Pure") as Int
EndFunction

int Function GetPureLevel(Actor ActorRef)
	Return CalcLevel(SexLabInterface.SkillGet(ActorRef, "Pure"))
EndFunction

string Function GetPureTitle(Actor ActorRef)
	Return GetTitle(GetPureLevel(ActorRef))
EndFunction

int Function GetLewd(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "Lewd") as Int
EndFunction

int Function GetLewdLevel(Actor ActorRef)
	Return CalcLevel(SexLabInterface.SkillGet(ActorRef, "Lewd"))
EndFunction

string Function GetLewdTitle(Actor ActorRef)
	Return GetTitle(GetLewdLevel(ActorRef))
EndFunction

bool Function IsPure(Actor ActorRef)
	Return GetPurity(ActorRef) >= 0.0
EndFunction

bool Function IsLewd(Actor ActorRef)
	Return GetPurity(ActorRef) < 0.0
EndFunction

float Function GetPurity(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "Pure") - SexLabInterface.SkillGet(ActorRef, "Lewd")
EndFunction

float Function AdjustPurity(Actor ActorRef, float Adjust)
	If Adjust >= 0.0
		SexLabInterface.SkillAdjust(ActorRef, "Pure", Adjust)
	Else
		SexLabInterface.SkillAdjust(ActorRef, "Lewd", -Adjust)
	EndIf
	Return GetPurity(ActorRef)
EndFunction

string Function GetPurityTitle(Actor ActorRef)
	Int level = GetPurityLevel(ActorRef)
	If level < 0
		Return GetLewdTitle(ActorRef)
	EndIf
	Return GetPureTitle(ActorRef)
EndFunction

int Function GetPurityLevel(Actor ActorRef)
	Float purity = GetPurity(ActorRef)
	If purity < 0.0
		Return -CalcLevel(-purity)
	EndIf
	Return CalcLevel(purity)
EndFunction

Function AddPurityXP(Actor ActorRef, float Pure, float Lewd, bool IsAggressive, bool IsVictim, bool WithCreature, int ActorCount, int HadRelation)
	SexLabInterface.SkillAdjust(ActorRef, "Pure", Pure)
	SexLabInterface.SkillAdjust(ActorRef, "Lewd", Lewd)
EndFunction

Function AddSex(Actor ActorRef, float TimeSpent = 0.0, bool WithPlayer = false, bool IsAggressive = false, int Males = 0, int Females = 0, int Creatures = 0)
	SexLabInterface.SkillAdjust(ActorRef, "SexCount", 1.0)
	SexLabInterface.SkillAdjust(ActorRef, "TimeSpent", TimeSpent)
	SexLabInterface.SkillSet(ActorRef, "LastSex.GameTime", Utility.GetCurrentGameTime())
	SexLabInterface.SkillSet(ActorRef, "LastSex.RealTime", SexLabUtil.GetCurrentGameRealTime())
	SexLabInterface.SkillAdjust(ActorRef, "Males", Males as Float)
	SexLabInterface.SkillAdjust(ActorRef, "Females", Females as Float)
	SexLabInterface.SkillAdjust(ActorRef, "Creatures", Creatures as Float)
	If WithPlayer
		SexLabInterface.SkillAdjust(ActorRef, "PlayerSex", 1.0)
	EndIf
	If IsAggressive
		SexLabInterface.SkillAdjust(ActorRef, "Aggressor", 1.0)
	EndIf
EndFunction

int Function SexCount(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "SexCount") as Int
EndFunction

bool Function HadSex(Actor ActorRef)
	Return SexCount(ActorRef) > 0
EndFunction

int Function PlayerSexCount(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "PlayerSex") as Int
EndFunction

bool Function HadPlayerSex(Actor ActorRef)
	Return PlayerSexCount(ActorRef) > 0
EndFunction

Actor Function LastSexPartner(Actor ActorRef)
	Return SexLabInterface.LastOf(ActorRef, "partner")
EndFunction

bool Function HasHadSexTogether(Actor ActorRef1, Actor ActorRef2)
	Return ActorRef1 && ActorRef2 && SexLabInterface.GetFormValue(ActorRef1, "met." + ActorRef2.GetFormID()) != ""
EndFunction

Actor Function LastAggressor(Actor ActorRef)
	Return SexLabInterface.LastOf(ActorRef, "aggressor")
EndFunction

bool Function WasVictimOf(Actor VictimRef, Actor AggressorRef)
	Return VictimRef && AggressorRef && SexLabInterface.GetFormValue(VictimRef, "vic." + AggressorRef.GetFormID()) != ""
EndFunction

Actor Function LastVictim(Actor ActorRef)
	Return SexLabInterface.LastOf(ActorRef, "victim")
EndFunction

bool Function WasAggressorTo(Actor AggressorRef, Actor VictimRef)
	Return VictimRef && AggressorRef && SexLabInterface.GetFormValue(AggressorRef, "asl." + VictimRef.GetFormID()) != ""
EndFunction

Form[] Function CleanActorList(Actor ActorRef, string List)
	String prefix = "met."
	If List == "Victims"
		prefix = "asl."
	ElseIf List == "Aggressors"
		prefix = "vic."
	EndIf
	Actor[] found = SexLabInterface.ActorsUnder(ActorRef, prefix)
	Form[] out = Utility.CreateFormArray(found.Length)
	Int i = 0
	While i < found.Length
		out[i] = found[i]
		i += 1
	EndWhile
	Return out
EndFunction

Actor Function LastActorInList(Actor ActorRef, string List)
	If List == "Victims"
		Return SexLabInterface.LastOf(ActorRef, "victim")
	ElseIf List == "Aggressors"
		Return SexLabInterface.LastOf(ActorRef, "aggressor")
	EndIf
	Return SexLabInterface.LastOf(ActorRef, "partner")
EndFunction

Actor Function MostUsedPlayerSexPartner()
	Actor[] top = MostUsedPlayerSexPartners(1)
	If top.Length == 0
		Return None
	EndIf
	Return top[0]
EndFunction

Actor Function MostUsedPlayerSexPartner2()
	Return MostUsedPlayerSexPartner()
EndFunction

Actor[] Function MostUsedPlayerSexPartners(int MaxActors = 5)
	Actor player = Game.GetPlayer()
	Actor[] partners = SexLabInterface.ActorsUnder(player, "met.")
	Int[] counts = Utility.CreateIntArray(partners.Length)
	Int i = 0
	While i < partners.Length
		counts[i] = SexLabInterface.GetFormValue(player, "met." + partners[i].GetFormID()) as Int
		i += 1
	EndWhile
	Actor[] out = SexLabInterface.ActorsOfSize(0)
	While out.Length < MaxActors && out.Length < partners.Length
		Int best = SexLabUtil.IntMinMaxIndex(counts, True)
		If best < 0 || counts[best] < 0
			Return out
		EndIf
		out = sslUtility.PushActor(partners[best], out)
		counts[best] = -1
	EndWhile
	Return out
EndFunction

Function AdjustSexuality(Actor ActorRef, int Males, int Females)
	Int g = SexLabInterface.Gender(ActorRef)
	Int same = Males
	Int other = Females
	If g == 1
		same = Females
		other = Males
	EndIf
	SexLabInterface.SkillSet(ActorRef, "Sexuality", sslUtility.ClampFloat(SexLabInterface.SkillGet(ActorRef, "Sexuality") + other - same, 0.0, 100.0))
EndFunction

int Function GetSexuality(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "Sexuality") as Int
EndFunction

string Function GetSexualityTitle(Actor ActorRef)
	If IsStraight(ActorRef)
		Return "Heterosexual"
	ElseIf IsGay(ActorRef)
		Return "Homosexual"
	EndIf
	Return "Bisexual"
EndFunction

bool Function IsStraight(Actor ActorRef)
	Return GetSexuality(ActorRef) >= 65
EndFunction

bool Function IsBisexual(Actor ActorRef)
	Return GetSexuality(ActorRef) < 65 && GetSexuality(ActorRef) > 35
EndFunction

bool Function IsGay(Actor ActorRef)
	Return GetSexuality(ActorRef) <= 35
EndFunction

float Function LastSexGameTime(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "LastSex.GameTime")
EndFunction

float Function DaysSinceLastSex(Actor ActorRef)
	Float last = LastSexGameTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (Utility.GetCurrentGameTime() - last) * 1.0
EndFunction

float Function HoursSinceLastSex(Actor ActorRef)
	Float last = LastSexGameTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (Utility.GetCurrentGameTime() - last) * 24.0
EndFunction

float Function MinutesSinceLastSex(Actor ActorRef)
	Float last = LastSexGameTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (Utility.GetCurrentGameTime() - last) * 1440.0
EndFunction

float Function SecondsSinceLastSex(Actor ActorRef)
	Float last = LastSexGameTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (Utility.GetCurrentGameTime() - last) * 86400.0
EndFunction

string Function LastSexTimerString(Actor ActorRef)
	Return ParseTime(SecondsSinceLastSex(ActorRef) as Int)
EndFunction

float Function LastSexRealTime(Actor ActorRef)
	Return SexLabInterface.SkillGet(ActorRef, "LastSex.RealTime")
EndFunction

float Function SecondsSinceLastSexRealTime(Actor ActorRef)
	Float last = LastSexRealTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (SexLabUtil.GetCurrentGameRealTime() - last) * 1.0
EndFunction

float Function MinutesSinceLastSexRealTime(Actor ActorRef)
	Float last = LastSexRealTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (SexLabUtil.GetCurrentGameRealTime() - last) * (1.0 / 60.0)
EndFunction

float Function HoursSinceLastSexRealTime(Actor ActorRef)
	Float last = LastSexRealTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (SexLabUtil.GetCurrentGameRealTime() - last) * (1.0 / 3600.0)
EndFunction

float Function DaysSinceLastSexRealTime(Actor ActorRef)
	Float last = LastSexRealTime(ActorRef)
	If last <= 0.0
		Return -1.0
	EndIf
	Return (SexLabUtil.GetCurrentGameRealTime() - last) * (1.0 / 86400.0)
EndFunction

string Function LastSexTimerStringRealTime(Actor ActorRef)
	Return ParseTime(SecondsSinceLastSexRealTime(ActorRef) as Int)
EndFunction

int Function GetHighestRelationshipRankInList(Actor ActorRef, Actor[] ActorList) Global
	Int best = -4
	Int i = 0
	While ActorList && i < ActorList.Length
		If ActorList[i] && ActorList[i] != ActorRef && ActorRef.GetRelationshipRank(ActorList[i]) > best
			best = ActorRef.GetRelationshipRank(ActorList[i])
		EndIf
		i += 1
	EndWhile
	Return best
EndFunction

Function RecordThread(Actor ActorRef, int Gender, int HadRelation, float StartedAt, float RealTime, float GameTime, bool WithPlayer, Actor VictimRef, int[] Genders, float[] SkillXP) Global
	Float spent = RealTime - StartedAt
	If spent < 0.0
		spent = 0.0
	EndIf
	SexLabInterface.SkillAdjust(ActorRef, "SexCount", 1.0)
	SexLabInterface.SkillAdjust(ActorRef, "TimeSpent", spent)
	SexLabInterface.SkillSet(ActorRef, "LastSex.GameTime", GameTime)
	SexLabInterface.SkillSet(ActorRef, "LastSex.RealTime", SexLabUtil.GetCurrentGameRealTime())
	If WithPlayer && ActorRef != Game.GetPlayer()
		SexLabInterface.SkillAdjust(ActorRef, "PlayerSex", 1.0)
	EndIf
	If VictimRef == ActorRef
		SexLabInterface.SkillAdjust(ActorRef, "Victim", 1.0)
	ElseIf VictimRef
		SexLabInterface.SkillAdjust(ActorRef, "Aggressor", 1.0)
	EndIf
	If SkillXP && SkillXP.Length >= 4
		SexLabInterface.SkillAdjust(ActorRef, "Foreplay", SkillXP[0])
		SexLabInterface.SkillAdjust(ActorRef, "Vaginal", SkillXP[1])
		SexLabInterface.SkillAdjust(ActorRef, "Anal", SkillXP[2])
		SexLabInterface.SkillAdjust(ActorRef, "Oral", SkillXP[3])
	EndIf
EndFunction

Function AddPartners(Actor ActorRef, Actor[] AllPositions, Actor[] Victims)
	Bool isVictim = Victims && SexLabInterface.ActorIndex(Victims, ActorRef) >= 0
	Int i = 0
	While AllPositions && i < AllPositions.Length
		Actor other = AllPositions[i]
		Int encounter = 0
		If isVictim && SexLabInterface.ActorIndex(Victims, other) < 0
			encounter = 1
		ElseIf !isVictim && Victims && SexLabInterface.ActorIndex(Victims, other) >= 0
			encounter = 2
		EndIf
		SexLabInterface.AddEncounter(ActorRef, other, encounter)
		i += 1
	EndWhile
EndFunction

Function TrimList(Actor ActorRef, string List, int count)
EndFunction

Function _ResetStats(Actor ActorRef) Global
	SexLabInterface.ResetStats(ActorRef)
EndFunction

Function ResetStats(Actor ActorRef)
	SexLabInterface.ResetStats(ActorRef)
EndFunction

Function EmptyStats(Actor ActorRef)
	SexLabInterface.ResetStats(ActorRef)
EndFunction

Actor[] Function GetAllSkilledActors() Global
	Return SexLabInterface.ActorsWithValue("tracked")
EndFunction

Function ClearNPCSexSkills()
	Actor[] tracked = SexLabInterface.ActorsWithValue("tracked")
	Actor player = Game.GetPlayer()
	Int i = 0
	While i < tracked.Length
		If tracked[i] != player
			SexLabInterface.ResetStats(tracked[i])
		EndIf
		i += 1
	EndWhile
EndFunction

Function Setup()
EndFunction

Function ClearCustomStats(Form FormRef)
	SexLabInterface.ClearFormValues(FormRef, "custom.")
EndFunction

Function UpgradeLegacyStats(Form FormRef, bool IsImportant)
EndFunction

Function ClearLegacyStats(Form FormRef)
EndFunction

int Function GetGender(Actor ActorRef)
	Return SexLabInterface.Gender(ActorRef)
EndFunction

int Function StatID(string Name)
	Return SexLabInterface.StringIndex(SexLabInterface.SkillNameList(), Name)
EndFunction

string Function PrintSkills(Actor ActorRef)
	String[] names = SexLabInterface.SkillNameList()
	String out = ""
	Int i = 0
	While i < names.Length
		out += names[i] + "=" + SexLabInterface.SkillGet(ActorRef, names[i]) + " "
		i += 1
	EndWhile
	Return out
EndFunction

bool Function HasInt(Actor ActorRef, string Stat)
	Return HasStat(ActorRef, Stat)
EndFunction

bool Function HasFloat(Actor ActorRef, string Stat)
	Return HasStat(ActorRef, Stat)
EndFunction

bool Function HasStr(Actor ActorRef, string Stat)
	Return HasStat(ActorRef, Stat)
EndFunction

int Function GetInt(Actor ActorRef, string Stat)
	Return GetStat(ActorRef, Stat) as Int
EndFunction

float Function GetFloat(Actor ActorRef, string Stat)
	Return GetStat(ActorRef, Stat) as Float
EndFunction

string Function GetStr(Actor ActorRef, string Stat)
	Return GetStat(ActorRef, Stat)
EndFunction

Function SetInt(Actor ActorRef, string Stat, int Value)
	SetStat(ActorRef, Stat, Value as String)
EndFunction

Function SetFloat(Actor ActorRef, string Stat, float Value)
	SetStat(ActorRef, Stat, Value as String)
EndFunction

Function SetStr(Actor ActorRef, string Stat, string Value)
	SetStat(ActorRef, Stat, Value)
EndFunction

Function ClearInt(Actor ActorRef, string Stat)
	ClearStat(ActorRef, Stat)
EndFunction

Function ClearFloat(Actor ActorRef, string Stat)
	ClearStat(ActorRef, Stat)
EndFunction

Function ClearStr(Actor ActorRef, string Stat)
	ClearStat(ActorRef, Stat)
EndFunction

Function AdjustInt(Actor ActorRef, string Stat, int Amount)
	AdjustBy(ActorRef, Stat, Amount)
EndFunction

Function AdjustFloat(Actor ActorRef, string Stat, float Amount)
	FloatAdjustBy(ActorRef, Stat, Amount)
EndFunction

Function Tester()
EndFunction

String[] Function GetEveryStatisticID() Global
	Return SexLabInterface.SkillNameList()
EndFunction

float Function GetLegacyStatistic(Actor akActor, int id) Global
	Return _GetSkill(akActor, id)
EndFunction

float[] Function GetAllLegycSkills(Actor akActor) Global
	Return GetSkills(akActor)
EndFunction

Function SetLegacyStatistic(Actor akActor, int id, float afValue) Global
	_SetSkill(akActor, id, afValue)
EndFunction

String[] Function SkillNames()
	Return SexLabInterface.SkillNameList()
EndFunction

String[] Function StatTitles() Global
	Return StringUtil.Split("Unskilled,Novice,Apprentice,Journeyman,Expert,Master,Grand Master", ",")
EndFunction

float Function FloatAdjustBy(Actor ActorRef, string Stat, float Adjust)
	Float value = (GetStat(ActorRef, Stat) as Float) + Adjust
	SetStat(ActorRef, Stat, value as String)
	Return value
EndFunction

Function _SetSkil(Actor ActorRef, int Stat, float Value) Global
	_SetSkill(ActorRef, Stat, Value)
EndFunction

