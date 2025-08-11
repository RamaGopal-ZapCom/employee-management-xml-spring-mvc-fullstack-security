package in.zapcom.employee.dao.impl;

import in.zapcom.employee.dao.EmployeeDao;
import in.zapcom.employee.exception.DuplicateUserException;
import in.zapcom.employee.exception.UserNotFoundException;
import in.zapcom.employee.model.Employee;
import in.zapcom.employee.model.resposne.EmployeeResponse;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public class EmployeeDaoImpl implements EmployeeDao {

    private final JdbcTemplate jdbcTemplate;


    private final BCryptPasswordEncoder passwordEncoder;

    public EmployeeDaoImpl(JdbcTemplate jdbcTemplate, BCryptPasswordEncoder passwordEncoder) {
        this.jdbcTemplate = jdbcTemplate;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public List<Employee> getAllEmployees() {
        String sql = "SELECT * FROM mvc_security.employee";
        return jdbcTemplate.query(sql, (rs, rowNum) -> new Employee(
                rs.getInt("emp_id"),
            rs.getString("emp_name"),
            rs.getString("role")
        ));
    }

   /* @Override
    public EmployeeResponse createEmployee(Employee employee) {
        String sql = "INSERT INTO mvc_security.employee (emp_name, emp_salary, emp_password, emp_gender, emp_projects, emp_languages, emp_clients, emp_address) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        String langs = String.join(",", employee.getEmpLanaguages());
        String clients = String.join(",", employee.getEmpClients());

        // 🔐 Encrypt password using BCrypt
        String encodedPassword = passwordEncoder.encode(employee.getEmpPassword());

        int result = jdbcTemplate.update(sql,
                employee.getEmpName(),
                employee.getEmpSalary(),
                encodedPassword, // store the encrypted password
                employee.getEmpGender(),
                employee.getEmpProjects(),
                langs,
                clients,
                employee.getEmpAddress()
        );

        if (result > 0) {
            return new EmployeeResponse("Employee Registered Successfully");
        } else {
            return new EmployeeResponse("Error in Employee Registration");
        }
    }

*/


    @Override
    public EmployeeResponse createEmployee(Employee employee) {
        //  Check if username already exists
        String checkSql = "SELECT COUNT(*) FROM mvc_security.employee WHERE emp_name = ?";
        Integer count = jdbcTemplate.queryForObject(checkSql, new Object[]{employee.getEmpName()}, Integer.class);

        if (count != null && count > 0) {
            throw new DuplicateUserException("Username already exists");
        }

        //  Prepare languages & clients as CSV strings
        String langs = String.join(",", employee.getEmpLanaguages());
        String clients = String.join(",", employee.getEmpClients());

        // Encrypt password
        String encodedPassword = passwordEncoder.encode(employee.getEmpPassword());

        // Insert new record
        String sql = "INSERT INTO mvc_security.employee (emp_name, emp_email, emp_salary, emp_password, emp_gender, emp_projects, emp_languages, emp_clients, emp_address, role) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        int result = jdbcTemplate.update(sql,
                employee.getEmpName(),
                employee.getEmpEmail(),
                employee.getEmpSalary(),
                encodedPassword,
                employee.getEmpGender(),
                employee.getEmpProjects(),
                langs,
                clients,
                employee.getEmpAddress(),
                employee.getRole()
        );

        // Return response
        if (result > 0) {
            return new EmployeeResponse("Employee Registered Successfully");
        } else {
            return new EmployeeResponse("Error in Employee Registration");
        }
    }

    @Override
    public Employee getEmployeeById(int id) {
        String sql = "SELECT * FROM mvc_security.employee WHERE emp_id=?";
        return jdbcTemplate.queryForObject(sql, new Object[]{id}, (rs, rowNum) -> new Employee(
                rs.getInt("emp_id"),
                rs.getString("emp_name"),
                rs.getString("role")
        ));
    }

    @Override
    public void deleteEmployee(int id) {
        String sql = "DELETE FROM mvc_security.employee WHERE emp_id=?";
        jdbcTemplate.update(sql, id);
    }


    @Override
    public void updateEmployee(Employee employee) {

        String sql = "UPDATE mvc_security.employee SET emp_name=?, emp_salary=?, emp_password=?, emp_gender=?, emp_projects=?, emp_languages=?, emp_clients=?, emp_address=? WHERE emp_id=?";

        String langs = String.join(",", employee.getEmpLanaguages());
        String clients = String.join(",", employee.getEmpClients());

        jdbcTemplate.update(sql,
                employee.getEmpName(),
                employee.getEmpSalary(),
                employee.getEmpPassword(),
                employee.getEmpGender(),
                employee.getEmpProjects(),
                langs,
                clients,
                employee.getEmpAddress(),
                employee.getEmpId()
        );
    }

    @Override
    public boolean validateUser(String username, String password) {
        String sql = "SELECT emp_password FROM employee WHERE emp_name = ?";
        try {
            String storedPassword = jdbcTemplate.queryForObject(sql, new Object[]{username}, String.class);
            if (storedPassword != null) {
                // If passwords are stored as BCrypt hashes
                return new BCryptPasswordEncoder().matches(password, storedPassword);
            }
            return false;
        } catch (EmptyResultDataAccessException e) {
            // No user found with the given username
            return false;
        }
    }



    //new

    @Override
    public Optional<Employee> findByName(String username) {
        String sql = "SELECT * FROM mvc_security.employee WHERE emp_name = ? LIMIT 1";
        try {
            Employee e = jdbcTemplate.queryForObject(sql, (rs, rowNum) -> mapRow(rs, rowNum), username);
            return Optional.ofNullable(e);
        } catch (EmptyResultDataAccessException ex) {
            return Optional.empty();
        }
    }

    @Override
    public Optional<Employee> findByEmail(String email) {
        String sql = "SELECT * FROM mvc_security.employee WHERE emp_email = ? LIMIT 1";
        try {
            Employee e = jdbcTemplate.queryForObject(sql, (rs, rowNum) -> mapRow(rs, rowNum), email);
            return Optional.ofNullable(e);
        } catch (EmptyResultDataAccessException ex) {
            return Optional.empty();
        }
    }

    @Override
    public Optional<Employee> findById(int id) {
        return Optional.empty();
    }

/*    @Override
    public boolean validateUser(String username, String password) {
        String sql = "SELECT emp_password FROM mvc_security.employee WHERE emp_name = ? LIMIT 1";
        try {
            String storedPassword = jdbcTemplate.queryForObject(sql, new Object[]{username}, String.class);
            return passwordEncoder.matches(password, storedPassword);
        } catch (EmptyResultDataAccessException ex) {
            return false;
        }
    }*/

    @Override
    public List<Employee> search(String nameOrRoleOrProject, int offset, int limit) {
        String wildcard = "%" + (nameOrRoleOrProject == null ? "" : nameOrRoleOrProject) + "%";
        String sql = "SELECT * FROM mvc_security.employee WHERE emp_name LIKE ? OR role LIKE ? OR emp_projects LIKE ? LIMIT ? OFFSET ?";
        return jdbcTemplate.query(sql, (rs, rowNum) -> mapRow(rs, rowNum), wildcard, wildcard, wildcard, limit, offset);
    }

    @Override
    public int countSearch(String nameOrRoleOrProject) {
        String wildcard = "%" + (nameOrRoleOrProject == null ? "" : nameOrRoleOrProject) + "%";
        String sql = "SELECT COUNT(*) FROM mvc_security.employee WHERE emp_name LIKE ? OR role LIKE ? OR emp_projects LIKE ?";
        return jdbcTemplate.queryForObject(sql, Integer.class, wildcard, wildcard, wildcard);
    }

    @Override
    public List<Employee> findAllPaged(int offset, int limit) {
        String sql = "SELECT * FROM mvc_security.employee LIMIT ? OFFSET ?";
        return jdbcTemplate.query(sql, (rs, rowNum) -> mapRow(rs, rowNum), limit, offset);
    }

    @Override
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM mvc_security.employee";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    @Override
    public void updatePassword(int empId, String encodedPassword) {
        String sql = "UPDATE mvc_security.employee SET emp_password = ? WHERE emp_id = ?";
        jdbcTemplate.update(sql, encodedPassword, empId);
    }

    @Override
    public void saveResetToken(int empId, String token, LocalDateTime expiry) {
        String sql = "UPDATE mvc_security.employee SET reset_token = ?, reset_token_expiry = ? WHERE emp_id = ?";
        jdbcTemplate.update(sql, token, java.sql.Timestamp.valueOf(expiry), empId);
    }

    @Override
    public Optional<Employee> findByResetToken(String token) {
        String sql = "SELECT * FROM mvc_security.employee WHERE reset_token = ? LIMIT 1";
        try {
            Employee e = jdbcTemplate.queryForObject(sql, (rs, rowNum) -> mapRow(rs, rowNum), token);
            return Optional.ofNullable(e);
        } catch (EmptyResultDataAccessException ex) {
            return Optional.empty();
        }
    }

    @Override
    public String getUserRole(String username) {
        String sql = "SELECT emp_role FROM employee WHERE emp_name = ?";
        try {
            return jdbcTemplate.queryForObject(sql, new Object[]{username}, String.class);
        } catch (EmptyResultDataAccessException e) {
            throw new UserNotFoundException("User '" + username + "' not found in the system.");
        }
    }

    // Row mapper helper
    private Employee mapRow(ResultSet rs, int rowNum) throws SQLException {
        Employee e = new Employee();
        e.setEmpId(rs.getInt("emp_id"));
        e.setEmpName(rs.getString("emp_name"));
        e.setEmpEmail(rs.getString("emp_email"));
        e.setEmpSalary(rs.getString("emp_salary"));
        e.setEmpGender(rs.getString("emp_gender"));
        e.setEmpProjects(rs.getString("emp_projects"));
        e.setEmpAddress(rs.getString("emp_address"));
        e.setRole(rs.getString("role"));
        // languages and clients may be stored CSV — parse if needed
        return e;
    }



  /*  public void saveResetToken(int empId, String token, LocalDateTime expiry) {
        String sql = "UPDATE mvc_security.employee SET reset_token = ?, reset_token_expiry = ? WHERE emp_id = ?";
        jdbcTemplate.update(sql, token, expiry != null ? java.sql.Timestamp.valueOf(expiry) : null, empId);
    }*/



}