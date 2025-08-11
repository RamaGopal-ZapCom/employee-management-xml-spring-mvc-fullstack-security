package in.zapcom.employee.controller;

import in.zapcom.employee.model.Employee;
import in.zapcom.employee.model.resposne.EmployeeResponse;
import in.zapcom.employee.service.EmployeeService;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.security.Principal;
import java.util.List;
import java.util.Optional;

/**
 * Created by Rama Gopal
 * Project Name - employee-management-xml-spring-mvc
 */

@Controller
public class EmployeeController {

    private final EmployeeService employeeService;
    private final BCryptPasswordEncoder passwordEncoder;

    public EmployeeController(EmployeeService employeeService, BCryptPasswordEncoder passwordEncoder) {
        this.employeeService = employeeService;
        this.passwordEncoder = passwordEncoder;
    }


    @GetMapping("/user/register")
    public String showRegister() {
        return "EmployeeRegister";
    }

    @PostMapping("/user/save")
    public String createEmployee(
            @ModelAttribute("employee") Employee employee,
            Model model
    ) {
        EmployeeResponse employeeResponse = employeeService.createEmployee(employee);
        model.addAttribute("message", employeeResponse);
        return "EmployeeRegister";
    }


    @GetMapping("/getAllEmployees")
    public String getAllEmployees(Model model) {
        List<Employee> employeeList = employeeService.getAllEmployees();
        System.out.println("Employees fetched: " + employeeList.size());
        model.addAttribute("employees", employeeList);
        return "EmployeeListForUser"; // JSP page to display list
    }

    @GetMapping("/admin/employee/{id}")
    public String getEmployeeById(@PathVariable int id, Model model) {
        Employee emp = employeeService.getEmployeeById(id);
        model.addAttribute("employee", emp);
        return "EmployeeView"; // JSP page to display one employee
    }

    @GetMapping("/admin/employee/edit/{id}")
    public String showEditForm(@PathVariable int id, Model model) {
        Employee emp = employeeService.getEmployeeById(id);
        model.addAttribute("employee", emp);
        return "EmployeeEdit"; // JSP form
    }


    @PostMapping("/admin/employee/update")
    public String updateEmployee(@ModelAttribute Employee employee) {
        employeeService.updateEmployee(employee);
        return "redirect:/employees";
    }


    @GetMapping("/admin/employee/delete/{id}")
    public String deleteEmployee(@PathVariable int id) {
        employeeService.deleteEmployee(id);
        return "redirect:/employees";
    }

    @GetMapping("/login")
    public String loginPage() {
        return "login"; // loads login.jsp
    }

    @PostMapping("/login")
    public String processLogin(@RequestParam String username,
                               @RequestParam String password,
                               HttpSession session,
                               RedirectAttributes redirectAttributes) {
        if (employeeService.validateUser(username, password)) {
            String role = employeeService.getUserRole(username);

            // Store user info in session if needed
            session.setAttribute("username", username);
            session.setAttribute("role", role);

            if ("ROLE_ADMIN".equalsIgnoreCase(role)) {
                return "redirect:/dashboard/admin";
            } else if ("ROLE_USER".equalsIgnoreCase(role)) {
                return "redirect:/dashboard/user";
            } else {
                redirectAttributes.addFlashAttribute("error", "Unknown role");
                return "redirect:/login";
            }
        } else {
            redirectAttributes.addFlashAttribute("error", "Invalid credentials");
            return "redirect:/login";
        }
    }

    @GetMapping("/access-denied")
    public String accessDeniedPage() {
        return "access-denied";  // JSP/Thymeleaf page to display 403 error nicely
    }

    @GetMapping("/login-error")
    public String loginErrorPage(Model model) {
        // This page can read the flash attribute or error param to show login failure
        return "login-error";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login?logout=true";
    }


    //new api
/*    @PostMapping("/login")
    public String processLogin(@RequestParam String username,
                               @RequestParam String password,
                               HttpSession session,
                               Model model) {
        boolean isValid = employeeService.validateUser(username, password);
        if (isValid) {
            // load employee and add to session
            employeeService.findByName(username).ifPresent(e -> session.setAttribute("currentUser", e));
            return "redirect:/admin/employees";
        } else {
            model.addAttribute("error", "Invalid credentials");
            return "login";
        }
    }*/

