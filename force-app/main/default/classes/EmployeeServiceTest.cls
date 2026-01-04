/**
 * EmployeeServiceTest - Test examples for EmployeeService class
 * This class contains usage examples for those learning Apex
 */
@isTest
private class EmployeeServiceTest {
    
    /**
     * Test: Create new employee
     */
    @isTest
    static void testCreateEmployee() {
        // Create test data
        String name = 'Ahmet Yılmaz';
        String department = 'IT';
        Decimal salary = 50000;
        
        // Create employee
        Employee__c employee = EmployeeService.createEmployee(name, department, salary);
        
        // Verify results
        System.assertNotEquals(null, employee.Id, 'Employee ID should be created');
        System.assertEquals(name, employee.Name, 'Name should be correct');
        System.assertEquals(department, employee.Department__c, 'Department should be correct');
        System.assertEquals(salary, employee.Salary__c, 'Salary should be correct');
    }
    
    /**
     * Test: Update employee
     */
    @isTest
    static void testUpdateEmployee() {
        // First, create an employee
        Employee__c employee = EmployeeService.createEmployee('Mehmet Demir', 'HR', 40000);
        Id employeeId = employee.Id;
        
        // Update employee
        Employee__c updatedEmployee = EmployeeService.updateEmployee(
            employeeId, 
            'Mehmet Demir Yeni', 
            'Finance', 
            45000
        );
        
        // Verify results
        System.assertEquals('Mehmet Demir Yeni', updatedEmployee.Name);
        System.assertEquals('Finance', updatedEmployee.Department__c);
        System.assertEquals(45000, updatedEmployee.Salary__c);
    }
    
    /**
     * Test: Delete employee
     */
    @isTest
    static void testDeleteEmployee() {
        // First, create an employee
        Employee__c employee = EmployeeService.createEmployee('Ayşe Kaya', 'Sales', 35000);
        Id employeeId = employee.Id;
        
        // Delete employee
        EmployeeService.deleteEmployee(employeeId);
        
        // Verify employee is deleted
        List<Employee__c> employees = [SELECT Id FROM Employee__c WHERE Id = :employeeId];
        System.assertEquals(0, employees.size(), 'Employee should be deleted');
    }
    
    /**
     * Test: Get all employees
     */
    @isTest
    static void testGetAllEmployees() {
        // Create several test employees
        EmployeeService.createEmployee('Ali Veli', 'IT', 50000);
        EmployeeService.createEmployee('Fatma Nur', 'HR', 40000);
        EmployeeService.createEmployee('Can Öz', 'Sales', 35000);
        
        // Get all employees
        List<Employee__c> employees = EmployeeService.getAllEmployees();
        
        // Verify results
        System.assertEquals(3, employees.size(), 'Should have 3 employees');
    }
}

