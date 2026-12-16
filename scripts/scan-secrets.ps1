$patterns = @(
  'sb_secret_[A-Za-z0-9_-]{20,}',
  '(?im)SUPABASE_SERVICE_ROLE_KEY\s*[:=]\s*["'']?eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]+'
)
$failures = @()
$excludedDirectories = '[\\/](node_modules|\.git|\.dart_tool|\.gradle|\.pub-cache)([\\/]|$)'
$binaryExtensions = @('.png', '.jpg', '.jpeg', '.gif', '.ico', '.jar', '.zip', '.dll', '.so', '.dylib', '.bin')
Get-ChildItem -Recurse -File |
  Where-Object {
    $_.FullName -notmatch $excludedDirectories -and
    $_.Extension.ToLowerInvariant() -notin $binaryExtensions
  } |
  ForEach-Object {
    $text = Get-Content $_.FullName -Raw -ErrorAction Stop
    foreach ($pattern in $patterns) {
      if ([regex]::IsMatch($text, $pattern)) { $failures += $_.FullName }
    }
  }

$historyPattern = 'sb_secret_[A-Za-z0-9_-]{20,}|SUPABASE_SERVICE_ROLE_KEY\s*[:=]\s*["'']?eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]+'
$historyMatches = & git log --all --format=%H -G $historyPattern -- .
if ($LASTEXITCODE -ne 0) {
  Write-Error "Could not scan Git history for credentials."
  exit 1
}
if ($historyMatches) { $failures += "Git history" }

if ($failures.Count -gt 0) {
  $failures | Sort-Object -Unique
  exit 1
}
Write-Host "No Supabase secret keys found in files or Git history."
