@echo off
rem Based on PML Publisher User Guide 1.0
rem Keep a clean source backup. Publisher does not provide a decryptor.
rem Adjust these paths before running the template.

set PUBLISHER_EXE=pmlencrypt.exe
set SOURCE=pmllib_original
set TARGET=pmllib

if not exist "%SOURCE%" (
  echo Source folder "%SOURCE%" not found.
  echo Rename or copy your original PMLLIB to "%SOURCE%" before running this template.
  goto :eof
)

xcopy /E /I /Y "%SOURCE%" "%TARGET%"
"%PUBLISHER_EXE%" -pmllib "%SOURCE%" "%TARGET%"

if errorlevel 1 (
  echo Publish failed. Keep using the source backup and review the command line.
  goto :eof
)

echo Publish complete. Verify the target PMLLIB in a test environment before distribution.
