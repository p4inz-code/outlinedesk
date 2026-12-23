# Puts an Outlinedesk licence key into the app's settings file on this Windows computer.
# Run it while Outlinedesk is closed, as the person who will use the app (it writes to that user's %APPDATA%).
#   powershell -NoProfile -ExecutionPolicy Bypass -File seed-licence.ps1 -KeyFile \\server\share\licence.deskkey
# -DataDir overrides the folder (default: %APPDATA%\Outlinedesk). Other settings in settings.json are kept.
param(
  [Parameter(Mandatory = $true)][string]$KeyFile,
  [string]$DataDir = (Join-Path $env:APPDATA 'Outlinedesk')
)
$ErrorActionPreference = 'Stop'
$raw = (Get-Content -Raw -LiteralPath $KeyFile).Trim([char]0xFEFF, ' ', "`r", "`n", "`t")
if ($raw.StartsWith('{')) { $raw = [string](($raw | ConvertFrom-Json).key) }
$key = $raw -replace '\s', ''
if ($key -notmatch '^DESK-[A-Za-z0-9_-]+\.[A-Za-z0-9_-]+$') { throw 'That does not look like an Outlinedesk key file.' }
New-Item -ItemType Directory -Force -Path $DataDir | Out-Null
$file = Join-Path $DataDir 'settings.json'
$settings = [ordered]@{}
if (Test-Path -LiteralPath $file) {
  $text = Get-Content -Raw -LiteralPath $file
  if ($text.Trim().Length -gt 0) { ($text | ConvertFrom-Json).PSObject.Properties | ForEach-Object { $settings[$_.Name] = $_.Value } }
}
$settings['licenseKey'] = $key
$tmp = $file + '.tmp'
[IO.File]::WriteAllText($tmp, ($settings | ConvertTo-Json -Depth 20 -Compress), (New-Object Text.UTF8Encoding $false))
Move-Item -Force -LiteralPath $tmp -Destination $file
Write-Output ('Licence key written to ' + $file)
