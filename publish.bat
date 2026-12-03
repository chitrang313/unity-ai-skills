@echo off
setlocal enabledelayedexpansion

echo ============================================
echo   Unity AI Skills - Publish from development
echo ============================================
echo.

for /f "delims=" %%b in ('git rev-parse --abbrev-ref HEAD 2^>nul') do set "CURRENT_BRANCH=%%b"
if "%CURRENT_BRANCH%"=="" (
    echo [ERROR] Not a git repository.
    pause
    exit /b 1
)

if /i not "%CURRENT_BRANCH%"=="development" (
    echo Switching from "%CURRENT_BRANCH%" to "development"...
    git checkout development
    if errorlevel 1 (
        echo [ERROR] Failed to switch to development branch.
        pause
        exit /b 1
    )
)

echo Checking working tree status...
git status -s
echo.

set "HAS_CHANGES="
for /f "delims=" %%i in ('git status --porcelain') do set "HAS_CHANGES=1"

if not defined HAS_CHANGES (
    echo No uncommitted changes found.
    echo Pushing any unpushed commits on development...
    git push -u origin development
    if errorlevel 1 (
        echo [ERROR] git push failed.
        pause
        exit /b 1
    )
    goto :done
)

set "COMMIT_MSG=%~1"
if "%COMMIT_MSG%"=="" (
    set /p "COMMIT_MSG=Enter commit message (or press Enter for default): "
)
if "%COMMIT_MSG%"=="" (
    set "COMMIT_MSG=Update Unity AI skills"
)

echo.
echo Staging all changes...
git add -A
if errorlevel 1 (
    echo [ERROR] git add failed.
    pause
    exit /b 1
)

echo Committing with message: "%COMMIT_MSG%"
git commit -m "%COMMIT_MSG%"
if errorlevel 1 (
    echo [ERROR] git commit failed.
    pause
    exit /b 1
)

echo Pushing to origin/development...
git push -u origin development
if errorlevel 1 (
    echo [ERROR] git push failed.
    pause
    exit /b 1
)

:done
echo.
echo ============================================
echo   Pushed to development!
echo   GitHub Actions will now:
echo     1. Validate all skills
echo     2. Merge development -^> main
echo     3. Increment version tag (+0.0.1) ^& create Release
echo   Once complete, users running "npx skills update"
echo   will receive the updated skills.
echo ============================================
echo.
pause
