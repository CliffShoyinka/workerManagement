# Employee Management Application - Usage Examples

This project is a simple CRUD application for employee management using Salesforce Apex. It does not require SQL knowledge, only uses Apex and SOQL.

## Project Structure

- **Employee__c**: Custom object (fields: Name, Department__c, Salary__c)
- **EmployeeService**: CRUD operations (Create, Read, Update, Delete)
- **EmployeeController**: Filtering and statistics operations

## Usage Examples

### 1. Create Employee

```apex
// Create a new employee
Employee__c newEmployee = EmployeeService.createEmployee(
    'Ahmet Yılmaz',      // Name
    'IT',                // Department
    50000                // Salary
);

System.debug('Created employee ID: ' + newEmployee.Id);
```

### 2. Update Employee

```apex
// Update an existing employee
Employee__c updated = EmployeeService.updateEmployee(
    newEmployee.Id,      // Employee ID
    'Ahmet Yılmaz New', // New name (optional)
    'Finance',           // New department (optional)
    55000                // New salary (optional)
);
```

### 3. Delete Employee

```apex
// Delete an employee
EmployeeService.deleteEmployee(newEmployee.Id);
```

### 4. Get All Employees

```apex
// List all employees
List<Employee__c> allEmployees = EmployeeService.getAllEmployees();

for (Employee__c employee : allEmployees) {
    System.debug('Name: ' + employee.Name + 
                 ', Department: ' + employee.Department__c + 
                 ', Salary: ' + employee.Salary__c);
}
```

### 5. Filter by Department

```apex
// Get all employees in IT department
List<Employee__c> itEmployees = EmployeeController.getEmployeesByDepartment('IT');

System.debug('IT department has ' + itEmployees.size() + ' employees');
```

### 6. Calculate Average Salary

```apex
// Calculate average salary of all employees
Decimal generalAverage = EmployeeController.calculateAverageSalary();
System.debug('General average salary: ' + generalAverage);

// Calculate average salary of a specific department
Decimal itAverage = EmployeeController.calculateAverageSalaryByDepartment('IT');
System.debug('IT department average salary: ' + itAverage);
```

### 7. Department List

```apex
// List all departments
List<String> departments = EmployeeController.getAllDepartments();

for (String dept : departments) {
    System.debug('Department: ' + dept);
}
```

### 8. Employee Count by Department

```apex
// Get employee count for each department
Map<String, Integer> departmentCounts = EmployeeController.getEmployeeCountByDepartment();

for (String dept : departmentCounts.keySet()) {
    System.debug(dept + ' department has ' + departmentCounts.get(dept) + ' employees');
}
```

## Testing in Developer Console

1. Open **Developer Console** in Salesforce
2. Select **Debug > Open Execute Anonymous Window**
3. Paste the following example code and execute:

```apex
// Example: Create and list employees
Employee__c employee1 = EmployeeService.createEmployee('Mehmet Demir', 'IT', 50000);
Employee__c employee2 = EmployeeService.createEmployee('Ayşe Kaya', 'HR', 40000);
Employee__c employee3 = EmployeeService.createEmployee('Can Öz', 'IT', 55000);

// List all employees
List<Employee__c> allEmployees = EmployeeService.getAllEmployees();
System.debug('Total employee count: ' + allEmployees.size());

// Filter IT department
List<Employee__c> itEmployees = EmployeeController.getEmployeesByDepartment('IT');
System.debug('IT department has ' + itEmployees.size() + ' employees');

// Calculate average salary
Decimal average = EmployeeController.calculateAverageSalary();
System.debug('Average salary: ' + average);
```

## Important Notes

- This project does not use SQL, only Apex and SOQL (Salesforce Object Query Language)
- SOQL is similar to SQL but specific to Salesforce
- `insert`, `update`, `delete` commands are used directly in Apex
- Aggregate operations (AVG, COUNT, SUM, etc.) are performed using `AggregateResult`

