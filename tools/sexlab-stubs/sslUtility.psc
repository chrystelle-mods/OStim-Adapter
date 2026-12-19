Scriptname sslUtility hidden

sslBaseAnimation[] Function PushAnimation(sslBaseAnimation var, sslBaseAnimation[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	sslBaseAnimation[] out = AnimationArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

sslBaseAnimation[] Function IncreaseAnimation(int by, sslBaseAnimation[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	sslBaseAnimation[] out = AnimationArray(n + by)
	Int i = 0
	While i < n && i < out.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseAnimation[] Function EmptyAnimationArray() Global
	Return None
EndFunction

sslBaseAnimation[] Function MergeAnimationLists(sslBaseAnimation[] List1, sslBaseAnimation[] List2) Global
	Int a = 0
	Int b = 0
	If List1
		a = List1.Length
	EndIf
	If List2
		b = List2.Length
	EndIf
	sslBaseAnimation[] out = AnimationArray(a + b)
	Int i = 0
	While i < a
		out[i] = List1[i]
		i += 1
	EndWhile
	i = 0
	While i < b
		out[a + i] = List2[i]
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseAnimation[] Function FilterTaggedAnimations(sslBaseAnimation[] Anims, string[] Tags, bool HasTag = true) Global
	Int n = 0
	If Anims
		n = Anims.Length
	EndIf
	Bool[] keep = Utility.CreateBoolArray(n)
	Int count = 0
	Int i = 0
	While i < n
		keep[i] = Anims[i] && Anims[i].HasOneTag(Tags) == HasTag
		If keep[i]
			count += 1
		EndIf
		i += 1
	EndWhile
	sslBaseAnimation[] out = AnimationArray(count)
	Int j = 0
	i = 0
	While i < n
		If keep[i]
			out[j] = Anims[i]
			j += 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseAnimation[] Function RemoveTaggedAnimations(sslBaseAnimation[] Anims, string[] Tags) Global
	Return FilterTaggedAnimations(Anims, Tags, False)
EndFunction

bool[] Function FindTaggedAnimations(sslBaseAnimation[] Anims, string[] Tags) Global
	Int n = 0
	If Anims
		n = Anims.Length
	EndIf
	Bool[] out = Utility.CreateBoolArray(n)
	Int i = 0
	While i < n
		out[i] = Anims[i] && Anims[i].HasOneTag(Tags)
		i += 1
	EndWhile
	Return out
EndFunction

sslBaseAnimation Function AnimationIfElse(bool isTrue, sslBaseAnimation returnTrue, sslBaseAnimation returnFalse) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

sslBaseAnimation[] Function AnimationArrayIfElse(bool isTrue, sslBaseAnimation[] returnTrue, sslBaseAnimation[] returnFalse) Global
	If isTrue
		Return returnTrue
	EndIf
	Return returnFalse
EndFunction

sslBaseAnimation[] Function ShuffleAnimations(sslBaseAnimation[] Anims) Global
	Int n = 0
	If Anims
		n = Anims.Length
	EndIf
	sslBaseAnimation[] out = AnimationArray(n)
	Int i = 0
	While i < n
		out[i] = Anims[i]
		i += 1
	EndWhile
	i = n
	While i > 1
		i -= 1
		Int j = Utility.RandomInt(0, i)
		sslBaseAnimation tmp = out[i]
		out[i] = out[j]
		out[j] = tmp
	EndWhile
	Return out
EndFunction

sslBaseAnimation[] Function RemoveDupesFromList(sslBaseAnimation[] List, sslBaseAnimation[] Removing, bool PreventAll = true) Global
	Int n = 0
	If List
		n = List.Length
	EndIf
	Bool[] keep = Utility.CreateBoolArray(n)
	Int count = 0
	Int i = 0
	While i < n
		keep[i] = List[i] != None && (!Removing || Removing.Find(List[i]) < 0)
		If keep[i] && PreventAll && List.Find(List[i]) < i
			keep[i] = False
		EndIf
		If keep[i]
			count += 1
		EndIf
		i += 1
	EndWhile
	sslBaseAnimation[] out = AnimationArray(count)
	Int j = 0
	i = 0
	While i < n
		If keep[i]
			out[j] = List[i]
			j += 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

string[] Function GetAnimationNames(sslBaseAnimation[] List) Global
	Int n = 0
	If List
		n = List.Length
	EndIf
	String[] out = Utility.CreateStringArray(n)
	Int i = 0
	While i < n
		If List[i]
			out[i] = List[i].Name
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

string[] Function GetAllAnimationTagsInArray(sslBaseAnimation[] List) Global
	String[] out = Utility.CreateStringArray(0)
	Int i = 0
	While List && i < List.Length
		If List[i]
			String[] tags = List[i].GetTags()
			Int j = 0
			While tags && j < tags.Length
				If tags[j] != "" && SexLabInterface.StringIndex(out, tags[j]) < 0
					out = PushString(tags[j], out)
				EndIf
				j += 1
			EndWhile
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

int Function IndexTravel(int CurrentIndex, int ArrayLength, bool Reverse = false) Global
	If ArrayLength <= 0
		Return 0
	EndIf
	If Reverse
		CurrentIndex -= 1
	Else
		CurrentIndex += 1
	EndIf
	Return WrapIndex(CurrentIndex, ArrayLength)
EndFunction

string Function Trim(string var) Global
	Int a = 0
	Int b = StringUtil.GetLength(var)
	While a < b && (StringUtil.GetNthChar(var, a) == " " || StringUtil.GetNthChar(var, a) == "\t")
		a += 1
	EndWhile
	While b > a && (StringUtil.GetNthChar(var, b - 1) == " " || StringUtil.GetNthChar(var, b - 1) == "\t")
		b -= 1
	EndWhile
	If b <= a
		Return ""
	EndIf
	Return StringUtil.Substring(var, a, b - a)
EndFunction

string Function RemoveString(string str, string toRemove, int startindex = 0) Global
	Int cut = StringUtil.GetLength(toRemove)
	If cut == 0
		Return str
	EndIf
	Int at = StringUtil.Find(str, toRemove, startindex)
	While at >= 0
		String head = ""
		If at > 0
			head = StringUtil.Substring(str, 0, at)
		EndIf
		str = head + StringUtil.Substring(str, at + cut)
		at = StringUtil.Find(str, toRemove, at)
	EndWhile
	Return str
EndFunction

string Function MakeArgs(string delimiter, string arg1, string arg2 = "", string arg3 = "", string arg4 = "", string arg5 = "") Global
	String out = arg1
	If arg2 != ""
		out += delimiter + arg2
	EndIf
	If arg3 != ""
		out += delimiter + arg3
	EndIf
	If arg4 != ""
		out += delimiter + arg4
	EndIf
	If arg5 != ""
		out += delimiter + arg5
	EndIf
	Return out
EndFunction

Actor[] Function MakeActorArray(Actor Actor1 = none, Actor Actor2 = none, Actor Actor3 = none, Actor Actor4 = none, Actor Actor5 = none) Global
	Return SexLabInterface.ActorArray(Actor1, Actor2, Actor3, Actor4, Actor5)
EndFunction

bool[] Function BoolArray(int size) Global
	Return Utility.CreateBoolArray(size)
EndFunction

float[] Function FloatArray(int size) Global
	Return Utility.CreateFloatArray(size)
EndFunction

int[] Function IntArray(int size) Global
	Return Utility.CreateIntArray(size)
EndFunction

string[] Function StringArray(int size) Global
	Return Utility.CreateStringArray(size)
EndFunction

Form[] Function FormArray(int size) Global
	Return Utility.CreateFormArray(size)
EndFunction

Actor[] Function ActorArray(int size) Global
	Return SexLabInterface.ActorsOfSize(size)
EndFunction

string[] Function ArgString(string args, string delimiter = ",") Global
	String[] parts = StringUtil.Split(args, delimiter)
	Int i = 0
	While parts && i < parts.Length
		parts[i] = Trim(parts[i])
		i += 1
	EndWhile
	Return parts
EndFunction

Actor[] Function PushActor(Actor var, Actor[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Actor[] out = ActorArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

int Function CountNone(form[] Array) Global
	Int count = 0
	Int i = 0
	While Array && i < Array.Length
		If !Array[i]
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountTrue(bool[] Array) Global
	Int count = 0
	Int i = 0
	While Array && i < Array.Length
		If Array[i]
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int Function CountEmpty(string[] Array) Global
	Int count = 0
	Int i = 0
	While Array && i < Array.Length
		If Array[i] == ""
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

int[] Function SliceIntArray(int[] Array, int startindex = 0, int endindex = -1) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	If endindex < 0 || endindex >= n
		endindex = n - 1
	EndIf
	If startindex < 0
		startindex = 0
	EndIf
	If endindex < startindex
		Return Utility.CreateIntArray(0)
	EndIf
	Int[] out = Utility.CreateIntArray(endindex - startindex + 1)
	Int i = 0
	While i < out.Length
		out[i] = Array[startindex + i]
		i += 1
	EndWhile
	Return out
EndFunction

float Function AddFloatValues(float[] Array) Global
	Float total = 0.0
	Int i = 0
	While Array && i < Array.Length
		total += Array[i]
		i += 1
	EndWhile
	Return total
EndFunction

int Function AddIntValues(int[] Array) Global
	Int total = 0
	Int i = 0
	While Array && i < Array.Length
		total += Array[i]
		i += 1
	EndWhile
	Return total
EndFunction

int[] Function IncreaseInt(int by, int[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Int[] out = IntArray(n + by)
	Int i = 0
	While i < n && i < out.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

int[] Function TrimIntArray(int[] Array, int len) Global
	Int[] out = IntArray(len)
	Int i = 0
	While i < out.Length && Array && i < Array.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

int[] Function PushInt(int var, int[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Int[] out = IntArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

int[] Function MergeIntArray(int[] Push, int[] Array) Global
	Int a = 0
	Int b = 0
	If Array
		a = Array.Length
	EndIf
	If Push
		b = Push.Length
	EndIf
	Int[] out = IntArray(a + b)
	Int i = 0
	While i < a
		out[i] = Array[i]
		i += 1
	EndWhile
	i = 0
	While i < b
		out[a + i] = Push[i]
		i += 1
	EndWhile
	Return out
EndFunction

int Function ClampInt(int value, int min, int max) Global
	If value < min
		Return min
	ElseIf value > max
		Return max
	EndIf
	Return value
EndFunction

int[] Function EmptyIntArray() Global
	Return Utility.CreateIntArray(0)
EndFunction

int Function WrapIndex(int index, int len) Global
	If len <= 0
		Return 0
	EndIf
	While index < 0
		index += len
	EndWhile
	Return index % len
EndFunction

float[] Function IncreaseFloat(int by, float[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Float[] out = FloatArray(n + by)
	Int i = 0
	While i < n && i < out.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

float[] Function TrimFloatArray(float[] Array, int len) Global
	Float[] out = FloatArray(len)
	Int i = 0
	While i < out.Length && Array && i < Array.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

float[] Function PushFloat(float var, float[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Float[] out = FloatArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

float[] Function MergeFloatArray(float[] Push, float[] Array) Global
	Int a = 0
	Int b = 0
	If Array
		a = Array.Length
	EndIf
	If Push
		b = Push.Length
	EndIf
	Float[] out = FloatArray(a + b)
	Int i = 0
	While i < a
		out[i] = Array[i]
		i += 1
	EndWhile
	i = 0
	While i < b
		out[a + i] = Push[i]
		i += 1
	EndWhile
	Return out
EndFunction

float Function ClampFloat(float value, float min, float max) Global
	If value < min
		Return min
	ElseIf value > max
		Return max
	EndIf
	Return value
EndFunction

float[] Function EmptyFloatArray() Global
	Return Utility.CreateFloatArray(0)
EndFunction

string[] Function IncreaseString(int by, string[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	String[] out = StringArray(n + by)
	Int i = 0
	While i < n && i < out.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

string[] Function TrimStringArray(string[] Array, int len) Global
	String[] out = StringArray(len)
	Int i = 0
	While i < out.Length && Array && i < Array.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

string[] Function PushString(string var, string[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	String[] out = StringArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

string[] Function MergeStringArray(string[] Push, string[] Array) Global
	Int a = 0
	Int b = 0
	If Array
		a = Array.Length
	EndIf
	If Push
		b = Push.Length
	EndIf
	String[] out = StringArray(a + b)
	Int i = 0
	While i < a
		out[i] = Array[i]
		i += 1
	EndWhile
	i = 0
	While i < b
		out[a + i] = Push[i]
		i += 1
	EndWhile
	Return out
EndFunction

string[] Function ClearEmpty(string[] Array) Global
	Int keep = 0
	Int i = 0
	While Array && i < Array.Length
		If Array[i] != ""
			keep += 1
		EndIf
		i += 1
	EndWhile
	String[] out = Utility.CreateStringArray(keep)
	Int j = 0
	i = 0
	While Array && i < Array.Length
		If Array[i] != ""
			out[j] = Array[i]
			j += 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

string[] Function EmptyStringArray() Global
	Return Utility.CreateStringArray(0)
EndFunction

bool[] Function IncreaseBool(int by, bool[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Bool[] out = BoolArray(n + by)
	Int i = 0
	While i < n && i < out.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

bool[] Function TrimBoolArray(bool[] Array, int len) Global
	Bool[] out = BoolArray(len)
	Int i = 0
	While i < out.Length && Array && i < Array.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

bool[] Function PushBool(bool var, bool[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Bool[] out = BoolArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

bool[] Function MergeBoolArray(bool[] Push, bool[] Array) Global
	Int a = 0
	Int b = 0
	If Array
		a = Array.Length
	EndIf
	If Push
		b = Push.Length
	EndIf
	Bool[] out = BoolArray(a + b)
	Int i = 0
	While i < a
		out[i] = Array[i]
		i += 1
	EndWhile
	i = 0
	While i < b
		out[a + i] = Push[i]
		i += 1
	EndWhile
	Return out
EndFunction

bool[] Function EmptyBoolArray() Global
	Return Utility.CreateBoolArray(0)
EndFunction

form[] Function IncreaseForm(int by, form[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Form[] out = FormArray(n + by)
	Int i = 0
	While i < n && i < out.Length
		out[i] = Array[i]
		i += 1
	EndWhile
	Return out
EndFunction

form[] Function PushForm(form var, form[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	Form[] out = FormArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = var
	Return out
EndFunction

form[] Function MergeFormArray(form[] Push, form[] Array) Global
	Int a = 0
	Int b = 0
	If Array
		a = Array.Length
	EndIf
	If Push
		b = Push.Length
	EndIf
	Form[] out = FormArray(a + b)
	Int i = 0
	While i < a
		out[i] = Array[i]
		i += 1
	EndWhile
	i = 0
	While i < b
		out[a + i] = Push[i]
		i += 1
	EndWhile
	Return out
EndFunction

Form[] Function ClearNone(Form[] Array) Global
	Int keep = 0
	Int i = 0
	While Array && i < Array.Length
		If Array[i]
			keep += 1
		EndIf
		i += 1
	EndWhile
	Form[] out = Utility.CreateFormArray(keep)
	Int j = 0
	i = 0
	While Array && i < Array.Length
		If Array[i]
			out[j] = Array[i]
			j += 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

form[] Function EmptyFormArray() Global
	Return Utility.CreateFormArray(0)
EndFunction

sslBaseAnimation[] Function AnimationArray(int size) Global
	If size <= 0
		Return None
	ElseIf size == 1
		Return new sslBaseAnimation[1]
	ElseIf size == 2
		Return new sslBaseAnimation[2]
	ElseIf size == 3
		Return new sslBaseAnimation[3]
	ElseIf size == 4
		Return new sslBaseAnimation[4]
	ElseIf size == 5
		Return new sslBaseAnimation[5]
	ElseIf size == 6
		Return new sslBaseAnimation[6]
	ElseIf size == 7
		Return new sslBaseAnimation[7]
	ElseIf size == 8
		Return new sslBaseAnimation[8]
	ElseIf size == 9
		Return new sslBaseAnimation[9]
	ElseIf size == 10
		Return new sslBaseAnimation[10]
	ElseIf size == 11
		Return new sslBaseAnimation[11]
	ElseIf size == 12
		Return new sslBaseAnimation[12]
	ElseIf size == 13
		Return new sslBaseAnimation[13]
	ElseIf size == 14
		Return new sslBaseAnimation[14]
	ElseIf size == 15
		Return new sslBaseAnimation[15]
	ElseIf size == 16
		Return new sslBaseAnimation[16]
	ElseIf size == 17
		Return new sslBaseAnimation[17]
	ElseIf size == 18
		Return new sslBaseAnimation[18]
	ElseIf size == 19
		Return new sslBaseAnimation[19]
	ElseIf size == 20
		Return new sslBaseAnimation[20]
	ElseIf size == 21
		Return new sslBaseAnimation[21]
	ElseIf size == 22
		Return new sslBaseAnimation[22]
	ElseIf size == 23
		Return new sslBaseAnimation[23]
	ElseIf size == 24
		Return new sslBaseAnimation[24]
	ElseIf size == 25
		Return new sslBaseAnimation[25]
	ElseIf size == 26
		Return new sslBaseAnimation[26]
	ElseIf size == 27
		Return new sslBaseAnimation[27]
	ElseIf size == 28
		Return new sslBaseAnimation[28]
	ElseIf size == 29
		Return new sslBaseAnimation[29]
	ElseIf size == 30
		Return new sslBaseAnimation[30]
	ElseIf size == 31
		Return new sslBaseAnimation[31]
	ElseIf size == 32
		Return new sslBaseAnimation[32]
	ElseIf size == 33
		Return new sslBaseAnimation[33]
	ElseIf size == 34
		Return new sslBaseAnimation[34]
	ElseIf size == 35
		Return new sslBaseAnimation[35]
	ElseIf size == 36
		Return new sslBaseAnimation[36]
	ElseIf size == 37
		Return new sslBaseAnimation[37]
	ElseIf size == 38
		Return new sslBaseAnimation[38]
	ElseIf size == 39
		Return new sslBaseAnimation[39]
	ElseIf size == 40
		Return new sslBaseAnimation[40]
	ElseIf size == 41
		Return new sslBaseAnimation[41]
	ElseIf size == 42
		Return new sslBaseAnimation[42]
	ElseIf size == 43
		Return new sslBaseAnimation[43]
	ElseIf size == 44
		Return new sslBaseAnimation[44]
	ElseIf size == 45
		Return new sslBaseAnimation[45]
	ElseIf size == 46
		Return new sslBaseAnimation[46]
	ElseIf size == 47
		Return new sslBaseAnimation[47]
	ElseIf size == 48
		Return new sslBaseAnimation[48]
	ElseIf size == 49
		Return new sslBaseAnimation[49]
	ElseIf size == 50
		Return new sslBaseAnimation[50]
	ElseIf size == 51
		Return new sslBaseAnimation[51]
	ElseIf size == 52
		Return new sslBaseAnimation[52]
	ElseIf size == 53
		Return new sslBaseAnimation[53]
	ElseIf size == 54
		Return new sslBaseAnimation[54]
	ElseIf size == 55
		Return new sslBaseAnimation[55]
	ElseIf size == 56
		Return new sslBaseAnimation[56]
	ElseIf size == 57
		Return new sslBaseAnimation[57]
	ElseIf size == 58
		Return new sslBaseAnimation[58]
	ElseIf size == 59
		Return new sslBaseAnimation[59]
	ElseIf size == 60
		Return new sslBaseAnimation[60]
	ElseIf size == 61
		Return new sslBaseAnimation[61]
	ElseIf size == 62
		Return new sslBaseAnimation[62]
	ElseIf size == 63
		Return new sslBaseAnimation[63]
	ElseIf size == 64
		Return new sslBaseAnimation[64]
	ElseIf size == 65
		Return new sslBaseAnimation[65]
	ElseIf size == 66
		Return new sslBaseAnimation[66]
	ElseIf size == 67
		Return new sslBaseAnimation[67]
	ElseIf size == 68
		Return new sslBaseAnimation[68]
	ElseIf size == 69
		Return new sslBaseAnimation[69]
	ElseIf size == 70
		Return new sslBaseAnimation[70]
	ElseIf size == 71
		Return new sslBaseAnimation[71]
	ElseIf size == 72
		Return new sslBaseAnimation[72]
	ElseIf size == 73
		Return new sslBaseAnimation[73]
	ElseIf size == 74
		Return new sslBaseAnimation[74]
	ElseIf size == 75
		Return new sslBaseAnimation[75]
	ElseIf size == 76
		Return new sslBaseAnimation[76]
	ElseIf size == 77
		Return new sslBaseAnimation[77]
	ElseIf size == 78
		Return new sslBaseAnimation[78]
	ElseIf size == 79
		Return new sslBaseAnimation[79]
	ElseIf size == 80
		Return new sslBaseAnimation[80]
	ElseIf size == 81
		Return new sslBaseAnimation[81]
	ElseIf size == 82
		Return new sslBaseAnimation[82]
	ElseIf size == 83
		Return new sslBaseAnimation[83]
	ElseIf size == 84
		Return new sslBaseAnimation[84]
	ElseIf size == 85
		Return new sslBaseAnimation[85]
	ElseIf size == 86
		Return new sslBaseAnimation[86]
	ElseIf size == 87
		Return new sslBaseAnimation[87]
	ElseIf size == 88
		Return new sslBaseAnimation[88]
	ElseIf size == 89
		Return new sslBaseAnimation[89]
	ElseIf size == 90
		Return new sslBaseAnimation[90]
	ElseIf size == 91
		Return new sslBaseAnimation[91]
	ElseIf size == 92
		Return new sslBaseAnimation[92]
	ElseIf size == 93
		Return new sslBaseAnimation[93]
	ElseIf size == 94
		Return new sslBaseAnimation[94]
	ElseIf size == 95
		Return new sslBaseAnimation[95]
	ElseIf size == 96
		Return new sslBaseAnimation[96]
	ElseIf size == 97
		Return new sslBaseAnimation[97]
	ElseIf size == 98
		Return new sslBaseAnimation[98]
	ElseIf size == 99
		Return new sslBaseAnimation[99]
	ElseIf size == 100
		Return new sslBaseAnimation[100]
	ElseIf size == 101
		Return new sslBaseAnimation[101]
	ElseIf size == 102
		Return new sslBaseAnimation[102]
	ElseIf size == 103
		Return new sslBaseAnimation[103]
	ElseIf size == 104
		Return new sslBaseAnimation[104]
	ElseIf size == 105
		Return new sslBaseAnimation[105]
	ElseIf size == 106
		Return new sslBaseAnimation[106]
	ElseIf size == 107
		Return new sslBaseAnimation[107]
	ElseIf size == 108
		Return new sslBaseAnimation[108]
	ElseIf size == 109
		Return new sslBaseAnimation[109]
	ElseIf size == 110
		Return new sslBaseAnimation[110]
	ElseIf size == 111
		Return new sslBaseAnimation[111]
	ElseIf size == 112
		Return new sslBaseAnimation[112]
	ElseIf size == 113
		Return new sslBaseAnimation[113]
	ElseIf size == 114
		Return new sslBaseAnimation[114]
	ElseIf size == 115
		Return new sslBaseAnimation[115]
	ElseIf size == 116
		Return new sslBaseAnimation[116]
	ElseIf size == 117
		Return new sslBaseAnimation[117]
	ElseIf size == 118
		Return new sslBaseAnimation[118]
	ElseIf size == 119
		Return new sslBaseAnimation[119]
	ElseIf size == 120
		Return new sslBaseAnimation[120]
	ElseIf size == 121
		Return new sslBaseAnimation[121]
	ElseIf size == 122
		Return new sslBaseAnimation[122]
	ElseIf size == 123
		Return new sslBaseAnimation[123]
	ElseIf size == 124
		Return new sslBaseAnimation[124]
	ElseIf size == 125
		Return new sslBaseAnimation[125]
	ElseIf size == 126
		Return new sslBaseAnimation[126]
	ElseIf size == 127
		Return new sslBaseAnimation[127]
	ElseIf size == 128
		Return new sslBaseAnimation[128]
	EndIf
	Return new sslBaseAnimation[128]
EndFunction

sslBaseVoice[] Function VoiceArray(int size) Global
	If size <= 0
		Return None
	ElseIf size == 1
		Return new sslBaseVoice[1]
	ElseIf size == 2
		Return new sslBaseVoice[2]
	ElseIf size == 3
		Return new sslBaseVoice[3]
	ElseIf size == 4
		Return new sslBaseVoice[4]
	ElseIf size == 5
		Return new sslBaseVoice[5]
	ElseIf size == 6
		Return new sslBaseVoice[6]
	ElseIf size == 7
		Return new sslBaseVoice[7]
	ElseIf size == 8
		Return new sslBaseVoice[8]
	ElseIf size == 9
		Return new sslBaseVoice[9]
	ElseIf size == 10
		Return new sslBaseVoice[10]
	ElseIf size == 11
		Return new sslBaseVoice[11]
	ElseIf size == 12
		Return new sslBaseVoice[12]
	ElseIf size == 13
		Return new sslBaseVoice[13]
	ElseIf size == 14
		Return new sslBaseVoice[14]
	ElseIf size == 15
		Return new sslBaseVoice[15]
	ElseIf size == 16
		Return new sslBaseVoice[16]
	ElseIf size == 17
		Return new sslBaseVoice[17]
	ElseIf size == 18
		Return new sslBaseVoice[18]
	ElseIf size == 19
		Return new sslBaseVoice[19]
	ElseIf size == 20
		Return new sslBaseVoice[20]
	ElseIf size == 21
		Return new sslBaseVoice[21]
	ElseIf size == 22
		Return new sslBaseVoice[22]
	ElseIf size == 23
		Return new sslBaseVoice[23]
	ElseIf size == 24
		Return new sslBaseVoice[24]
	ElseIf size == 25
		Return new sslBaseVoice[25]
	ElseIf size == 26
		Return new sslBaseVoice[26]
	ElseIf size == 27
		Return new sslBaseVoice[27]
	ElseIf size == 28
		Return new sslBaseVoice[28]
	ElseIf size == 29
		Return new sslBaseVoice[29]
	ElseIf size == 30
		Return new sslBaseVoice[30]
	ElseIf size == 31
		Return new sslBaseVoice[31]
	ElseIf size == 32
		Return new sslBaseVoice[32]
	ElseIf size == 33
		Return new sslBaseVoice[33]
	ElseIf size == 34
		Return new sslBaseVoice[34]
	ElseIf size == 35
		Return new sslBaseVoice[35]
	ElseIf size == 36
		Return new sslBaseVoice[36]
	ElseIf size == 37
		Return new sslBaseVoice[37]
	ElseIf size == 38
		Return new sslBaseVoice[38]
	ElseIf size == 39
		Return new sslBaseVoice[39]
	ElseIf size == 40
		Return new sslBaseVoice[40]
	ElseIf size == 41
		Return new sslBaseVoice[41]
	ElseIf size == 42
		Return new sslBaseVoice[42]
	ElseIf size == 43
		Return new sslBaseVoice[43]
	ElseIf size == 44
		Return new sslBaseVoice[44]
	ElseIf size == 45
		Return new sslBaseVoice[45]
	ElseIf size == 46
		Return new sslBaseVoice[46]
	ElseIf size == 47
		Return new sslBaseVoice[47]
	ElseIf size == 48
		Return new sslBaseVoice[48]
	ElseIf size == 49
		Return new sslBaseVoice[49]
	ElseIf size == 50
		Return new sslBaseVoice[50]
	ElseIf size == 51
		Return new sslBaseVoice[51]
	ElseIf size == 52
		Return new sslBaseVoice[52]
	ElseIf size == 53
		Return new sslBaseVoice[53]
	ElseIf size == 54
		Return new sslBaseVoice[54]
	ElseIf size == 55
		Return new sslBaseVoice[55]
	ElseIf size == 56
		Return new sslBaseVoice[56]
	ElseIf size == 57
		Return new sslBaseVoice[57]
	ElseIf size == 58
		Return new sslBaseVoice[58]
	ElseIf size == 59
		Return new sslBaseVoice[59]
	ElseIf size == 60
		Return new sslBaseVoice[60]
	ElseIf size == 61
		Return new sslBaseVoice[61]
	ElseIf size == 62
		Return new sslBaseVoice[62]
	ElseIf size == 63
		Return new sslBaseVoice[63]
	ElseIf size == 64
		Return new sslBaseVoice[64]
	ElseIf size == 65
		Return new sslBaseVoice[65]
	ElseIf size == 66
		Return new sslBaseVoice[66]
	ElseIf size == 67
		Return new sslBaseVoice[67]
	ElseIf size == 68
		Return new sslBaseVoice[68]
	ElseIf size == 69
		Return new sslBaseVoice[69]
	ElseIf size == 70
		Return new sslBaseVoice[70]
	ElseIf size == 71
		Return new sslBaseVoice[71]
	ElseIf size == 72
		Return new sslBaseVoice[72]
	ElseIf size == 73
		Return new sslBaseVoice[73]
	ElseIf size == 74
		Return new sslBaseVoice[74]
	ElseIf size == 75
		Return new sslBaseVoice[75]
	ElseIf size == 76
		Return new sslBaseVoice[76]
	ElseIf size == 77
		Return new sslBaseVoice[77]
	ElseIf size == 78
		Return new sslBaseVoice[78]
	ElseIf size == 79
		Return new sslBaseVoice[79]
	ElseIf size == 80
		Return new sslBaseVoice[80]
	ElseIf size == 81
		Return new sslBaseVoice[81]
	ElseIf size == 82
		Return new sslBaseVoice[82]
	ElseIf size == 83
		Return new sslBaseVoice[83]
	ElseIf size == 84
		Return new sslBaseVoice[84]
	ElseIf size == 85
		Return new sslBaseVoice[85]
	ElseIf size == 86
		Return new sslBaseVoice[86]
	ElseIf size == 87
		Return new sslBaseVoice[87]
	ElseIf size == 88
		Return new sslBaseVoice[88]
	ElseIf size == 89
		Return new sslBaseVoice[89]
	ElseIf size == 90
		Return new sslBaseVoice[90]
	ElseIf size == 91
		Return new sslBaseVoice[91]
	ElseIf size == 92
		Return new sslBaseVoice[92]
	ElseIf size == 93
		Return new sslBaseVoice[93]
	ElseIf size == 94
		Return new sslBaseVoice[94]
	ElseIf size == 95
		Return new sslBaseVoice[95]
	ElseIf size == 96
		Return new sslBaseVoice[96]
	ElseIf size == 97
		Return new sslBaseVoice[97]
	ElseIf size == 98
		Return new sslBaseVoice[98]
	ElseIf size == 99
		Return new sslBaseVoice[99]
	ElseIf size == 100
		Return new sslBaseVoice[100]
	ElseIf size == 101
		Return new sslBaseVoice[101]
	ElseIf size == 102
		Return new sslBaseVoice[102]
	ElseIf size == 103
		Return new sslBaseVoice[103]
	ElseIf size == 104
		Return new sslBaseVoice[104]
	ElseIf size == 105
		Return new sslBaseVoice[105]
	ElseIf size == 106
		Return new sslBaseVoice[106]
	ElseIf size == 107
		Return new sslBaseVoice[107]
	ElseIf size == 108
		Return new sslBaseVoice[108]
	ElseIf size == 109
		Return new sslBaseVoice[109]
	ElseIf size == 110
		Return new sslBaseVoice[110]
	ElseIf size == 111
		Return new sslBaseVoice[111]
	ElseIf size == 112
		Return new sslBaseVoice[112]
	ElseIf size == 113
		Return new sslBaseVoice[113]
	ElseIf size == 114
		Return new sslBaseVoice[114]
	ElseIf size == 115
		Return new sslBaseVoice[115]
	ElseIf size == 116
		Return new sslBaseVoice[116]
	ElseIf size == 117
		Return new sslBaseVoice[117]
	ElseIf size == 118
		Return new sslBaseVoice[118]
	ElseIf size == 119
		Return new sslBaseVoice[119]
	ElseIf size == 120
		Return new sslBaseVoice[120]
	ElseIf size == 121
		Return new sslBaseVoice[121]
	ElseIf size == 122
		Return new sslBaseVoice[122]
	ElseIf size == 123
		Return new sslBaseVoice[123]
	ElseIf size == 124
		Return new sslBaseVoice[124]
	ElseIf size == 125
		Return new sslBaseVoice[125]
	ElseIf size == 126
		Return new sslBaseVoice[126]
	ElseIf size == 127
		Return new sslBaseVoice[127]
	ElseIf size == 128
		Return new sslBaseVoice[128]
	EndIf
	Return new sslBaseVoice[128]
EndFunction

sslBaseExpression[] Function ExpressionArray(int size) Global
	If size <= 0
		Return None
	ElseIf size == 1
		Return new sslBaseExpression[1]
	ElseIf size == 2
		Return new sslBaseExpression[2]
	ElseIf size == 3
		Return new sslBaseExpression[3]
	ElseIf size == 4
		Return new sslBaseExpression[4]
	ElseIf size == 5
		Return new sslBaseExpression[5]
	ElseIf size == 6
		Return new sslBaseExpression[6]
	ElseIf size == 7
		Return new sslBaseExpression[7]
	ElseIf size == 8
		Return new sslBaseExpression[8]
	ElseIf size == 9
		Return new sslBaseExpression[9]
	ElseIf size == 10
		Return new sslBaseExpression[10]
	ElseIf size == 11
		Return new sslBaseExpression[11]
	ElseIf size == 12
		Return new sslBaseExpression[12]
	ElseIf size == 13
		Return new sslBaseExpression[13]
	ElseIf size == 14
		Return new sslBaseExpression[14]
	ElseIf size == 15
		Return new sslBaseExpression[15]
	ElseIf size == 16
		Return new sslBaseExpression[16]
	ElseIf size == 17
		Return new sslBaseExpression[17]
	ElseIf size == 18
		Return new sslBaseExpression[18]
	ElseIf size == 19
		Return new sslBaseExpression[19]
	ElseIf size == 20
		Return new sslBaseExpression[20]
	ElseIf size == 21
		Return new sslBaseExpression[21]
	ElseIf size == 22
		Return new sslBaseExpression[22]
	ElseIf size == 23
		Return new sslBaseExpression[23]
	ElseIf size == 24
		Return new sslBaseExpression[24]
	ElseIf size == 25
		Return new sslBaseExpression[25]
	ElseIf size == 26
		Return new sslBaseExpression[26]
	ElseIf size == 27
		Return new sslBaseExpression[27]
	ElseIf size == 28
		Return new sslBaseExpression[28]
	ElseIf size == 29
		Return new sslBaseExpression[29]
	ElseIf size == 30
		Return new sslBaseExpression[30]
	ElseIf size == 31
		Return new sslBaseExpression[31]
	ElseIf size == 32
		Return new sslBaseExpression[32]
	ElseIf size == 33
		Return new sslBaseExpression[33]
	ElseIf size == 34
		Return new sslBaseExpression[34]
	ElseIf size == 35
		Return new sslBaseExpression[35]
	ElseIf size == 36
		Return new sslBaseExpression[36]
	ElseIf size == 37
		Return new sslBaseExpression[37]
	ElseIf size == 38
		Return new sslBaseExpression[38]
	ElseIf size == 39
		Return new sslBaseExpression[39]
	ElseIf size == 40
		Return new sslBaseExpression[40]
	ElseIf size == 41
		Return new sslBaseExpression[41]
	ElseIf size == 42
		Return new sslBaseExpression[42]
	ElseIf size == 43
		Return new sslBaseExpression[43]
	ElseIf size == 44
		Return new sslBaseExpression[44]
	ElseIf size == 45
		Return new sslBaseExpression[45]
	ElseIf size == 46
		Return new sslBaseExpression[46]
	ElseIf size == 47
		Return new sslBaseExpression[47]
	ElseIf size == 48
		Return new sslBaseExpression[48]
	ElseIf size == 49
		Return new sslBaseExpression[49]
	ElseIf size == 50
		Return new sslBaseExpression[50]
	ElseIf size == 51
		Return new sslBaseExpression[51]
	ElseIf size == 52
		Return new sslBaseExpression[52]
	ElseIf size == 53
		Return new sslBaseExpression[53]
	ElseIf size == 54
		Return new sslBaseExpression[54]
	ElseIf size == 55
		Return new sslBaseExpression[55]
	ElseIf size == 56
		Return new sslBaseExpression[56]
	ElseIf size == 57
		Return new sslBaseExpression[57]
	ElseIf size == 58
		Return new sslBaseExpression[58]
	ElseIf size == 59
		Return new sslBaseExpression[59]
	ElseIf size == 60
		Return new sslBaseExpression[60]
	ElseIf size == 61
		Return new sslBaseExpression[61]
	ElseIf size == 62
		Return new sslBaseExpression[62]
	ElseIf size == 63
		Return new sslBaseExpression[63]
	ElseIf size == 64
		Return new sslBaseExpression[64]
	ElseIf size == 65
		Return new sslBaseExpression[65]
	ElseIf size == 66
		Return new sslBaseExpression[66]
	ElseIf size == 67
		Return new sslBaseExpression[67]
	ElseIf size == 68
		Return new sslBaseExpression[68]
	ElseIf size == 69
		Return new sslBaseExpression[69]
	ElseIf size == 70
		Return new sslBaseExpression[70]
	ElseIf size == 71
		Return new sslBaseExpression[71]
	ElseIf size == 72
		Return new sslBaseExpression[72]
	ElseIf size == 73
		Return new sslBaseExpression[73]
	ElseIf size == 74
		Return new sslBaseExpression[74]
	ElseIf size == 75
		Return new sslBaseExpression[75]
	ElseIf size == 76
		Return new sslBaseExpression[76]
	ElseIf size == 77
		Return new sslBaseExpression[77]
	ElseIf size == 78
		Return new sslBaseExpression[78]
	ElseIf size == 79
		Return new sslBaseExpression[79]
	ElseIf size == 80
		Return new sslBaseExpression[80]
	ElseIf size == 81
		Return new sslBaseExpression[81]
	ElseIf size == 82
		Return new sslBaseExpression[82]
	ElseIf size == 83
		Return new sslBaseExpression[83]
	ElseIf size == 84
		Return new sslBaseExpression[84]
	ElseIf size == 85
		Return new sslBaseExpression[85]
	ElseIf size == 86
		Return new sslBaseExpression[86]
	ElseIf size == 87
		Return new sslBaseExpression[87]
	ElseIf size == 88
		Return new sslBaseExpression[88]
	ElseIf size == 89
		Return new sslBaseExpression[89]
	ElseIf size == 90
		Return new sslBaseExpression[90]
	ElseIf size == 91
		Return new sslBaseExpression[91]
	ElseIf size == 92
		Return new sslBaseExpression[92]
	ElseIf size == 93
		Return new sslBaseExpression[93]
	ElseIf size == 94
		Return new sslBaseExpression[94]
	ElseIf size == 95
		Return new sslBaseExpression[95]
	ElseIf size == 96
		Return new sslBaseExpression[96]
	ElseIf size == 97
		Return new sslBaseExpression[97]
	ElseIf size == 98
		Return new sslBaseExpression[98]
	ElseIf size == 99
		Return new sslBaseExpression[99]
	ElseIf size == 100
		Return new sslBaseExpression[100]
	ElseIf size == 101
		Return new sslBaseExpression[101]
	ElseIf size == 102
		Return new sslBaseExpression[102]
	ElseIf size == 103
		Return new sslBaseExpression[103]
	ElseIf size == 104
		Return new sslBaseExpression[104]
	ElseIf size == 105
		Return new sslBaseExpression[105]
	ElseIf size == 106
		Return new sslBaseExpression[106]
	ElseIf size == 107
		Return new sslBaseExpression[107]
	ElseIf size == 108
		Return new sslBaseExpression[108]
	ElseIf size == 109
		Return new sslBaseExpression[109]
	ElseIf size == 110
		Return new sslBaseExpression[110]
	ElseIf size == 111
		Return new sslBaseExpression[111]
	ElseIf size == 112
		Return new sslBaseExpression[112]
	ElseIf size == 113
		Return new sslBaseExpression[113]
	ElseIf size == 114
		Return new sslBaseExpression[114]
	ElseIf size == 115
		Return new sslBaseExpression[115]
	ElseIf size == 116
		Return new sslBaseExpression[116]
	ElseIf size == 117
		Return new sslBaseExpression[117]
	ElseIf size == 118
		Return new sslBaseExpression[118]
	ElseIf size == 119
		Return new sslBaseExpression[119]
	ElseIf size == 120
		Return new sslBaseExpression[120]
	ElseIf size == 121
		Return new sslBaseExpression[121]
	ElseIf size == 122
		Return new sslBaseExpression[122]
	ElseIf size == 123
		Return new sslBaseExpression[123]
	ElseIf size == 124
		Return new sslBaseExpression[124]
	ElseIf size == 125
		Return new sslBaseExpression[125]
	ElseIf size == 126
		Return new sslBaseExpression[126]
	ElseIf size == 127
		Return new sslBaseExpression[127]
	ElseIf size == 128
		Return new sslBaseExpression[128]
	EndIf
	Return new sslBaseExpression[128]
EndFunction

sslBaseObject[] Function BaseObjectArray(int size) Global
	If size <= 0
		Return None
	ElseIf size == 1
		Return new sslBaseObject[1]
	ElseIf size == 2
		Return new sslBaseObject[2]
	ElseIf size == 3
		Return new sslBaseObject[3]
	ElseIf size == 4
		Return new sslBaseObject[4]
	ElseIf size == 5
		Return new sslBaseObject[5]
	ElseIf size == 6
		Return new sslBaseObject[6]
	ElseIf size == 7
		Return new sslBaseObject[7]
	ElseIf size == 8
		Return new sslBaseObject[8]
	ElseIf size == 9
		Return new sslBaseObject[9]
	ElseIf size == 10
		Return new sslBaseObject[10]
	ElseIf size == 11
		Return new sslBaseObject[11]
	ElseIf size == 12
		Return new sslBaseObject[12]
	ElseIf size == 13
		Return new sslBaseObject[13]
	ElseIf size == 14
		Return new sslBaseObject[14]
	ElseIf size == 15
		Return new sslBaseObject[15]
	ElseIf size == 16
		Return new sslBaseObject[16]
	ElseIf size == 17
		Return new sslBaseObject[17]
	ElseIf size == 18
		Return new sslBaseObject[18]
	ElseIf size == 19
		Return new sslBaseObject[19]
	ElseIf size == 20
		Return new sslBaseObject[20]
	ElseIf size == 21
		Return new sslBaseObject[21]
	ElseIf size == 22
		Return new sslBaseObject[22]
	ElseIf size == 23
		Return new sslBaseObject[23]
	ElseIf size == 24
		Return new sslBaseObject[24]
	ElseIf size == 25
		Return new sslBaseObject[25]
	ElseIf size == 26
		Return new sslBaseObject[26]
	ElseIf size == 27
		Return new sslBaseObject[27]
	ElseIf size == 28
		Return new sslBaseObject[28]
	ElseIf size == 29
		Return new sslBaseObject[29]
	ElseIf size == 30
		Return new sslBaseObject[30]
	ElseIf size == 31
		Return new sslBaseObject[31]
	ElseIf size == 32
		Return new sslBaseObject[32]
	ElseIf size == 33
		Return new sslBaseObject[33]
	ElseIf size == 34
		Return new sslBaseObject[34]
	ElseIf size == 35
		Return new sslBaseObject[35]
	ElseIf size == 36
		Return new sslBaseObject[36]
	ElseIf size == 37
		Return new sslBaseObject[37]
	ElseIf size == 38
		Return new sslBaseObject[38]
	ElseIf size == 39
		Return new sslBaseObject[39]
	ElseIf size == 40
		Return new sslBaseObject[40]
	ElseIf size == 41
		Return new sslBaseObject[41]
	ElseIf size == 42
		Return new sslBaseObject[42]
	ElseIf size == 43
		Return new sslBaseObject[43]
	ElseIf size == 44
		Return new sslBaseObject[44]
	ElseIf size == 45
		Return new sslBaseObject[45]
	ElseIf size == 46
		Return new sslBaseObject[46]
	ElseIf size == 47
		Return new sslBaseObject[47]
	ElseIf size == 48
		Return new sslBaseObject[48]
	ElseIf size == 49
		Return new sslBaseObject[49]
	ElseIf size == 50
		Return new sslBaseObject[50]
	ElseIf size == 51
		Return new sslBaseObject[51]
	ElseIf size == 52
		Return new sslBaseObject[52]
	ElseIf size == 53
		Return new sslBaseObject[53]
	ElseIf size == 54
		Return new sslBaseObject[54]
	ElseIf size == 55
		Return new sslBaseObject[55]
	ElseIf size == 56
		Return new sslBaseObject[56]
	ElseIf size == 57
		Return new sslBaseObject[57]
	ElseIf size == 58
		Return new sslBaseObject[58]
	ElseIf size == 59
		Return new sslBaseObject[59]
	ElseIf size == 60
		Return new sslBaseObject[60]
	ElseIf size == 61
		Return new sslBaseObject[61]
	ElseIf size == 62
		Return new sslBaseObject[62]
	ElseIf size == 63
		Return new sslBaseObject[63]
	ElseIf size == 64
		Return new sslBaseObject[64]
	ElseIf size == 65
		Return new sslBaseObject[65]
	ElseIf size == 66
		Return new sslBaseObject[66]
	ElseIf size == 67
		Return new sslBaseObject[67]
	ElseIf size == 68
		Return new sslBaseObject[68]
	ElseIf size == 69
		Return new sslBaseObject[69]
	ElseIf size == 70
		Return new sslBaseObject[70]
	ElseIf size == 71
		Return new sslBaseObject[71]
	ElseIf size == 72
		Return new sslBaseObject[72]
	ElseIf size == 73
		Return new sslBaseObject[73]
	ElseIf size == 74
		Return new sslBaseObject[74]
	ElseIf size == 75
		Return new sslBaseObject[75]
	ElseIf size == 76
		Return new sslBaseObject[76]
	ElseIf size == 77
		Return new sslBaseObject[77]
	ElseIf size == 78
		Return new sslBaseObject[78]
	ElseIf size == 79
		Return new sslBaseObject[79]
	ElseIf size == 80
		Return new sslBaseObject[80]
	ElseIf size == 81
		Return new sslBaseObject[81]
	ElseIf size == 82
		Return new sslBaseObject[82]
	ElseIf size == 83
		Return new sslBaseObject[83]
	ElseIf size == 84
		Return new sslBaseObject[84]
	ElseIf size == 85
		Return new sslBaseObject[85]
	ElseIf size == 86
		Return new sslBaseObject[86]
	ElseIf size == 87
		Return new sslBaseObject[87]
	ElseIf size == 88
		Return new sslBaseObject[88]
	ElseIf size == 89
		Return new sslBaseObject[89]
	ElseIf size == 90
		Return new sslBaseObject[90]
	ElseIf size == 91
		Return new sslBaseObject[91]
	ElseIf size == 92
		Return new sslBaseObject[92]
	ElseIf size == 93
		Return new sslBaseObject[93]
	ElseIf size == 94
		Return new sslBaseObject[94]
	ElseIf size == 95
		Return new sslBaseObject[95]
	ElseIf size == 96
		Return new sslBaseObject[96]
	ElseIf size == 97
		Return new sslBaseObject[97]
	ElseIf size == 98
		Return new sslBaseObject[98]
	ElseIf size == 99
		Return new sslBaseObject[99]
	ElseIf size == 100
		Return new sslBaseObject[100]
	ElseIf size == 101
		Return new sslBaseObject[101]
	ElseIf size == 102
		Return new sslBaseObject[102]
	ElseIf size == 103
		Return new sslBaseObject[103]
	ElseIf size == 104
		Return new sslBaseObject[104]
	ElseIf size == 105
		Return new sslBaseObject[105]
	ElseIf size == 106
		Return new sslBaseObject[106]
	ElseIf size == 107
		Return new sslBaseObject[107]
	ElseIf size == 108
		Return new sslBaseObject[108]
	ElseIf size == 109
		Return new sslBaseObject[109]
	ElseIf size == 110
		Return new sslBaseObject[110]
	ElseIf size == 111
		Return new sslBaseObject[111]
	ElseIf size == 112
		Return new sslBaseObject[112]
	ElseIf size == 113
		Return new sslBaseObject[113]
	ElseIf size == 114
		Return new sslBaseObject[114]
	ElseIf size == 115
		Return new sslBaseObject[115]
	ElseIf size == 116
		Return new sslBaseObject[116]
	ElseIf size == 117
		Return new sslBaseObject[117]
	ElseIf size == 118
		Return new sslBaseObject[118]
	ElseIf size == 119
		Return new sslBaseObject[119]
	ElseIf size == 120
		Return new sslBaseObject[120]
	ElseIf size == 121
		Return new sslBaseObject[121]
	ElseIf size == 122
		Return new sslBaseObject[122]
	ElseIf size == 123
		Return new sslBaseObject[123]
	ElseIf size == 124
		Return new sslBaseObject[124]
	ElseIf size == 125
		Return new sslBaseObject[125]
	ElseIf size == 126
		Return new sslBaseObject[126]
	ElseIf size == 127
		Return new sslBaseObject[127]
	ElseIf size == 128
		Return new sslBaseObject[128]
	EndIf
	Return new sslBaseObject[128]
EndFunction

SexLabThreadHook[] Function PushThreadHook(SexLabThreadHook NewHook, SexLabThreadHook[] Array) Global
	Int n = 0
	If Array
		n = Array.Length
	EndIf
	SexLabThreadHook[] out = ThreadHookArray(n + 1)
	Int i = 0
	While i < n
		out[i] = Array[i]
		i += 1
	EndWhile
	out[n] = NewHook
	Return out
EndFunction

int Function CountNoneThreadHook(SexLabThreadHook[] Array) Global
	Int count = 0
	Int i = 0
	While Array && i < Array.Length
		If !Array[i]
			count += 1
		EndIf
		i += 1
	EndWhile
	Return count
EndFunction

SexLabThreadHook[] Function ClearNoneThreadHook(SexLabThreadHook[] Array) Global
	Int keep = 0
	Int i = 0
	While Array && i < Array.Length
		If Array[i]
			keep += 1
		EndIf
		i += 1
	EndWhile
	SexLabThreadHook[] out = ThreadHookArray(keep)
	Int j = 0
	i = 0
	While Array && i < Array.Length
		If Array[i]
			out[j] = Array[i]
			j += 1
		EndIf
		i += 1
	EndWhile
	Return out
EndFunction

float Function TrigAngleZ(float afGameAngle) Global
	Float angle = 90.0 - afGameAngle
	While angle < 0.0
		angle += 360.0
	EndWhile
	While angle >= 360.0
		angle -= 360.0
	EndWhile
	Return angle
EndFunction

int Function BoolToBit(bool[] abBools) Global
	Int out = 0
	Int bit = 1
	Int i = 0
	While abBools && i < abBools.Length && i < 31
		If abBools[i]
			out += bit
		EndIf
		bit *= 2
		i += 1
	EndWhile
	Return out
EndFunction

bool[] Function BitsToBool(int n, bool append) Global
	Bool[] out = Utility.CreateBoolArray(31)
	Int i = 0
	While i < 31
		out[i] = n % 2 == 1
		n /= 2
		i += 1
	EndWhile
	Return out
EndFunction

SexLabThreadHook[] Function ThreadHookArray(int size) Global
	If size <= 0
		Return None
	ElseIf size == 1
		Return new SexLabThreadHook[1]
	ElseIf size == 2
		Return new SexLabThreadHook[2]
	ElseIf size == 3
		Return new SexLabThreadHook[3]
	ElseIf size == 4
		Return new SexLabThreadHook[4]
	ElseIf size == 5
		Return new SexLabThreadHook[5]
	ElseIf size == 6
		Return new SexLabThreadHook[6]
	ElseIf size == 7
		Return new SexLabThreadHook[7]
	ElseIf size == 8
		Return new SexLabThreadHook[8]
	ElseIf size == 9
		Return new SexLabThreadHook[9]
	ElseIf size == 10
		Return new SexLabThreadHook[10]
	ElseIf size == 11
		Return new SexLabThreadHook[11]
	ElseIf size == 12
		Return new SexLabThreadHook[12]
	ElseIf size == 13
		Return new SexLabThreadHook[13]
	ElseIf size == 14
		Return new SexLabThreadHook[14]
	ElseIf size == 15
		Return new SexLabThreadHook[15]
	ElseIf size == 16
		Return new SexLabThreadHook[16]
	ElseIf size == 17
		Return new SexLabThreadHook[17]
	ElseIf size == 18
		Return new SexLabThreadHook[18]
	ElseIf size == 19
		Return new SexLabThreadHook[19]
	ElseIf size == 20
		Return new SexLabThreadHook[20]
	ElseIf size == 21
		Return new SexLabThreadHook[21]
	ElseIf size == 22
		Return new SexLabThreadHook[22]
	ElseIf size == 23
		Return new SexLabThreadHook[23]
	ElseIf size == 24
		Return new SexLabThreadHook[24]
	ElseIf size == 25
		Return new SexLabThreadHook[25]
	ElseIf size == 26
		Return new SexLabThreadHook[26]
	ElseIf size == 27
		Return new SexLabThreadHook[27]
	ElseIf size == 28
		Return new SexLabThreadHook[28]
	ElseIf size == 29
		Return new SexLabThreadHook[29]
	ElseIf size == 30
		Return new SexLabThreadHook[30]
	ElseIf size == 31
		Return new SexLabThreadHook[31]
	ElseIf size == 32
		Return new SexLabThreadHook[32]
	ElseIf size == 33
		Return new SexLabThreadHook[33]
	ElseIf size == 34
		Return new SexLabThreadHook[34]
	ElseIf size == 35
		Return new SexLabThreadHook[35]
	ElseIf size == 36
		Return new SexLabThreadHook[36]
	ElseIf size == 37
		Return new SexLabThreadHook[37]
	ElseIf size == 38
		Return new SexLabThreadHook[38]
	ElseIf size == 39
		Return new SexLabThreadHook[39]
	ElseIf size == 40
		Return new SexLabThreadHook[40]
	ElseIf size == 41
		Return new SexLabThreadHook[41]
	ElseIf size == 42
		Return new SexLabThreadHook[42]
	ElseIf size == 43
		Return new SexLabThreadHook[43]
	ElseIf size == 44
		Return new SexLabThreadHook[44]
	ElseIf size == 45
		Return new SexLabThreadHook[45]
	ElseIf size == 46
		Return new SexLabThreadHook[46]
	ElseIf size == 47
		Return new SexLabThreadHook[47]
	ElseIf size == 48
		Return new SexLabThreadHook[48]
	ElseIf size == 49
		Return new SexLabThreadHook[49]
	ElseIf size == 50
		Return new SexLabThreadHook[50]
	ElseIf size == 51
		Return new SexLabThreadHook[51]
	ElseIf size == 52
		Return new SexLabThreadHook[52]
	ElseIf size == 53
		Return new SexLabThreadHook[53]
	ElseIf size == 54
		Return new SexLabThreadHook[54]
	ElseIf size == 55
		Return new SexLabThreadHook[55]
	ElseIf size == 56
		Return new SexLabThreadHook[56]
	ElseIf size == 57
		Return new SexLabThreadHook[57]
	ElseIf size == 58
		Return new SexLabThreadHook[58]
	ElseIf size == 59
		Return new SexLabThreadHook[59]
	ElseIf size == 60
		Return new SexLabThreadHook[60]
	ElseIf size == 61
		Return new SexLabThreadHook[61]
	ElseIf size == 62
		Return new SexLabThreadHook[62]
	ElseIf size == 63
		Return new SexLabThreadHook[63]
	ElseIf size == 64
		Return new SexLabThreadHook[64]
	ElseIf size == 65
		Return new SexLabThreadHook[65]
	ElseIf size == 66
		Return new SexLabThreadHook[66]
	ElseIf size == 67
		Return new SexLabThreadHook[67]
	ElseIf size == 68
		Return new SexLabThreadHook[68]
	ElseIf size == 69
		Return new SexLabThreadHook[69]
	ElseIf size == 70
		Return new SexLabThreadHook[70]
	ElseIf size == 71
		Return new SexLabThreadHook[71]
	ElseIf size == 72
		Return new SexLabThreadHook[72]
	ElseIf size == 73
		Return new SexLabThreadHook[73]
	ElseIf size == 74
		Return new SexLabThreadHook[74]
	ElseIf size == 75
		Return new SexLabThreadHook[75]
	ElseIf size == 76
		Return new SexLabThreadHook[76]
	ElseIf size == 77
		Return new SexLabThreadHook[77]
	ElseIf size == 78
		Return new SexLabThreadHook[78]
	ElseIf size == 79
		Return new SexLabThreadHook[79]
	ElseIf size == 80
		Return new SexLabThreadHook[80]
	ElseIf size == 81
		Return new SexLabThreadHook[81]
	ElseIf size == 82
		Return new SexLabThreadHook[82]
	ElseIf size == 83
		Return new SexLabThreadHook[83]
	ElseIf size == 84
		Return new SexLabThreadHook[84]
	ElseIf size == 85
		Return new SexLabThreadHook[85]
	ElseIf size == 86
		Return new SexLabThreadHook[86]
	ElseIf size == 87
		Return new SexLabThreadHook[87]
	ElseIf size == 88
		Return new SexLabThreadHook[88]
	ElseIf size == 89
		Return new SexLabThreadHook[89]
	ElseIf size == 90
		Return new SexLabThreadHook[90]
	ElseIf size == 91
		Return new SexLabThreadHook[91]
	ElseIf size == 92
		Return new SexLabThreadHook[92]
	ElseIf size == 93
		Return new SexLabThreadHook[93]
	ElseIf size == 94
		Return new SexLabThreadHook[94]
	ElseIf size == 95
		Return new SexLabThreadHook[95]
	ElseIf size == 96
		Return new SexLabThreadHook[96]
	ElseIf size == 97
		Return new SexLabThreadHook[97]
	ElseIf size == 98
		Return new SexLabThreadHook[98]
	ElseIf size == 99
		Return new SexLabThreadHook[99]
	ElseIf size == 100
		Return new SexLabThreadHook[100]
	ElseIf size == 101
		Return new SexLabThreadHook[101]
	ElseIf size == 102
		Return new SexLabThreadHook[102]
	ElseIf size == 103
		Return new SexLabThreadHook[103]
	ElseIf size == 104
		Return new SexLabThreadHook[104]
	ElseIf size == 105
		Return new SexLabThreadHook[105]
	ElseIf size == 106
		Return new SexLabThreadHook[106]
	ElseIf size == 107
		Return new SexLabThreadHook[107]
	ElseIf size == 108
		Return new SexLabThreadHook[108]
	ElseIf size == 109
		Return new SexLabThreadHook[109]
	ElseIf size == 110
		Return new SexLabThreadHook[110]
	ElseIf size == 111
		Return new SexLabThreadHook[111]
	ElseIf size == 112
		Return new SexLabThreadHook[112]
	ElseIf size == 113
		Return new SexLabThreadHook[113]
	ElseIf size == 114
		Return new SexLabThreadHook[114]
	ElseIf size == 115
		Return new SexLabThreadHook[115]
	ElseIf size == 116
		Return new SexLabThreadHook[116]
	ElseIf size == 117
		Return new SexLabThreadHook[117]
	ElseIf size == 118
		Return new SexLabThreadHook[118]
	ElseIf size == 119
		Return new SexLabThreadHook[119]
	ElseIf size == 120
		Return new SexLabThreadHook[120]
	ElseIf size == 121
		Return new SexLabThreadHook[121]
	ElseIf size == 122
		Return new SexLabThreadHook[122]
	ElseIf size == 123
		Return new SexLabThreadHook[123]
	ElseIf size == 124
		Return new SexLabThreadHook[124]
	ElseIf size == 125
		Return new SexLabThreadHook[125]
	ElseIf size == 126
		Return new SexLabThreadHook[126]
	ElseIf size == 127
		Return new SexLabThreadHook[127]
	ElseIf size == 128
		Return new SexLabThreadHook[128]
	EndIf
	Return new SexLabThreadHook[128]
EndFunction

