param(
  [string]$Message = ""
)

$ErrorActionPreference = "Stop"
$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
Set-Location $repoRoot

Write-Host ""
Write-Host "== Hexo blog publish =="
Write-Host ""

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw "Git is not installed or not available in PATH."
}

if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
  throw "npm is not installed or not available in PATH."
}

$remote = & git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0 -or -not $remote) {
  Write-Host "No GitHub remote is configured yet." -ForegroundColor Yellow
  Write-Host "Create a GitHub repository named 'blog', then run:" -ForegroundColor Yellow
  Write-Host "  git remote add origin https://github.com/anonhahaha/blog.git"
  Write-Host ""
  exit 1
}

$config = Get-Content -Raw "_config.yml"
if ($config -match "YOUR_GITHUB_USERNAME") {
  Write-Host "Before publishing, replace YOUR_GITHUB_USERNAME in _config.yml." -ForegroundColor Yellow
  Write-Host "Also update the GitHub link in _config.fluid.yml if needed."
  Write-Host ""
  exit 1
}

Write-Host "Building site..."
npm run build

$status = git status --porcelain
if (-not $status) {
  Write-Host "Nothing changed. The site is already up to date."
  exit 0
}

if (-not $Message) {
  $Message = "Update blog"
}

Write-Host ""
Write-Host "Committing changes..."
git add .
git commit -m $Message

Write-Host ""
Write-Host "Pushing to GitHub. GitHub Actions will publish the site..."
git push origin main

Write-Host ""
Write-Host "Done. Check the Actions tab in your GitHub repository for deployment progress."
