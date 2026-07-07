# 上传 career-portfolio → GitHub
# 没有远程仓库就 gh repo create，然后 push
# 用法：powershell -ExecutionPolicy Bypass -File scripts\push-to-github.ps1

$Root = (Resolve-Path "$PSScriptRoot\..").Path
Set-Location $Root
Write-Host "Portfolio root: $Root"

if (-not (Test-Path .git)) {
    git init -b main | Out-Host
    git remote add origin https://github.com/TheZ1997000/career-portfolio.git | Out-Host
}

# 仅本仓库设置作者（不改 global）
git config user.name "EDY"
git config user.email "edy@users.noreply.github.com"

Write-Host "`n[1/4] Create repo on GitHub (skip if exists)..."
$prevEA = $ErrorActionPreference
$ErrorActionPreference = "SilentlyContinue"
& gh repo create career-portfolio --public --description "Career portfolio: overseas growth analytics projects and resume outputs" 2>&1 | Out-Host
$ErrorActionPreference = $prevEA

Write-Host "`n[2/4] git add..."
git add -A
git status --short

Write-Host "`n[3/4] git commit..."
$commitTitle = "Sync career portfolio: 10 projects and resume 2026-07-07"
$commitBody = @"
Add metrics dictionary, MCP engineering, scan report, P1 drafts, and updated resume output.
"@
git commit -m $commitTitle -m $commitBody
if ($LASTEXITCODE -ne 0) { Write-Host "      (no new commit)" }

Write-Host "`n[4/4] git push..."
git branch -M main 2>$null | Out-Null
git push -u origin main
if ($LASTEXITCODE -ne 0) {
    Write-Error "git push failed"
    exit 1
}

Write-Host "`nDone: https://github.com/TheZ1997000/career-portfolio"
git log -1 --oneline
