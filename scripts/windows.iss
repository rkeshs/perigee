; The Windows installer. Built by windows.ps1, which passes the version.
#ifndef Version
  #define Version "0.0.0"
#endif
[Setup]
AppId={{7C1B7E0E-3B0C-4E0B-9C62-5E3B1D0A9F41}
AppName=Perigee
AppVersion={#Version}
AppVerName=Perigee {#Version}
AppPublisher=Rishikesh S
AppPublisherURL=https://github.com/rkeshs/perigee
AppSupportURL=https://github.com/rkeshs/perigee/issues
; Just for the person installing it, so Windows doesn't ask for an administrator.
PrivilegesRequired=lowest
DefaultDirName={autopf}\Perigee
DisableProgramGroupPage=yes
DisableDirPage=auto
DisableWelcomePage=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
OutputDir=..\dist
OutputBaseFilename=Perigee-{#Version}-windows-setup
SetupIconFile=..\app\icon\dark.ico
UninstallDisplayIcon={app}\Perigee.exe
WizardStyle=modern
WizardImageFile=art\setup-side.bmp
WizardSmallImageFile=art\setup-corner.bmp
Compression=lzma2/max
SolidCompression=yes
CloseApplications=yes
[Tasks]
Name: desktopicon; Description: "Add Perigee to the desktop"; Flags: unchecked
[Files]
Source: "..\dist\windows\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion
[Icons]
Name: "{autoprograms}\Perigee"; Filename: "{app}\Perigee.exe"
Name: "{autodesktop}\Perigee"; Filename: "{app}\Perigee.exe"; Tasks: desktopicon
[Run]
Filename: "{app}\Perigee.exe"; Description: "Open Perigee"; Flags: nowait postinstall skipifsilent
; After Perigee updates itself, which runs this without any windows.
Filename: "{app}\Perigee.exe"; Flags: nowait skipifnotsilent
[UninstallRun]
; Takes the command line tool out of Path, if it was ever added.
Filename: "{app}\bin\perigee.exe"; Parameters: "--forget-command"; Flags: runhidden; RunOnceId: "ForgetCommand"
