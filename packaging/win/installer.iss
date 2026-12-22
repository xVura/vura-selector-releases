; Installerul de Windows (Inno Setup 6). Îl construiește fluxul „Pachete” din repo-ul public:
;   ISCC /DVersion=1.2.0 /DSource=<folderul „Vura Selector Windows”> /DOutDir=out installer.iss
; La pornire întreabă: doar pentru mine (fără drepturi de administrator, implicit în %LOCALAPPDATA%\Programs) sau
; pentru toți utilizatorii (Program Files, cere administrator). Apoi poți alege orice folder de instalare.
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
DefaultDirName={autopf}\Vura Selector
DefaultGroupName=Vura Selector
DisableProgramGroupPage=yes
DisableDirPage=no
UsePreviousAppDir=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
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

; Româna are nevoie de Romanian.isl (îl descarcă fluxul „Pachete”); fără el, installerul e doar în engleză.
#if FileExists(AddBackslash(SourcePath) + "Romanian.isl")
  #define HaveRo
#endif

[Languages]
#ifdef HaveRo
Name: "ro"; MessagesFile: "Romanian.isl"
#endif
Name: "en"; MessagesFile: "compiler:Default.isl"

[Messages]
en.WelcomeLabel1=Vura Selector {#Version}
en.WelcomeLabel2=This installs Vura Selector on your computer. Java is included, there's nothing else to install.%n%nThe first time you open it you'll need your license email and key.
en.FinishedLabel=Vura Selector is installed. You'll find it in the Start menu and on the desktop.
#ifdef HaveRo
ro.WelcomeLabel1=Vura Selector {#Version}
ro.WelcomeLabel2=Instalez Vura Selector pe acest calculator. Java e inclus, nu trebuie instalat nimic altceva.%n%nLa prima pornire vei avea nevoie de emailul și cheia de licență.
ro.FinishedLabel=Vura Selector e instalat. Îl găsești în meniul Start și pe desktop.
ro.ButtonNext=Înainte >
ro.ButtonBack=< Înapoi
ro.ButtonInstall=Instalează
ro.ButtonFinish=Gata
ro.ButtonCancel=Renunță
ro.ButtonBrowse=&Alege…
ro.SelectDirLabel3=Vura Selector se instalează în folderul de mai jos.
ro.SelectDirBrowseLabel=Ca să continui, apasă Înainte. Ca să-l instalezi în alt loc, apasă Alege…
ro.SelectDirDesc=Unde instalez Vura Selector?
ro.WizardSelectDir=Alege folderul de instalare
ro.PrivilegesRequiredOverrideTitle=Pentru cine instalezi
ro.PrivilegesRequiredOverrideInstruction=Instalezi doar pentru tine sau pentru toți?
ro.PrivilegesRequiredOverrideText1=%1 se poate instala pentru toți utilizatorii acestui calculator (cere drepturi de administrator) sau doar pentru tine.
ro.PrivilegesRequiredOverrideText2=%1 se poate instala doar pentru tine sau pentru toți utilizatorii acestui calculator (cere drepturi de administrator).
ro.PrivilegesRequiredOverrideAllUsers=Pentru &toți utilizatorii (în Program Files)
ro.PrivilegesRequiredOverrideAllUsersRecommended=Pentru &toți utilizatorii (în Program Files, recomandat)
ro.PrivilegesRequiredOverrideCurrentUser=Doar pentru &mine
ro.PrivilegesRequiredOverrideCurrentUserRecommended=Doar pentru &mine (recomandat)
#endif

[CustomMessages]
en.DesktopShortcut=Desktop shortcut
en.ShortcutsGroup=Shortcuts:
en.UninstallIt=Uninstall Vura Selector
en.StartIt=Start Vura Selector
#ifdef HaveRo
ro.DesktopShortcut=Scurtătură pe desktop
ro.ShortcutsGroup=Scurtături:
ro.UninstallIt=Dezinstalează Vura Selector
ro.StartIt=Pornește Vura Selector
#endif

[Tasks]
Name: "desktopicon"; Description: "{cm:DesktopShortcut}"; GroupDescription: "{cm:ShortcutsGroup}"

[Files]
Source: "{#Source}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\Vura Selector"; Filename: "{app}\Vura Selector.exe"
Name: "{group}\{cm:UninstallIt}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\Vura Selector"; Filename: "{app}\Vura Selector.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\Vura Selector.exe"; Description: "{cm:StartIt}"; Flags: nowait postinstall skipifsilent
