$ErrorActionPreference = 'SilentlyContinue'
$appDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $appDir 'index.html'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop '重工待办碎纸机周报王.lnk'

# Find Edge or Chrome for crisp borderless desktop widget mode
$browser = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe" }
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe" }

$wsh = New-Object -ComObject WScript.Shell
$sc = $wsh.CreateShortcut($lnkPath)
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  $sc.TargetPath = $browser
  $sc.Arguments = "--app=`"$fileUri`" --window-size=1280,820"
} else {
  $sc.TargetPath = $htmlPath
}
$sc.WorkingDirectory = $appDir
$sc.Description = '把烦人的待办便签拖进桌面钛金碎纸机，火星四溅物理切碎解压，周五一键汇总吐出结构化周报'
$sc.Save()

Write-Output "✅ 已成功部署【重工待办碎纸机周报王】到电脑桌面：$lnkPath"
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  Start-Process -FilePath $browser -ArgumentList "--app=`"$fileUri`" --window-size=1280,820"
} else {
  Start-Process $htmlPath
}
