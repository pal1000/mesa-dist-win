@setlocal
@for /f tokens^=4 %%a IN ('systeminfo 2^>nul ^| find "Available Physical Memory"') DO @set throttle=%%a
@set throttle=%throttle:,=.%
@set /a throttle*=4
@set /a throttle/=5
@IF %throttle% GTR %NUMBER_OF_PROCESSORS% set throttle=%NUMBER_OF_PROCESSORS%
@if %botmode% LEQ 0 call "%devroot%\%projectname%\bin\modules\prompt.cmd" throttle "Do you want to throttle build. Enter number of parallel jobs. Defaults to min((int)AvailableRam/1.25,%NUMBER_OF_PROCESSORS%). You should not enter a value greater than that - %throttle%:"
@IF %throttle% EQU %NUMBER_OF_PROCESSORS% set TITLE=%TITLE% - No CPU Cap
@IF %throttle% NEQ %NUMBER_OF_PROCESSORS% set TITLE=%TITLE% - CPU Cap %throttle%/%NUMBER_OF_PROCESSORS%
@TITLE %TITLE%
@endlocal&set TITLE=%TITLE%&set throttle=%throttle%