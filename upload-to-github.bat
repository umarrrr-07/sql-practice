@echo off
cd /d "%~dp0"
git add .
git commit -m "SQL update %date% %time%"
git pull --no-rebase --no-edit origin main
git push origin main
pause