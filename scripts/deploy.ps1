# Creates the public GitHub repo (first run) and enables GitHub Pages.
$gh = "C:\Program Files\GitHub CLI\gh.exe"
Set-Location (Join-Path $PSScriptRoot '..')
git add -A; git commit -qm "Add deploy script" 2>$null
& $gh repo view sigil *> $null
if ($LASTEXITCODE) { & $gh repo create sigil --public --source=. --push } else { git push -q }
$u = & $gh api user -q .login
& $gh api -X POST "repos/$u/sigil/pages" -f 'source[branch]=main' -f 'source[path]=/' 2>$null | Out-Null
"LIVE: https://$u.github.io/sigil/"
