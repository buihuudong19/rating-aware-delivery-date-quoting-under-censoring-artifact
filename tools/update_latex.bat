@echo off
REM ---------------------------------------------------------------------------------------------
REM Rebuild the LaTeX manuscript from the outputs of this folder: runs build_all.bat of the manuscript folder
REM (refresh of the number macros, table bodies and figures, tools\check_claims.py, every PDF and the format checks)
REM with this folder as the source of the outputs. The LaTeX sources of the article are not part of this repository.
REM Usage: tools\update_latex.bat path\to\manuscript-folder
REM ---------------------------------------------------------------------------------------------
setlocal
cd /d "%~dp0\.."
set "TEX=%~1"
if "%TEX%"=="" (
    echo Give the folder of the LaTeX manuscript as the first argument.
    pause
    exit /b 1
)
if not exist "%TEX%\main.tex" (
    echo %TEX%\main.tex was not found. Give the folder of the LaTeX manuscript as the first argument.
    pause
    exit /b 1
)
set "P2DU_CODE=%CD%"
call "%TEX%\build_all.bat"
exit /b %ERRORLEVEL%
