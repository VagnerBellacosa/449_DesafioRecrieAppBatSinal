#!/usr/bin/env bash
set -euo pipefail
base=$(cd "$(dirname "$0")" && pwd)
dest="$(dirname "$base")/gotham-mobile"
test ! -e "$dest" || { echo 'Destination already exists'; exit 1; }
npx --yes create-expo-app@latest "$dest" --template blank
cp "$base/App.js" "$base/README.md" "$dest/"
cp -R "$base/src" "$base/tests" "$base/docs" "$dest/"
cd "$dest"
npx expo install @react-navigation/native @react-navigation/native-stack react-native-screens react-native-safe-area-context @react-native-async-storage/async-storage expo-location expo-crypto
node --test tests/domain.test.cjs
