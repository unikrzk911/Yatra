@echo off
setlocal
rem ============================================================
rem  Yatra - one-shot setup + run (Windows, Android emulator)
rem  Safe to re-run: every step skips itself if already done.
rem ============================================================

rem ---- Edit these if needed ----------------------------------
rem ORG is only used if android\ is missing (it is committed in the repo).
set "ORG=com.example"
set "FLUTTER=C:\src\flutter"
set "JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot"
set "SDK=%LOCALAPPDATA%\Android\Sdk"
set "IMG=system-images;android-36;google_apis;x86_64"
set "AVD=yatra"
rem ------------------------------------------------------------

set "ANDROID_HOME=%SDK%"
set "PATH=%FLUTTER%\bin;%SDK%\platform-tools;%SDK%\cmdline-tools\latest\bin;%JAVA_HOME%\bin;%PATH%"
cd /d "%~dp0"

echo [1/8] Flutter SDK
if not exist "%FLUTTER%\bin\flutter.bat" git clone --depth 1 -b stable https://github.com/flutter/flutter.git "%FLUTTER%" || goto :fail
call flutter config --no-analytics --android-sdk "%SDK%" >nul

echo [2/8] Android command-line tools
if not exist "%SDK%\cmdline-tools\latest\bin\sdkmanager.bat" (
  mkdir "%SDK%\cmdline-tools" 2>nul
  curl.exe -sSL -o "%TEMP%\cmdtools.zip" https://dl.google.com/android/repository/commandlinetools-win-17093898_latest.zip || goto :fail
  powershell -NoProfile -Command "Expand-Archive '%TEMP%\cmdtools.zip' '%SDK%\cmdline-tools' -Force; Rename-Item '%SDK%\cmdline-tools\cmdline-tools' latest" || goto :fail
)

echo [3/8] Android SDK licences - read them and answer y
call flutter doctor --android-licenses

echo [4/8] Android SDK packages (~3 GB first time)
if not exist "%SDK%\system-images\android-36\google_apis\x86_64" (
  call sdkmanager platform-tools emulator "platforms;android-36" "platforms;android-37.0" "build-tools;36.0.0" "%IMG%" || goto :fail
)
rem Gradle's own NDK auto-install fails with the new sdkmanager, so install it up front
if not exist "%SDK%\ndk\28.2.13676358" call sdkmanager "ndk;28.2.13676358" || goto :fail
rem compileSdk 37 is required by flutter_local_notifications
if not exist "%SDK%\platforms\android-37.0" call sdkmanager "platforms;android-37.0" || goto :fail

echo [5/8] android\ platform folder
set "HAD_TEST=1"
if not exist test\widget_test.dart set "HAD_TEST=0"
if not exist android\app (
  call flutter create --platforms=android --org %ORG% . || goto :fail
  rem flutter create adds a sample test that references MyApp - not in this project
  if "%HAD_TEST%"=="0" del /q test\widget_test.dart 2>nul
)
rem Project (D:) and pub cache (C:) on different drives break Kotlin incremental caches
findstr /C:"kotlin.incremental=false" android\gradle.properties >nul || (echo.& echo kotlin.incremental=false)>>android\gradle.properties
rem Location (SOS screen) + internet (release builds) permissions
powershell -NoProfile -Command "$m='android\app\src\main\AndroidManifest.xml'; $t=Get-Content $m -Raw; if($t -notmatch 'ACCESS_FINE_LOCATION'){ $p='<uses-permission android:name=\"android.permission.INTERNET\"/><uses-permission android:name=\"android.permission.ACCESS_FINE_LOCATION\"/><uses-permission android:name=\"android.permission.ACCESS_COARSE_LOCATION\"/>'; $t=$t -replace '<application', ($p + '<application'); Set-Content $m $t -Encoding utf8 }"

echo [6/8] Placeholder images for any missing assets
powershell -NoProfile -Command "Add-Type -AssemblyName System.Drawing; New-Item -ItemType Directory -Force assets\images\places | Out-Null; $n='AnnapurnaBaseCamp','Boudhanath','ChitwanNationalPark','DavisFalls','EverestViewHotel','Ghandruk','InternationalMountainMuseum','Jomsom','Kagbeni','KaliGandakiGorge','KathmanduDurbarSquare','Marpha','Muktinath','NamcheBazaar','Pashupatinath','PhewaLake','PoonHill','Sauraha','Swayambhunath','WorldPeacePagoda'; $files=@($n | ForEach-Object { \"assets\images\places\$_.jpg\" }) + 'assets\images\yatra_logo.jpeg','assets\images\yatra_app_icon.png'; foreach($f in $files){ if(-not (Test-Path $f)){ $b=New-Object Drawing.Bitmap 800,500; $g=[Drawing.Graphics]::FromImage($b); $g.Clear([Drawing.Color]::SteelBlue); $fmt=if($f -like '*.png'){[Drawing.Imaging.ImageFormat]::Png}else{[Drawing.Imaging.ImageFormat]::Jpeg}; $b.Save((Join-Path $PWD $f),$fmt); $g.Dispose(); $b.Dispose(); Write-Host \"  placeholder: $f\" } }"

echo [7/8] Dart packages
call flutter pub get || goto :fail

echo [8/8] Device
adb start-server >nul 2>&1
adb devices | findstr /R /C:"device$" >nul
if not errorlevel 1 goto :run
if not exist "%USERPROFILE%\.android\avd\%AVD%.avd" (
  echo no| avdmanager create avd -n %AVD% -k "%IMG%" -d pixel_7 || goto :fail
)
echo Starting emulator "%AVD%" (first boot can take a few minutes)...
start "" "%SDK%\emulator\emulator.exe" -avd %AVD%
adb wait-for-device
:boot
for /f "delims=" %%B in ('adb shell getprop sys.boot_completed 2^>nul') do if "%%B"=="1" goto :run
timeout /t 3 /nobreak >nul
goto :boot

:run
echo Launching Yatra...
call flutter run
goto :eof

:fail
echo.
echo *** Step failed - see the error above. ***
pause
exit /b 1
