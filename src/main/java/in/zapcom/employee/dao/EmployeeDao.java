package in.zapcom.employee.dao;

import in.zapcom.employee.model.Employee;
import in.zapcom.employee.model.resposne.EmployeeResponse;

import java.util.List;
import java.util.Optional;

public interface EmployeeDao {
    List<Employee> getAllEmployees();
    EmployeeResponse createEmployee(Employee employee);
    Employee getEmployeeById(int id);
    void updateEmployee(Employee employee);
    void deleteEmployee(int id);

    // auth
    boolean validateUser(String username, String password);



    // new:
    Optional<Employee> findByName(String username);
    Optional<Employee> findByEmail(String email);
    Optional<Employee> findById(int id);
    List<Employee> search(String nameOrRoleOrProject, int offset, int limit); // pagination + search
    int countSearch(String nameOrRoleOrProject);
    List<Employee> findAllPaged(int offset, int limit);
    int countAll();
    void updatePassword(int empId, String encodedPassword);
    void saveResetToken(int empId, String token, java.time.LocalDateTime expiry);
    Optional<Employee> findByResetToken(String token);


    String getUserRole(String username);
}