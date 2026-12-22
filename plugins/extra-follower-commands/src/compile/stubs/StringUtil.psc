; Kit stub - verbatim declaration copy of the StringUtil surface shipped with
; the SKSE/SkyrimNet platform layer (GamePlugin headers archive). Compile-time
; only; at runtime the natives come from SKSE itself, already required and
; already proven in shipped scripts (SeverActions/OStimNet call these live).
Scriptname StringUtil Hidden

int Function GetLength(string s) global native
string Function GetNthChar(string s, int index) global native
bool Function IsLetter(string c) global native
bool Function IsDigit(string c) global native
bool Function IsPunctuation(string c) global native
bool Function IsPrintable(string c) global native
int Function Find(string s, string toFind, int startIndex = 0) global native
string Function Substring(string s, int startIndex, int len = 0) global native
int Function AsOrd(string c) global native
string Function AsChar(int c) global native
string[] Function Split(string s, string delim) global native
