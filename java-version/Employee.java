/**
 * Employee - Simple Employee class for terminal testing
 * This is a Java version that mimics Apex syntax for learning purposes
 */
import java.util.*;

public class Employee {
    private String id;
    private String name;
    private String department;
    private Double salary;
    
    // Static storage to simulate database (in-memory)
    private static Map<String, Employee> employeeDatabase = new HashMap<>();
    private static int idCounter = 1;
    
    // Constructor
    public Employee(String name, String department, Double salary) {
        this.id = "EMP" + idCounter++;
        this.name = name;
        this.department = department;
        this.salary = salary;
    }
    
    // Getters
    public String getId() { return id; }
    public String getName() { return name; }
    public String getDepartment() { return department; }
    public Double getSalary() { return salary; }
    
    // Setters
    public void setName(String name) { this.name = name; }
    public void setDepartment(String department) { this.department = department; }
    public void setSalary(Double salary) { this.salary = salary; }
    
    // Save to "database" (in-memory)
    public void save() {
        employeeDatabase.put(this.id, this);
    }
    
    // Static methods to simulate Apex EmployeeService
    public static Employee createEmployee(String name, String department, Double salary) {
        Employee newEmployee = new Employee(name, department, salary);
        newEmployee.save();
        System.out.println("✓ Employee created: " + newEmployee.getId() + " - " + name);
        return newEmployee;
    }
    
    public static Employee updateEmployee(String employeeId, String name, String department, Double salary) {
        Employee employee = employeeDatabase.get(employeeId);
        if (employee == null) {
            System.out.println("✗ Employee not found: " + employeeId);
            return null;
        }
        
        if (name != null) employee.setName(name);
        if (department != null) employee.setDepartment(department);
        if (salary != null) employee.setSalary(salary);
        
        employee.save();
        System.out.println("✓ Employee updated: " + employeeId);
        return employee;
    }
    
    public static void deleteEmployee(String employeeId) {
        Employee employee = employeeDatabase.remove(employeeId);
        if (employee != null) {
            System.out.println("✓ Employee deleted: " + employeeId);
        } else {
            System.out.println("✗ Employee not found: " + employeeId);
        }
    }
    
    public static List<Employee> getAllEmployees() {
        List<Employee> employees = new ArrayList<>(employeeDatabase.values());
        employees.sort((a, b) -> a.getName().compareTo(b.getName()));
        return employees;
    }
    
    public static Employee getEmployeeById(String employeeId) {
        return employeeDatabase.get(employeeId);
    }
    
    // Static methods to simulate Apex EmployeeController
    public static List<Employee> getEmployeesByDepartment(String department) {
        List<Employee> result = new ArrayList<>();
        for (Employee emp : employeeDatabase.values()) {
            if (department.equals(emp.getDepartment())) {
                result.add(emp);
            }
        }
        result.sort((a, b) -> a.getName().compareTo(b.getName()));
        return result;
    }
    
    public static Double calculateAverageSalary() {
        if (employeeDatabase.isEmpty()) {
            return null;
        }
        
        double total = 0;
        int count = 0;
        for (Employee emp : employeeDatabase.values()) {
            if (emp.getSalary() != null) {
                total += emp.getSalary();
                count++;
            }
        }
        
        return count > 0 ? total / count : null;
    }
    
    public static Double calculateAverageSalaryByDepartment(String department) {
        List<Employee> deptEmployees = getEmployeesByDepartment(department);
        if (deptEmployees.isEmpty()) {
            return null;
        }
        
        double total = 0;
        int count = 0;
        for (Employee emp : deptEmployees) {
            if (emp.getSalary() != null) {
                total += emp.getSalary();
                count++;
            }
        }
        
        return count > 0 ? total / count : null;
    }
    
    public static List<String> getAllDepartments() {
        Set<String> departments = new HashSet<>();
        for (Employee emp : employeeDatabase.values()) {
            if (emp.getDepartment() != null) {
                departments.add(emp.getDepartment());
            }
        }
        List<String> result = new ArrayList<>(departments);
        Collections.sort(result);
        return result;
    }
    
    public static Map<String, Integer> getEmployeeCountByDepartment() {
        Map<String, Integer> counts = new HashMap<>();
        for (Employee emp : employeeDatabase.values()) {
            String dept = emp.getDepartment();
            if (dept != null) {
                counts.put(dept, counts.getOrDefault(dept, 0) + 1);
            }
        }
        return counts;
    }
    
    // Display methods
    public void display() {
        System.out.println("  ID: " + id);
        System.out.println("  Name: " + name);
        System.out.println("  Department: " + department);
        System.out.println("  Salary: " + (salary != null ? String.format("%.2f", salary) : "N/A"));
    }
    
    public static void displayAll() {
        List<Employee> employees = getAllEmployees();
        if (employees.isEmpty()) {
            System.out.println("No employees found.");
        } else {
            System.out.println("\n=== All Employees (" + employees.size() + ") ===");
            for (Employee emp : employees) {
                emp.display();
                System.out.println();
            }
        }
    }
}

