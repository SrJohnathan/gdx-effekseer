@echo off
setlocal

set "SCRIPT_DIR=%~dp0"

if defined ANDROID_NDK_HOME goto :use_ndk_home
if defined ANDROID_NDK_ROOT goto :use_ndk_root

where ndk-build.cmd >nul 2>nul
if errorlevel 1 (
    echo error: ndk-build not found. Set ANDROID_NDK_HOME or ANDROID_NDK_ROOT, or add the Android NDK to PATH.
    exit /b 1
)
set "NDK_BUILD=ndk-build.cmd"
goto :build

:use_ndk_home
set "NDK_BUILD=%ANDROID_NDK_HOME%\ndk-build.cmd"
goto :build

:use_ndk_root
set "NDK_BUILD=%ANDROID_NDK_ROOT%\ndk-build.cmd"
goto :build

:build
pushd "%SCRIPT_DIR%"
call "%NDK_BUILD%" clean
if errorlevel 1 (
    popd
    exit /b 1
)
call "%NDK_BUILD%" -j4
if errorlevel 1 (
    popd
    exit /b 1
)
popd
echo Android libraries built in "%SCRIPT_DIR%libs" (arm64-v8a, armeabi-v7a, x86, x86_64)
endlocal
