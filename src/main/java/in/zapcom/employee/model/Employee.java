package in.zapcom.employee.model;

import java.time.LocalDateTime;
import java.util.List;

public class Employee {
    private int empId;
    private String empName;
    private String empSalary;
    private String empPassword;
    private String empGender;
    private String empProjects;
    private List<String> empLanaguages;
    private List<String> empClients;
    private String empAddress;

    private String role;

    private String empEmail;

    private boolean enabled = true;

    private String resetToken;
    private LocalDateTime resetTokenExpiry;

    public Employee( ) {
    }


    public Employee(int empId, String empName, String empSalary, String empPassword, String empGender, String empProjects, List<String> empLanaguages, List<String> empClients, String empAddress, String role, String empEmail) {
        this.empId = empId;
        this.empName = empName;
        this.empSalary = empSalary;
        this.empPassword = empPassword;
        this.empGender = empGender;
        this.empProjects = empProjects;
        this.empLanaguages = empLanaguages;
        this.empClients = empClients;
        this.empAddress = empAddress;
        this.role = role;
        this.empEmail = empEmail;
    }

    // This constructor should actually assign the values
    public Employee(int id,String name, String role) {
        this.empId = id;
        this.empName = name;
        this.empProjects = role;

    }


    public int getEmpId() {
        return empId;
    }

    public void setEmpId(int empId) {
        this.empId = empId;
    }

    public String getEmpName() {
        return empName;
    }

    public void setEmpName(String empName) {
        this.empName = empName;
    }

    public String getEmpSalary() {
        return empSalary;
    }

    public void setEmpSalary(String empSalary) {
        this.empSalary = empSalary;
    }

    public String getEmpPassword() {
        return empPassword;
    }

    public void setEmpPassword(String empPassword) {
        this.empPassword = empPassword;
    }

    public String getEmpGender() {
        return empGender;
    }

    public void setEmpGender(String empGender) {
        this.empGender = empGender;
    }

    public String getEmpProjects() {
        return empProjects;
    }

    public void setEmpProjects(String empProjects) {
        this.empProjects = empProjects;
    }

    public List<String> getEmpLanaguages() {
        return empLanaguages;
    }

    public void setEmpLanaguages(List<String> empLanaguages) {
        this.empLanaguages = empLanaguages;
    }

    public List<String> getEmpClients() {
        return empClients;
    }

    public void setEmpClients(List<String> empClients) {
        this.empClients = empClients;
    }

    public String getEmpAddress() {
        return empAddress;
    }

    public void setEmpAddress(String empAddress) {
        this.empAddress = empAddress;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getEmpEmail() {
        return empEmail;
    }

    public void setEmpEmail(String empEmail) {
        this.empEmail = empEmail;
    }

    public boolean isEnabled() {
        return enabled;
    }

    public void setEnabled(boolean enabled) {
        this.enabled = enabled;
    }

    public String getResetToken() {
        return resetToken;
    }

    public void setResetToken(String resetToken) {
        this.resetToken = resetToken;
    }

    public LocalDateTime getResetTokenExpiry() {
        return resetTokenExpiry;
    }

    public void setResetTokenExpiry(LocalDateTime resetTokenExpiry) {
        this.resetTokenExpiry = resetTokenExpiry;
    }


}