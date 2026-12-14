$ErrorActionPreference = 'Stop'
$dest = Join-Path (Split-Path $PSScriptRoot -Parent) 'gotham-mobile'
if (Test-Path $dest) { throw "Destination already exists: $dest" }
npx --yes create-expo-app@latest $dest --template blank
if ($LASTEXITCODE -ne 0) { throw 'Expo initialization failed' }
Copy-Item "$PSScriptRoot/App.js" $dest -Force
foreach ($folder in @('src','tests','docs')) { Copy-Item "$PSScriptRoot/$folder" $dest -Recurse -Force }
Copy-Item "$PSScriptRoot/README.md" $dest -Force
Set-Location $dest
npx expo install @react-navigation/native @react-navigation/native-stack react-native-screens react-native-safe-area-context @react-native-async-storage/async-storage expo-location expo-crypto
if ($LASTEXITCODE -ne 0) { throw 'Dependency installation failed' }
node --test tests/domain.test.cjs
