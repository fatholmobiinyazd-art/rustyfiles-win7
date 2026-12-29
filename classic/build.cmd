@echo off
setlocal
cd /d "%~dp0"

where msbuild >nul 2>nul
if errorlevel 1 (
  echo ERROR: MSBuild was not found.
  echo Run this script from a Visual Studio 2022 x86 Native Tools Command Prompt.
  exit /b 1
)

if not exist dist mkdir dist
if not exist obj mkdir obj

msbuild RustyFilesClassic.sln /t:Rebuild /nologo /m /p:Configuration=Release /p:Platform=Win32
if errorlevel 1 exit /b 1

if not exist dist\RustyFilesClassic.exe (
  echo ERROR: MSBuild finished without creating the expected executable.
  exit /b 2
)

echo.
echo Build complete: %CD%\dist\RustyFilesClassic.exe
echo Target: x86 / x86 / Windows 7 SP1 API baseline / static MSVC runtime.
echo Run scripts\verify-build.cmd to inspect the PE file before testing on both Windows versions.
exit /b 0
