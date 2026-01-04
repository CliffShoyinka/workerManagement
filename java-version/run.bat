@echo off
echo ========================================
echo Employee Management - Terminal Demo
echo ========================================
echo.

echo [1/3] Compiling Java files...
javac *.java
if %errorlevel% neq 0 (
    echo ERROR: Compilation failed!
    echo Make sure Java JDK is installed.
    pause
    exit /b 1
)

echo [2/3] Compilation successful!
echo.
echo [3/3] Running demo...
echo.
java EmployeeDemo

echo.
echo ========================================
echo Demo completed!
echo ========================================
pause

