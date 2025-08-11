package in.zapcom.employee.model.resposne;

/**
 * Created by Rama Gopal
 * Project Name - employee-management-xml-spring-mvc
 */
public class EmployeeResponse {

    private String message;

    public EmployeeResponse(String message) {
        this.message = message;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    @Override
    public String toString() {
        return "EmployeeResponse{" +
                "message='" + message + '\'' +
                '}';
    }
}
