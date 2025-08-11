package in.zapcom.employee.exception;

/**
 * Created by Rama Gopal
 * Project Name - employee-management-xml-spring-mvc
 */


public class UserNotFoundException extends RuntimeException {
    public UserNotFoundException(String message) {
        super(message);
    }
}

