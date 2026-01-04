/**
 * EmployeeService - CRUD operations for employee management
 * This class performs basic CRUD operations on the Employee__c custom object
 */
public with sharing class EmployeeService {
    
    /**
     * Creates a new employee
     * @param name Employee name
     * @param department Department
     * @param salary Salary
     * @return Created Employee__c record
     */
    public static Employee__c createEmployee(String name, String department, Decimal salary) {
        // Create new Employee__c record
        Employee__c newEmployee = new Employee__c(
            Name = name,
            Department__c = department,
            Salary__c = salary
        );
        
        // Save to database
        insert newEmployee;
        
        return newEmployee;
    }
    
    /**
     * Updates employee information
     * @param employeeId Id of the employee to update
     * @param name New employee name (optional)
     * @param department New department (optional)
     * @param salary New salary (optional)
     * @return Updated Employee__c record
     */
    public static Employee__c updateEmployee(Id employeeId, String name, String department, Decimal salary) {
        // First, get the existing record
        Employee__c employee = [SELECT Id, Name, Department__c, Salary__c 
                                FROM Employee__c 
                                WHERE Id = :employeeId 
                                LIMIT 1];
        
        // Update only non-null values
        if (name != null) {
            employee.Name = name;
        }
        if (department != null) {
            employee.Department__c = department;
        }
        if (salary != null) {
            employee.Salary__c = salary;
        }
        
        // Save to database
        update employee;
        
        return employee;
    }
    
    /**
     * Deletes an employee
     * @param employeeId Id of the employee to delete
     */
    public static void deleteEmployee(Id employeeId) {
        // Get the record to delete
        Employee__c employee = [SELECT Id FROM Employee__c WHERE Id = :employeeId LIMIT 1];
        
        // Delete the record
        delete employee;
    }
    
    /**
     * Retrieves all employees
     * @return All Employee__c records
     */
    public static List<Employee__c> getAllEmployees() {
        return [SELECT Id, Name, Department__c, Salary__c 
                FROM Employee__c 
                ORDER BY Name];
    }
    
    /**
     * Retrieves an employee by ID
     * @param employeeId Employee Id
     * @return Employee__c record
     */
    public static Employee__c getEmployeeById(Id employeeId) {
        return [SELECT Id, Name, Department__c, Salary__c 
                FROM Employee__c 
                WHERE Id = :employeeId 
                LIMIT 1];
    }
}

