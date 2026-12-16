$patterns = @(
  'SUPABASE_SERVICE_ROLE_KEY\s*[:=]\s*["''][^"''\s]+',
  'eyJ[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]{20,}\.[A-Za-z0-9_-]+'
)
$failures = @()
Get-ChildItem -Recurse -File |
  Where-Object { $_.FullName -notmatch '\\node_modules\\|\\build\\|\\dist\\|\\.dart_tool\\|\\.git\\|\.env\.example$' } |
  ForEach-Object {
    $text = Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue
    foreach ($pattern in $patterns) {
      if ($text -match $pattern) { $failures += $_.FullName }
    }
  }
if ($failures.Count -gt 0) {
  $failures | Sort-Object -Unique
  exit 1
}
Write-Host "No known secret patterns found."
