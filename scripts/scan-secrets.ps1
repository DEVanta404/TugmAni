$patterns = @(
  'sb_secret_[A-Za-z0-9_-]{20,}',
  '(?im)SUPABASE_SERVICE_ROLE_KEY\s*[:=]\s*["'']?eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]+'
)
$failures = @()
$repositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$excludedDirectories = '[\\/](node_modules|\.git|\.dart_tool|\.gradle|\.pub-cache)([\\/]|$)'
$binaryExtensions = @('.png', '.jpg', '.jpeg', '.gif', '.ico', '.jar', '.zip', '.dll', '.so', '.dylib', '.bin')
 $files = & git -C $repositoryRoot ls-files --cached --others --exclude-standard
if ($LASTEXITCODE -ne 0) {
  Write-Error "Could not enumerate repository files."
  exit 1
}
foreach ($file in $files) {
  $path = Join-Path $repositoryRoot $file
  if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { continue }
  $item = Get-Item -LiteralPath $path
  if ($item.FullName -match $excludedDirectories -or
      $item.Extension.ToLowerInvariant() -in $binaryExtensions) { continue }
  $text = Get-Content -LiteralPath $path -Raw -ErrorAction Stop
  if ($null -eq $text) { $text = '' }
  foreach ($pattern in $patterns) {
    if ([regex]::IsMatch($text, $pattern)) { $failures += $item.FullName }
  }
}

$historyPattern = 'sb_secret_[A-Za-z0-9_-]{20,}|SUPABASE_SERVICE_ROLE_KEY\s*[:=]\s*["'']?eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]+'
$historyMatches = & git -C $repositoryRoot log --all --format=%H -G $historyPattern -- .
if ($LASTEXITCODE -ne 0) {
  Write-Error "Could not scan Git history for credentials."
  exit 1
}
if ($historyMatches) { $failures += "Git history" }

if ($failures.Count -gt 0) {
  $failures | Sort-Object -Unique
  exit 1
}
Write-Host "No Supabase secret keys found in tracked or non-ignored files or Git history."
