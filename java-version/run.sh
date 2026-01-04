#!/bin/bash

echo "========================================"
echo "Employee Management - Terminal Demo"
echo "========================================"
echo ""

echo "[1/3] Compiling Java files..."
javac *.java
if [ $? -ne 0 ]; then
    echo "ERROR: Compilation failed!"
    echo "Make sure Java JDK is installed."
    exit 1
fi

echo "[2/3] Compilation successful!"
echo ""
echo "[3/3] Running demo..."
echo ""
java EmployeeDemo

echo ""
echo "========================================"
echo "Demo completed!"
echo "========================================"

