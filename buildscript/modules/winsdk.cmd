@setlocal ENABLEDELAYEDEXPANSION
@set winsdkcount=0
@set WINSDK_VER=
@for /f tokens^=* %%a IN ('dir /B /A^:D "%winsdkloc%\bin" 2^>nul') DO @IF EXIST "%winsdkloc%\include\%%a\um\Windows.h" (
@set /a winsdkcount+=1
@IF NOT "%buildmachineinfo%"=="1" if !winsdkcount! EQU 1 echo Select Windows SDK installation
@IF "%buildmachineinfo%"=="1" if !winsdkcount! EQU 1 echo Listing Windows SDK installations
@echo !winsdkcount!. %%a
@IF NOT "%buildmachineinfo%"=="1" set winsdk[!winsdkcount!]=%%a
)
@if %winsdkcount% GTR 0 echo.
@IF "%buildmachineinfo%"=="1" exit /b
@if %winsdkcount% GTR 1 echo Note: This wom't work with Meson Visual Studio backend - https://github.com/mesonbuild/meson/issues/3202
@if %winsdkcount% GTR 1 echo.

:selectwinsdk
@if %winsdkcount% GTR 0 call "%devroot%\%projectname%\bin\modules\prompt.cmd" selectwinsdk "Enter choice:"
@if %winsdkcount% GTR 0 set WINSDK_VER=!winsdk[%selectwinsdk%]!
@endlocal&set WINSDK_VER=%WINSDK_VER%&set WDK_VER=%WINSDK_VER%
