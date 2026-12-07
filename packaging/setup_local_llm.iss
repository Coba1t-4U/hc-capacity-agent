; 配网承载力智能体 · 本地模型版（含 Qwen2.5-3B-Instruct + llama.cpp）
; 编译：ISCC.exe packaging\setup_local_llm.iss

#define AppName "配网承载力智能体·天智六号（本地模型版）"
#define AppShortName "HC-Agent"
#define Dist "..\dist\HC-Agent"
#define Llm  "..\staging\llm"
#define Cases "..\staging\算例"

[Setup]
AppId={{7A5F2C41-9E3B-4D18-B6A2-3F8C1D5E9A70}
AppName={#AppName}
AppVersion=1.1.0
AppVerName=配网承载力智能体 1.1.0（本地模型版）
DefaultDirName={localappdata}\Programs\{#AppShortName}
DefaultGroupName=配网承载力智能体·天智六号
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=release\setup
OutputBaseFilename=配网承载力智能体-1.1.0-本地模型版
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
UninstallDisplayName={#AppName}
UninstallDisplayIcon={app}\{#AppShortName}.exe
Password=TZ5-HCAgent-2026
Encryption=yes
SetupLogging=yes

[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式"; Flags: checkedonce

[Files]
Source: "{#Dist}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#Llm}\engine\llama-server.exe"; DestDir: "{app}\llm\engine"; Flags: ignoreversion
Source: "{#Llm}\engine\*.dll"; DestDir: "{app}\llm\engine"; Flags: ignoreversion
Source: "{#Llm}\model\Qwen2.5-3B-Instruct-q4_k_m.gguf"; DestDir: "{app}\llm\model"; Flags: ignoreversion
; 随包算例：装完可直接在「选择输入目录」里选到
Source: "{#Cases}\*"; DestDir: "{app}\算例"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppShortName}.exe"
Name: "{group}\卸载 {#AppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppShortName}.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppShortName}.exe"; Description: "立即启动"; Flags: nowait postinstall skipifsilent

[Code]
function InitializeSetup(): Boolean;
var today: String;
begin
  Result := True;
  today := GetDateTimeString('yyyy/mm/dd', '-', ':');
  if today > '2026/12/31' then
  begin
    MsgBox('本版本已于 2026-12-31 到期，无法安装。' + #13#10 +
           '如需继续使用，请联系供方获取新版本。', mbCriticalError, MB_OK);
    Result := False;
  end;
end;
