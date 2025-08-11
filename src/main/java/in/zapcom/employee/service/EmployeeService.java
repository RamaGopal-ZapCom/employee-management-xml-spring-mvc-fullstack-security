package in.zapcom.employee.service;

import in.zapcom.employee.model.Employee;
import in.zapcom.employee.model.resposne.EmployeeResponse;

import java.util.List;
import java.util.Optional;

public interface EmployeeService {
    List<Employee> getAllEmployees();
    EmployeeResponse createEmployee(Employee employee);
    Employee getEmployeeById(int id);
    void updateEmployee(Employee employee);
    void deleteEmployee(int id);

    //auth
    boolean validateUser(String username, String password);


    // new:
    Optional<Employee> findByName(String username);
    Optional<Employee> findByEmail(String email);
    List<Employee> search(String q, int page, int size);
    int countSearch(String q);
    List<Employee> findAllPaged(int page, int size);
    void updatePassword(int empId, String newPassword);
    void createResetToken(String email, String token);
    Optional<Employee> findByResetToken(String token);
    int countAll();

    String getUserRole(String username);

    Optional<Object> findByEmpId(int empId);

   // void saveResetToken(int empId, Object o, Object o1);
}


