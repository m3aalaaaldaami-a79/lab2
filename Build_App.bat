@echo off
chcp 65001 > nul
title بناء تطبيق مختبر الاسرة (.EXE)
echo ===================================================
echo   استوديو HTML إلى EXE - جاري تجهيز التطبيق...
echo ===================================================
echo.
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [خطأ] لم يتم العثور على Node.js! يرجى تثبيته من nodejs.org
    pause
    exit /b
)
echo [1/2] جاري تثبيت الاعتماديات...
call npm install
echo.
echo [2/2] جاري تجميع وبناء ملف الـ EXE...
call npm run build
echo.
echo ===================================================
echo   تم البناء بنجاح! تجد ملف الـ EXE داخل مجلد dist
echo ===================================================
explorer dist
pause
