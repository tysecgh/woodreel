@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul

set "LIST_FILE=list.txt"

if not exist "%LIST_FILE%" (
    echo [エラー] %LIST_FILE% が見つかりません。
    pause
    exit /b 1
)

set /a idx=0

for /f "usebackq delims=" %%L in ("%LIST_FILE%") do (
    set "line=%%L"
    if not "!line!"=="" (
        set /a idx+=1
        REM 3桁ゼロ埋めにする場合は下の3行を有効化してください（1 -> 001）
        set "num=00!idx!"
        set "num=!num:~-3!"

        if exist "!line!" (
            ren "!line!" "!num!0_!line!"
            if !errorlevel! equ 0 (
                echo [OK] "!line!" -^> "!num!0_!line!"
            ) else (
                echo [失敗] "!line!" のリネームに失敗しました。
            )
        ) else (
            echo [スキップ] ファイルが見つかりません: "!line!"
        )
    )
)

echo.
echo 処理が完了しました。
pause