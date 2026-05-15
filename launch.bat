@echo off
set "ROOT=%~dp0"
set "JARS=%ROOT%jars"
set "BIN=%ROOT%bin\minecraft"
set "LIB=%ROOT%lib"

echo Building classpath...
set "CP=%BIN%"

:: Add libraries
for /R "%JARS%\libraries" %%i in (*.jar) do call :append_cp "%%i"
for /R "%JARS%\versions" %%i in (*.jar) do call :append_cp "%%i"
for /R "%LIB%" %%i in (*.jar) do call :append_cp "%%i"

echo Launching Minecraft...
cd /d "%JARS%"
java -Xmx1G -Djava.library.path="versions\1.12\1.12-natives" -cp "%CP%" Start
pause
goto :eof

:append_cp
set "CP=%CP%;%~1"
goto :eof
