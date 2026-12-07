@echo off
setlocal

set "editorVcBuild="
if defined VS80COMNTOOLS set "editorVcBuild=%VS80COMNTOOLS%..\..\VC\vcpackages\vcbuild.exe"
if not exist "%editorVcBuild%" set "editorVcBuild=%ProgramFiles(x86)%\Microsoft Visual Studio 8\VC\vcpackages\vcbuild.exe"
if not exist "%editorVcBuild%" (
    >&2 echo Sandbox requires Visual C++ 2005 with the x64 compiler, Platform SDK, and MFC.
    exit /b 1
)

set "editorBuildOption="
if /i "%~1"=="clean" set "editorBuildOption=/clean"
if /i "%~1"=="rebuild" set "editorBuildOption=/rebuild"
if not "%~1"=="" if not defined editorBuildOption (
    >&2 echo Usage: BuildEditor.cmd [clean^|rebuild]
    exit /b 2
)

pushd "%~dp0" || exit /b 1
"%editorVcBuild%" /nologo %editorBuildOption% Editor.vcproj "Profile|x64"
set "editorBuildExitCode=%ERRORLEVEL%"
popd
exit /b %editorBuildExitCode%
