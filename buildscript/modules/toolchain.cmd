@setlocal ENABLEDELAYEDEXPANSION
@rem Find vswhere tool.
@set toolchain=msvc
@set msvcver=null
@set msvcname=null
@set vswhere="%ProgramFiles%
@IF /I NOT %PROCESSOR_ARCHITECTURE%==X86 set vswhere=%vswhere% (x86)
@set vswhere=%vswhere%\Microsoft Visual Studio\Installer\vswhere.exe"

:findcompilers
@set vsenv=null
@set toolset=0
@set totaltoolchains=0
@set totalmsvc=0
@IF EXIST %vswhere% for /F delims^=^ eol^= %%a IN ('%vswhere% -prerelease -products * -property catalog_productDisplayVersion 2^>^&1') do @(
set /a totalmsvc+=1
set /a totaltoolchains+=1
set msvcversions[!totalmsvc!]=%%a
)
@IF EXIST "%msysloc%" set /a totaltoolchains+=1
@IF %totaltoolchains%==0 (
@echo Error: No compiler found. Cannot continue.
@call "%devroot%\%projectname%\bin\modules\break.cmd" 1
@exit
)
@set msvccount=0
@IF EXIST %vswhere% for /F delims^=^ eol^= %%a IN ('%vswhere% -prerelease -products * -property displayName 2^>^&1') do @(
set /a msvccount+=1
set msvcnames[!msvccount!]=%%a
)
@if %botmode% LEQ 0 cls
@if %botmode% GTR 0 echo.
@IF NOT "%buildmachineinfo%"=="1" echo Available compile toolchains
@IF %totalmsvc% GTR 0 FOR /L %%a IN (1,1,%totalmsvc%) do @(
@IF NOT "%buildmachineinfo%"=="1" echo %%a.!msvcnames[%%a]! v!msvcversions[%%a]!
@IF "%buildmachineinfo%"=="1" echo Listing C/C++ toolsets for !msvcnames[%%a]! v!msvcversions[%%a]!
@IF "%buildmachineinfo%"=="1" call "%devroot%\%projectname%\buildscript\modules\msvcpp.cmd" %%a
)
@IF NOT "%buildmachineinfo%"=="1" IF EXIST "%msysloc%" echo %totaltoolchains%. MSYS2 Mingw-w64
@IF NOT "%buildmachineinfo%"=="1" echo.
@IF "%buildmachineinfo%"=="1" exit /b

@rem Select toolchain
@if %botmode% LEQ 0 set selecttoolchain=0
@call "%devroot%\%projectname%\bin\modules\prompt.cmd" selecttoolchain "Select toolchain:"
@IF "%selecttoolchain%"=="%totaltoolchains%" IF EXIST "%msysloc%" (
@set toolchain=gcc
@GOTO selectedgcc
)
@set validtoolchain=1
@IF "%selecttoolchain%"=="" (
@echo Invalid entry
@call "%devroot%\%projectname%\bin\modules\break.cmd"
@GOTO findcompilers
)
@IF %selecttoolchain% LEQ 0 set validtoolchain=0
@IF %selecttoolchain% GTR %totaltoolchains% set validtoolchain=0
@IF %validtoolchain%==0 (
@echo Invalid entry
@call "%devroot%\%projectname%\bin\modules\break.cmd"
@GOTO findcompilers
)

@rem Determine version and build enviroment launcher PATH for selected Visual Studio installation
@set msvccount=0
@for /F delims^=^ eol^= %%a IN ('%vswhere% -prerelease -products * -property installationPath 2^>^&1') do @(
set /a msvccount+=1
IF !msvccount!==%selecttoolchain% set vsenv="%%a\VC\Auxiliary\Build\vcvarsall.bat"
)
@FOR /L %%a IN (1,1,%totalmsvc%) do @(
IF "%%a"=="%selecttoolchain%" set msvcname=!msvcnames[%%a]!
IF "%%a"=="%selecttoolchain%" set msvcver=!msvcversions[%%a]!
)

:novcpp
@IF NOT EXIST %vsenv% echo Error: Selected Visual Studio installation lacks Desktop development with C++ Build Tools necessary to build Mesa3D.
@IF NOT EXIST %vsenv% call "%devroot%\%projectname%\bin\modules\prompt.cmd" addvcpp "Add Desktop development with C++ Build Tools - y/n:"
@IF NOT EXIST %vsenv% IF /I NOT "%addvcpp%"=="y" call "%devroot%\%projectname%\bin\modules\break.cmd"
@IF NOT EXIST %vsenv% IF /I NOT "%addvcpp%"=="y" GOTO findcompilers
@IF NOT EXIST %vsenv% %vswhere:~0,-12%vs_installer.exe"
@IF NOT EXIST %vsenv% GOTO findcompilers

:selectedmsvc
@set TITLE=%TITLE% using Visual Studio
@set toolset=%msvcver:~0,2%
@GOTO selectedcompiler

:selectedgcc
@set TITLE=%TITLE% using MSYS2 Mingw-w64
@GOTO selectedcompiler

:selectedcompiler
@TITLE %TITLE%
@endlocal&set toolchain=%toolchain%&set vsenv=%vsenv%&set toolset=%toolset%&set msvcname=%msvcname%&set msvcver=%msvcver%&set TITLE=%TITLE%