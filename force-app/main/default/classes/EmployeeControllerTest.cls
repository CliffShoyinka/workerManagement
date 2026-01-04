/**
 * EmployeeControllerTest - Test examples for EmployeeController class
 * This class contains usage examples for filtering and statistics operations
 */
@isTest
private class EmployeeControllerTest {
    
    /**
     * Test: Filter by department
     */
    @isTest
    static void testGetEmployeesByDepartment() {
        // Create test data
        EmployeeService.createEmployee('Ahmet Yılmaz', 'IT', 50000);
        EmployeeService.createEmployee('Mehmet Demir', 'IT', 55000);
        EmployeeService.createEmployee('Ayşe Kaya', 'HR', 40000);
        
        // Get employees in IT department
        List<Employee__c> itEmployees = EmployeeController.getEmployeesByDepartment('IT');
        
        // Verify results
        System.assertEquals(2, itEmployees.size(), 'IT department should have 2 employees');
        for (Employee__c emp : itEmployees) {
            System.assertEquals('IT', emp.Department__c, 'All employees should be in IT department');
        }
    }
    
    /**
     * Test: Calculate average salary
     */
    @isTest
    static void testCalculateAverageSalary() {
        // Create test data (average: (50000 + 40000 + 30000) / 3 = 40000)
        EmployeeService.createEmployee('Ahmet Yılmaz', 'IT', 50000);
        EmployeeService.createEmployee('Mehmet Demir', 'HR', 40000);
        EmployeeService.createEmployee('Ayşe Kaya', 'Sales', 30000);
        
        // Calculate average salary
        Decimal avgSalary = EmployeeController.calculateAverageSalary();
        
        // Verify results
        System.assertNotEquals(null, avgSalary, 'Average salary should be calculated');
        System.assertEquals(40000, avgSalary, 'Average salary should be 40000');
    }
    
    /**
     * Test: Calculate average salary by department
     */
    @isTest
    static void testCalculateAverageSalaryByDepartment() {
        // Create test data
        EmployeeService.createEmployee('Ahmet Yılmaz', 'IT', 50000);
        EmployeeService.createEmployee('Mehmet Demir', 'IT', 60000);
        EmployeeService.createEmployee('Ayşe Kaya', 'HR', 40000);
        
        // Calculate IT department average salary
        Decimal itAvgSalary = EmployeeController.calculateAverageSalaryByDepartment('IT');
        
        // Verify results (average: (50000 + 60000) / 2 = 55000)
        System.assertEquals(55000, itAvgSalary, 'IT department average salary should be 55000');
    }
    
    /**
     * Test: Get all departments
     */
    @isTest
    static void testGetAllDepartments() {
        // Create test data
        EmployeeService.createEmployee('Ahmet Yılmaz', 'IT', 50000);
        EmployeeService.createEmployee('Mehmet Demir', 'HR', 40000);
        EmployeeService.createEmployee('Ayşe Kaya', 'Sales', 35000);
        
        // Get all departments
        List<String> departments = EmployeeController.getAllDepartments();
        
        // Verify results
        System.assertEquals(3, departments.size(), 'Should have 3 departments');
        System.assert(departments.contains('IT'), 'IT department should be in the list');
        System.assert(departments.contains('HR'), 'HR department should be in the list');
        System.assert(departments.contains('Sales'), 'Sales department should be in the list');
    }
}

