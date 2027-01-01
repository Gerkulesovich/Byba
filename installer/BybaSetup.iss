; Byba Windows installer (Inno Setup 6)
; Build: iscc.exe installer\BybaSetup.iss  ->  dist\BybaSetup.exe
; Expects the ready Windows build in ..\game (Byba.exe, Byba_Data, UnityPlayer.dll, ...).

#define MyAppName "Byba"
#define MyAppVersion "1.0.7"
#define MyAppPublisher "Gerkulesovich"
#define MyAppURL "https://github.com/Gerkulesovich/Byba"
#define MyAppExeName "Byba.exe"

[Setup]
AppId={{7C1E5B42-3D9A-4E6B-9F20-8A4C6D1E9B37}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}/releases
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=..\dist
OutputBaseFilename=BybaSetup
SetupIconFile=Byba.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
DisableWelcomePage=no

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
; Exclude user-local settings so every player starts with defaults.
Source: "..\game\*"; DestDir: "{app}"; Excludes: "\settings.cfg"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
