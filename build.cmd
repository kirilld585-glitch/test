@echo off
REM Build the PC1 agent into a single self-contained exe using the .NET Framework
REM compiler that ships with Windows (no SDK required).
set CSC=C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe
"%CSC%" /nologo /target:exe /platform:x64 /out:esp32hid.exe ^
  /reference:System.dll ^
  /reference:System.Windows.Forms.dll ^
  /reference:System.Drawing.dll ^
  /reference:System.Management.dll ^
  /reference:System.Web.Extensions.dll ^
  Program.cs InputForm.cs Keymap.cs AgentServer.cs
if %ERRORLEVEL%==0 (echo Built esp32hid.exe) else (echo BUILD FAILED)
