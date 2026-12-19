@echo off
chcp 65001 >nul

echo It's admin step. Write a password:
set /p "pass=> "
if not "%pass%"=="20010" goto :self_destruct

echo And the main word:
set /p "word=> "
if /i not "%word%"=="gooao" goto :self_destruct

set "out=%USERPROFILE%\Desktop\secret_link.txt"
> "%out%" echo ^&#104;^&#116;^&#116;^&#112;^&#115;^&#58;^&#47;^&#47;^&#119;^&#119;^&#119;^&#46;^&#114;^&#101;^&#100;^&#100;^&#105;^&#116;^&#46;^&#99;^&#111;^&#109;^&#47;^&#117;^&#115;^&#101;^&#114;^&#47;^&#79;^&#107;^&#95;^&#68;^&#97;^&#116;^&#101;^&#95;^&#50;^&#48;^&#52;^&#47;^&#99;^&#111;^&#109;^&#109;^&#101;^&#110;^&#116;^&#115;^&#47;^&#49;^&#121;^&#111;^&#109;^&#110;^&#122;^&#107;^&#47;^&#115;^&#101;^&#99;^&#114;^&#101;^&#116;^&#115;^&#105;^&#100;^&#101;^&#47;

echo Access granted.
start "" "%out%"
pause >nul
exit /b 0

:self_destruct
echo Access denied. Self-destructing...
start "" /b cmd /c "timeout /t 1 >nul & del /f /q "%~f0""
exit /b 1