@rem MSVC relwithdebuginfo
@cd "%~dp0"
@call clone.cmd
@call deps.cmd
@call dontuseclang.cmd
@call envdump.cmd
@call llvmon.cmd
@call msvc.cmd
@call relwithdebuginfo.cmd
@call retry.cmd 0
@call update.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 set cpuchoice=3
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call build.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call skipenvdump.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call skipupdate.cmd
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 set cpuchoice=2
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 call build.cmd
@if /I %PROCESSOR_ARCHITECTURE%==AMD64 call skipenvdump.cmd
@if /I %PROCESSOR_ARCHITECTURE%==AMD64 call skipupdate.cmd
@set cpuchoice=1
@call build.cmd
@call distribution-packager.cmd

@rem MinGW debug optimized with assertions
@call debugoptimized.cmd
@call mingw.cmd
@call skipdeps.cmd
@call skipenvdump.cmd
@call skipupdate.cmd
@call useclang.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 set cpuchoice=3
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call build.cmd
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 set cpuchoice=2
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 call build.cmd
@set cpuchoice=1
@call dontuseclang.cmd
@call envdump.cmd
@call llvmoff.cmd

@rem Assume vaon12 GCC build only suceeds on second try.
@call retry.cmd 2
@call build.cmd
@call distribution-packager.cmd

@rem MinGW release
@call llvmon.cmd
@call release.cmd
@call retry.cmd 0
@call skipenvdump.cmd
@call useclang.cmd
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 set cpuchoice=3
@if /I %PROCESSOR_ARCHITECTURE%==ARM64 call build.cmd
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 set cpuchoice=2
@if /I NOT %PROCESSOR_ARCHITECTURE%==X86 call build.cmd
@set cpuchoice=1
@call dontuseclang.cmd
@call envdump.cmd
@call llvmoff.cmd

@rem Assume vaon12 GCC build only suceeds on second try.
@call retry.cmd 2
@call build.cmd
@call distribution-packager.cmd
