$ErrorActionPreference = "Stop"
$buildDirectory = Join-Path $PSScriptRoot "build"

python -m PyInstaller `
  --onefile `
  --windowed `
  --name ResumeBuilder `
  --distpath $PSScriptRoot `
  --workpath $buildDirectory `
  --specpath $buildDirectory `
  (Join-Path $PSScriptRoot "resume_builder_ui.py")

if ($LASTEXITCODE -ne 0) {
  throw "PyInstaller failed with exit code $LASTEXITCODE."
}
Write-Host "Built $(Join-Path $PSScriptRoot 'ResumeBuilder.exe')"
