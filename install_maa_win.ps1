Write-Host "==== Installing VC++ Runtime ===="
winget install "Microsoft.VCRedist.2015+.x64" `
  --override "/repair /passive /norestart" `
  --uninstall-previous `
  --accept-package-agreements `
  --force

Write-Host "==== Installing maa-cli ===="
Invoke-WebRequest `
  -Uri "https://raw.githubusercontent.com/MaaAssistantArknights/maa-cli/main/install.ps1" `
  -OutFile install.ps1

.\install.ps1

Write-Host "==== Installing MaaCore ===="
maa install

Write-Host "==== Done ===="
maa --version