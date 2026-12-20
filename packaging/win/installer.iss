; Installerul de Windows (Inno Setup 6). Îl construiește fluxul „Pachete” din repo-ul public:
;   ISCC /DVersion=1.2.0 /DSource=<folderul „Vura Selector Windows”> /DOutDir=out installer.iss
; Se instalează pentru utilizatorul curent (fără drepturi de administrator), în %LOCALAPPDATA%\Programs\Vura Selector.
#ifndef Version
  #define Version "1.0.0"
#endif
#ifndef Source
  #define Source "..\..\out\pachete\Vura Selector Windows"
#endif
#ifndef OutDir
  #define OutDir "."
#endif

[Setup]
AppId={{6F1C2B7E-4D7A-4C3F-9E2B-5A1D8C0B7E41}
AppName=Vura Selector
AppVersion={#Version}
AppVerName=Vura Selector {#Version}
AppPublisher=Vura Studios
AppPublisherURL=https://vura.ro/selector
AppSupportURL=https://vura.ro/selector
DefaultDirName={localappdata}\Programs\Vura Selector
DefaultGroupName=Vura Selector
DisableProgramGroupPage=yes
DisableDirPage=yes
PrivilegesRequired=lowest
OutputDir={#OutDir}
OutputBaseFilename=Vura-Selector-Setup
SetupIconFile=..\icon.ico
UninstallDisplayIcon={app}\Vura Selector.exe
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes

[Messages]
WelcomeLabel1=Vura Selector {#Version}
WelcomeLabel2=Instalez Vura Selector pe acest calculator. Java e inclus, nu trebuie instalat nimic altceva.%n%nLa prima pornire vei avea nevoie de emailul și cheia de licență.
FinishedLabel=Vura Selector e instalat. Îl găsești în meniul Start și pe desktop.
ButtonNext=Înainte >
ButtonBack=< Înapoi
ButtonInstall=Instalează
ButtonFinish=Gata
ButtonCancel=Renunță

[Tasks]
Name: "desktopicon"; Description: "Scurtătură pe desktop"; GroupDescription: "Scurtături:"

[Files]
Source: "{#Source}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Vura Selector"; Filename: "{app}\Vura Selector.exe"
Name: "{group}\Dezinstalează Vura Selector"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Vura Selector"; Filename: "{app}\Vura Selector.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Vura Selector.exe"; Description: "Pornește Vura Selector"; Flags: nowait postinstall skipifsilent
