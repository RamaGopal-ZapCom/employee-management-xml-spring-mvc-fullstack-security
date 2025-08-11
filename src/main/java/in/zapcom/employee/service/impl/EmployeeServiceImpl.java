package in.zapcom.employee.service.impl;

import in.zapcom.employee.dao.EmployeeDao;
import in.zapcom.employee.model.Employee;
import in.zapcom.employee.model.resposne.EmployeeResponse;
import in.zapcom.employee.service.EmployeeService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    private final EmployeeDao employeeDao;
    private final BCryptPasswordEncoder passwordEncoder;

    public EmployeeServiceImpl(EmployeeDao employeeDao, BCryptPasswordEncoder passwordEncoder) {
        this.employeeDao = employeeDao;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public List<Employee> getAllEmployees() {
        return employeeDao.getAllEmployees();
    }

    @Override
    public EmployeeResponse createEmployee(Employee employee) {
        EmployeeResponse employeeResponse = employeeDao.createEmployee(employee);
        return employeeResponse;
    }

    @Override
    public Employee getEmployeeById(int id) {
        return employeeDao.getEmployeeById(id);
    }

    @Override
    public void updateEmployee(Employee employee) {
        employeeDao.updateEmployee(employee);
    }

    @Override
    public void deleteEmployee(int id) {
        employeeDao.deleteEmployee(id);
    }
    @Override
    public boolean validateUser(String username, String password) {
        return employeeDao.validateUser(username, password);
    }

// new
  /*  @Override
    public boolean validateUser(String username, String password) {
        return employeeDao.validateUser(username, password);
    }*/

    @Override
    public Optional<Employee> findByName(String username) {
        return employeeDao.findByName(username);
    }

    @Override
    public Optional<Employee> findByEmail(String email) {
        return employeeDao.findByEmail(email);
    }

    @Override
    public List<Employee> search(String q, int page, int size) {
        int offset = (page - 1) * size;
        return employeeDao.search(q, offset, size);
    }

    @Override
    public int countSearch(String q) {
        return employeeDao.countSearch(q);
    }

    @Override
    public List<Employee> findAllPaged(int page, int size) {
        int offset = (page - 1) * size;
        return employeeDao.findAllPaged(offset, size);
    }

    @Override
    public int countAll() {
        return employeeDao.countAll();
    }


    @Override
    public void updatePassword(int empId, String newPassword) {
        String enc = passwordEncoder.encode(newPassword);
        employeeDao.updatePassword(empId, enc);
    }

    @Override
    public void createResetToken(String email, String token) {
        Optional<Employee> opt = employeeDao.findByEmail(email);
        if (opt.isPresent()) {
            Employee e = opt.get();
            employeeDao.saveResetToken(e.getEmpId(), token, LocalDateTime.now().plusHours(1));
            // send email with token link (you'll add email sender)
        } else {
            // do nothing or throw custom exception if needed
        }
    }

    @Override
    public Optional<Employee> findByResetToken(String token) {
        return employeeDao.findByResetToken(token);
    }


    @Override
    public String getUserRole(String username) {
        return employeeDao.getUserRole(username);
    }

    @Override
    public Optional<Object> findByEmpId(int empId) {
        return Optional.empty();
    }

  /*  @Override
    public void saveResetToken(int empId, String o, LocalDateTime o1) {
        employeeDao.saveResetToken(empId,o,o);
    }*/


}