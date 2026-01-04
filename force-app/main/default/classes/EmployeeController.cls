/**
 * EmployeeController - Employee filtering and statistics operations
 * This class performs filtering by department and salary average calculation operations
 */
public with sharing class EmployeeController {
    
    /**
     * Retrieves all employees in a specific department
     * @param department Department name
     * @return Employee__c records in the specified department
     */
    public static List<Employee__c> getEmployeesByDepartment(String department) {
        // Filter by department using SOQL query
        return [SELECT Id, Name, Department__c, Salary__c 
                FROM Employee__c 
                WHERE Department__c = :department 
                ORDER BY Name];
    }
    
    /**
     * Calculates the average salary of all employees
     * @return Average salary (Decimal)
     */
    public static Decimal calculateAverageSalary() {
        // Calculate average directly from database using AggregateResult
        AggregateResult result = [SELECT AVG(Salary__c) averageSalary 
                                  FROM Employee__c 
                                  WHERE Salary__c != null];
        
        // Convert result to Decimal
        Decimal avgSalary = (Decimal)result.get('averageSalary');
        
        // Return null if no records exist
        return avgSalary;
    }
    
    /**
     * Calculates the average salary of employees in a specific department
     * @param department Department name
     * @return Average salary in that department (Decimal)
     */
    public static Decimal calculateAverageSalaryByDepartment(String department) {
        // Calculate average by department using AggregateResult
        AggregateResult result = [SELECT AVG(Salary__c) averageSalary 
                                  FROM Employee__c 
                                  WHERE Department__c = :department 
                                  AND Salary__c != null];
        
        Decimal avgSalary = (Decimal)result.get('averageSalary');
        
        return avgSalary;
    }
    
    /**
     * Retrieves the list of departments (without duplicates)
     * @return List of department names
     */
    public static List<String> getAllDepartments() {
        // Get distinct departments using SOQL
        List<AggregateResult> results = [SELECT Department__c 
                                         FROM Employee__c 
                                         WHERE Department__c != null 
                                         GROUP BY Department__c 
                                         ORDER BY Department__c];
        
        // Convert results to String list
        List<String> departments = new List<String>();
        for (AggregateResult ar : results) {
            departments.add((String)ar.get('Department__c'));
        }
        
        return departments;
    }
    
    /**
     * Retrieves employee count by department
     * @return Map containing department name and employee count
     */
    public static Map<String, Integer> getEmployeeCountByDepartment() {
        // Count by department using AggregateResult
        List<AggregateResult> results = [SELECT Department__c, COUNT(Id) employeeCount 
                                         FROM Employee__c 
                                         WHERE Department__c != null 
                                         GROUP BY Department__c];
        
        // Convert results to Map
        Map<String, Integer> departmentCounts = new Map<String, Integer>();
        for (AggregateResult ar : results) {
            String dept = (String)ar.get('Department__c');
            Integer count = (Integer)ar.get('employeeCount');
            departmentCounts.put(dept, count);
        }
        
        return departmentCounts;
    }
}

