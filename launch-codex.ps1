$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$hta = Join-Path $root 'codex-loader.hta'
$htaProcess = Start-Process -FilePath (Join-Path $env:WINDIR 'System32\mshta.exe') -ArgumentList ('"' + $hta + '"') -WorkingDirectory $root -PassThru
Start-Sleep -Milliseconds 350
$app = Get-StartApps | Where-Object { $_.Name -match '^(ChatGPT|Codex)$' } | Select-Object -First 1
if (-not $app) { throw 'Could not find the installed Codex app in the Windows Start menu.' }
Start-Process explorer.exe -ArgumentList ('shell:AppsFolder\' + $app.AppID)
$minimumDisplayUntil = (Get-Date).AddSeconds(8.6)
$deadline = (Get-Date).AddSeconds(45)
do {
  Start-Sleep -Milliseconds 500
  $window = Get-Process -Name ChatGPT -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1
  if ($window -and (Get-Date) -ge $minimumDisplayUntil) { Stop-Process -Id $htaProcess.Id -Force -ErrorAction SilentlyContinue; exit 0 }
} while ((Get-Date) -lt $deadline)
