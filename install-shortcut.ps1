$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$launcher = Join-Path $root 'launch-codex.ps1'
$desktop = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Codex.lnk'
$start = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs\Codex.lnk'
$shell = New-Object -ComObject WScript.Shell
foreach ($path in @($desktop, $start)) {
  $shortcut = $shell.CreateShortcut($path)
  $shortcut.TargetPath = Join-Path $env:WINDIR 'System32\WindowsPowerShell\v1.0\powershell.exe'
  $shortcut.Arguments = '-NoProfile -ExecutionPolicy Bypass -File "' + $launcher + '"'
  $shortcut.WorkingDirectory = $root
  $icon = Join-Path $root 'codex.ico'
  if (Test-Path $icon) { $shortcut.IconLocation = $icon }
  $shortcut.Description = 'Show the original Codex loading animation, then open Codex'
  $shortcut.Save()
}
Write-Host "Created Codex shortcuts on the Desktop and Start Menu."
