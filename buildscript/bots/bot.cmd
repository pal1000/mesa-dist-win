@rem MSVC relwithdebuginfo
@cd "%~dp0"
@call clone.cmd
@call msvc.cmd
@call relwithdebuginfo.cmd
@call dontuseclang.cmd
@call llvmon.cmd
@call update.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 set cpuchoice=3
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call deps.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call build.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call skipupdate.cmd
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 set cpuchoice=2
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 call deps.cmd
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 call build.cmd
@if /I %PROCESSOR_ARCHITECTURE%==AMD64 call skipupdate.cmd
@set cpuchoice=1
@call deps.cmd
@call build.cmd
@call distribution-packager.cmd


@rem MinGW debug optimized with assertions
