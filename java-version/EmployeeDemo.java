/**
 * EmployeeDemo - Terminal-based demo for Employee Management
 * This demonstrates all CRUD operations and queries
 * Run with: java EmployeeDemo
 */
import java.util.*;

public class EmployeeDemo {
    
    public static void main(String[] args) {
        System.out.println("╔═══════════════════════════════════════════════════════╗");
        System.out.println("║     Employee Management System - Terminal Demo      ║");
        System.out.println("║     (Apex-like syntax in Java for learning)        ║");
        System.out.println("╚═══════════════════════════════════════════════════════╝\n");
        
        // Create some employees
        System.out.println("=== 1. Creating Employees ===");
        Employee emp1 = Employee.createEmployee("Ahmet Yılmaz", "IT", 50000.0);
        Employee emp2 = Employee.createEmployee("Mehmet Demir", "IT", 55000.0);
        Employee emp3 = Employee.createEmployee("Ayşe Kaya", "HR", 40000.0);
        Employee emp4 = Employee.createEmployee("Fatma Nur", "Sales", 35000.0);
        Employee emp5 = Employee.createEmployee("Can Öz", "IT", 60000.0);
        
        System.out.println("\n=== 2. Display All Employees ===");
        Employee.displayAll();
        
        // Filter by department
        System.out.println("\n=== 3. Filter by Department (IT) ===");
        List<Employee> itEmployees = Employee.getEmployeesByDepartment("IT");
        System.out.println("IT Department has " + itEmployees.size() + " employees:");
        for (Employee emp : itEmployees) {
            System.out.println("  - " + emp.getName() + " (Salary: " + emp.getSalary() + ")");
        }
        
        // Calculate average salary
        System.out.println("\n=== 4. Calculate Average Salary ===");
        Double avgSalary = Employee.calculateAverageSalary();
        System.out.println("General Average Salary: " + 
            (avgSalary != null ? String.format("%.2f", avgSalary) : "N/A"));
        
        // Calculate average by department
        System.out.println("\n=== 5. Calculate Average Salary by Department ===");
        Double itAvg = Employee.calculateAverageSalaryByDepartment("IT");
        Double hrAvg = Employee.calculateAverageSalaryByDepartment("HR");
        System.out.println("IT Department Average: " + 
            (itAvg != null ? String.format("%.2f", itAvg) : "N/A"));
        System.out.println("HR Department Average: " + 
            (hrAvg != null ? String.format("%.2f", hrAvg) : "N/A"));
        
        // Get all departments
        System.out.println("\n=== 6. List All Departments ===");
        List<String> departments = Employee.getAllDepartments();
        System.out.println("Departments: " + String.join(", ", departments));
        
        // Employee count by department
        System.out.println("\n=== 7. Employee Count by Department ===");
        Map<String, Integer> counts = Employee.getEmployeeCountByDepartment();
        for (Map.Entry<String, Integer> entry : counts.entrySet()) {
            System.out.println("  " + entry.getKey() + ": " + entry.getValue() + " employees");
        }
        
        // Update employee
        System.out.println("\n=== 8. Update Employee ===");
        Employee.updateEmployee(emp1.getId(), "Ahmet Yılmaz Updated", "Finance", 52000.0);
        
        // Display updated employee
        System.out.println("\n=== 9. Display Updated Employee ===");
        Employee updated = Employee.getEmployeeById(emp1.getId());
        if (updated != null) {
            updated.display();
        }
        
        // Delete employee
        System.out.println("\n=== 10. Delete Employee ===");
        Employee.deleteEmployee(emp4.getId());
        
        // Final display
        System.out.println("\n=== 11. Final Employee List ===");
        Employee.displayAll();
        
        System.out.println("\n╔═══════════════════════════════════════════════════════╗");
        System.out.println("║                    Demo Completed!                    ║");
        System.out.println("╚═══════════════════════════════════════════════════════╝\n");
    }
}

