package in.zapcom.employee.exception;

/**
 * Created by Rama Gopal
 * Project Name - employee-management-xml-spring-mvc
 */

public class DuplicateUserException extends RuntimeException {
    public DuplicateUserException(String message) {
        super(message);
    }
}

