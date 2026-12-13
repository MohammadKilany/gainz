#!/bin/sh
# Bump the app version everywhere so installed apps pick up the update.
set -e
cd "$(dirname "$0")"
v=$(( $(cat version.txt) + 1 ))
echo "$v" > version.txt
sed -i '' "s/const APP_VERSION = \"[0-9]*\"/const APP_VERSION = \"$v\"/" index.html
sed -i '' "s/gainz-v[0-9]*/gainz-v$v/" sw.js
echo "version $v"
