#!/bin/sh
# Buduje JustInstall.exe (.NET Framework 4.8 – wbudowany w Windows 10/11). Wymaga: mono (mcs).
set -e
cd "$(dirname "$0")"
mkdir -p dist
# Kompilacja na bibliotekach referencyjnych .NET Framework 4.8 (nie Mono) – inaczej mcs potrafi wybrać metody,
# których w Windowsie nie ma (np. String.Split(char, StringSplitOptions) → MissingMethodException u użytkownika).
API=/usr/lib/mono/4.8-api
mcs -nologo -target:winexe -optimize+ -langversion:7 -out:dist/JustInstall.exe \
  -win32icon:assets/icon.ico -win32manifest:app.manifest \
  -nostdlib -r:$API/mscorlib.dll -r:$API/System.dll -r:$API/System.Core.dll \
  -r:$API/System.Windows.Forms.dll -r:$API/System.Drawing.dll -r:$API/System.Web.Extensions.dll \
  -resource:assets/justinstall-128.png,justinstall-128.png \
  -resource:assets/justmusic-128.png,justmusic-128.png \
  -resource:assets/justminecraft-128.png,justminecraft-128.png \
  -resource:assets/justtalk-128.png,justtalk-128.png \
  src/*.cs
cp dist/JustInstall.exe JustInstall.exe
ls -la JustInstall.exe