    // --- Profile ---
    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        Object obj = session.getAttribute("currentUser");
        if (obj == null) {
            return "redirect:/login";
        }
        model.addAttribute("employee", obj);
        return "profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute Employee employee,
                                HttpSession session) {
        // Only allow the logged in user to update their own profile check id matches
        Object obj = session.getAttribute("currentUser");
        if (obj == null) return "redirect:/login";
        Employee current = (Employee) obj;
        if (current.getEmpId() != employee.getEmpId()) return "redirect:/forbidden";

        employeeService.updateEmployee(employee);
        // refresh session
        employeeService.findByEmpId(employee.getEmpId()).ifPresent(e -> session.setAttribute("currentUser", e));
        return "redirect:/profile";
    }

    // --- Role-based: in each admin action check role from session (simple approach)
 /*   @GetMapping("/admin/employee/delete/{id}")
    public String deleteEmployee(@PathVariable int id, HttpSession session) {
        Employee current = (Employee) session.getAttribute("currentUser");
        if (current == null || !"admin".equalsIgnoreCase(current.getRole())) {
            return "redirect:/forbidden";
        }
        employeeService.deleteEmployee(id);
        return "redirect:/admin/employees";
    }
*/
    // --- Search + pagination for employee list ---
    @GetMapping("/admin/all/employees")
    public String getAllEmployees(
            @RequestParam(value = "q", required = false) String q,
            @RequestParam(value = "page", defaultValue = "1") int page,
            @RequestParam(value = "size", defaultValue = "10") int size,
            Model model) {

        List<Employee> list;
        int total;
        if (q != null && !q.isEmpty()) {
            list = employeeService.search(q, page, size);
            total = employeeService.countSearch(q);
        } else {
            list = employeeService.findAllPaged(page, size);
            total = employeeService.countAll();
        }

        model.addAttribute("employees", list);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", (int) Math.ceil((double) total / size));
        model.addAttribute("q", q);
        return "EmployeeList";
    }

    // --- CSV Export ---
    @GetMapping("/admin/employees/export")
    public void exportCsv(HttpServletResponse response,
                          HttpSession session) throws IOException {
        Employee current = (Employee) session.getAttribute("currentUser");
        if (current == null || !"admin".equalsIgnoreCase(current.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }
        String filename = "employees.csv";
        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + filename + "\"");

        List<Employee> all = employeeService.findAllPaged(1, employeeService.countAll()); // or a dedicated findAll
        try (org.apache.commons.csv.CSVPrinter csv = new org.apache.commons.csv.CSVPrinter(response.getWriter(),
                org.apache.commons.csv.CSVFormat.DEFAULT.withHeader("ID", "Name", "Email", "Role", "Projects"))) {
            for (Employee e : all) {
                csv.printRecord(e.getEmpId(), e.getEmpName(), e.getEmpEmail(), e.getRole(), e.getEmpProjects());
            }
        }
    }

    // --- Forgot password: request reset ---
    @GetMapping("/forgot")
    public String forgotPage() {
        return "forgot";
    }

    @PostMapping("/forgot")
    public String processForgot(@RequestParam String email, Model model) {
        Optional<Employee> opt = employeeService.findByEmail(email);
        if (opt.isPresent()) {
            String token = java.util.UUID.randomUUID().toString();
            employeeService.createResetToken(email, token);
            // TODO: send email to user with link: /reset?token=...
            model.addAttribute("message", "Reset link sent to your email (dev: token=" + token + ")");
        } else {
            model.addAttribute("error", "No account associated with that email");
        }
        return "forgot";
    }

    // --- Reset page ---
    @GetMapping("/reset")
    public String resetPage(@RequestParam String token, Model model) {
        Optional<Employee> opt = employeeService.findByResetToken(token);
        if (!opt.isPresent()) {
            model.addAttribute("error", "Invalid or expired reset token");
            return "reset";
        }
        model.addAttribute("token", token);
        return "reset";
    }

    @PostMapping("/reset")
    public String processReset(@RequestParam String token, @RequestParam String password, Model model) {
        Optional<Employee> opt = employeeService.findByResetToken(token);
        if (!opt.isPresent()) {
            model.addAttribute("error", "Invalid or expired token");
            return "reset";
        }
        Employee e = opt.get();
        employeeService.updatePassword(e.getEmpId(), password); // service encodes
        // clear token
        //employeeService.saveResetToken(e.getEmpId(), null, null); // add method or use dao
        model.addAttribute("message", "Password reset. Please login.");
        return "login";
    }


    @GetMapping("/dashboard/admin")
    public String adminDashboard(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String username = auth.getName(); // logged-in user's email

        model.addAttribute("username", username);
        model.addAttribute("role", "ADMIN");
        return "dashboard-admin"; // JSP name
    }

    @GetMapping("/dashboard/user")
    public String userDashboard(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String username = auth.getName();

        model.addAttribute("username", username);
        model.addAttribute("role", "USER");
        return "dashboard-user"; // JSP name
    }


}


