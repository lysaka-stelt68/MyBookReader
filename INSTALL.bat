@echo off
chcp 65001 >nul
echo ========================================
echo   Book Reader - Инсталация
echo ========================================
echo.

REM Проверка дали Node.js е инсталиран
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Node.js не е намерен!
    echo.
    echo Моля, първо инсталирайте Node.js от:
    echo https://nodejs.org/
    echo.
    pause
    exit /b 1
)

echo ✓ Node.js е намерен
echo.

REM Проверка на версията
echo Проверка на версията на Node.js...
node --version
echo.

echo Инсталиране на зависимости...
call npm install
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Грешка при инсталацията!
    pause
    exit /b 1
)

echo.
echo ✓ Инсталацията завърши успешно!
echo.
echo ========================================
echo   Изберете действие:
echo ========================================
echo.
echo 1. Стартиране (Пълна версия - TXT/MD/PDF/EPUB/DOCX)
echo 2. Стартиране (Опростена версия - само TXT/MD)
echo 3. Build на инсталатор (Setup.exe)
echo 4. Build на Portable версия
echo 5. Изход
echo.
set /p choice="Вашият избор (1-5): "

if "%choice%"=="1" (
    echo.
    echo Стартиране на пълната версия...
    echo ВАЖНО: Изчакайте 5-10 секунди преди зареждане на PDF/EPUB/DOCX!
    call npm start
) else if "%choice%"=="2" (
    echo.
    echo Превключване към опростена версия...
    powershell -Command "(Get-Content main.js) -replace 'mainWindow.loadFile\(''index.html''\);', 'mainWindow.loadFile(''index-simple.html'');' | Set-Content main.js"
    echo Стартиране на опростената версия (само TXT/MD)...
    call npm start
    echo Връщане към пълна версия...
    powershell -Command "(Get-Content main.js) -replace 'mainWindow.loadFile\(''index-simple.html''\);', 'mainWindow.loadFile(''index.html'');' | Set-Content main.js"
) else if "%choice%"=="3" (
    echo.
    echo Създаване на инсталатор...
    call npm run build
    echo.
    echo ✓ Готово! Проверете папка 'dist'
    pause
) else if "%choice%"=="3" (
    echo.
    echo Създаване на инсталатор...
    call npm run build
    echo.
    echo ✓ Готово! Проверете папка 'dist'
    pause
) else if "%choice%"=="4" (
    echo.
    echo Създаване на Portable версия...
    call npm run build-portable
    echo.
    echo ✓ Готово! Проверете папка 'dist'
    pause
) else if "%choice%"=="5" (
    echo Довиждане!
    exit /b 0
) else (
    echo Невалиден избор!
    pause
)
