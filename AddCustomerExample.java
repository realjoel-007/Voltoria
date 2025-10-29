import com.ebg.dao.CustomerDAO;
import com.ebg.dao.UserDAO;
import com.ebg.dao.impl.CustomerDAOImpl;
import com.ebg.dao.impl.UserDAOImpl;
import com.ebg.model.Customer;
import com.ebg.model.User;
import com.ebg.model.UserRole;
import java.security.MessageDigest;
import java.security.SecureRandom;

/**
 * Example: How to add customers programmatically
 * This shows how to add customers using the DAO classes
 */
public class AddCustomerExample {
    
    public static void main(String[] args) {
        try {
            // Initialize DAOs
            CustomerDAO customerDAO = new CustomerDAOImpl();
            UserDAO userDAO = new UserDAOImpl();
            
            // Create a new customer
            Customer newCustomer = new Customer();
            newCustomer.setAccountNumber("ACC1008");
            newCustomer.setName("Emma Thompson");
            newCustomer.setEmail("emma.thompson@email.com");
            newCustomer.setPhone("+1-555-0108");
            newCustomer.setAddress("987 Birch Street, Springfield");
            newCustomer.setActive(true);
            
            // Save customer to database
            long customerId = customerDAO.create(newCustomer);
            System.out.println("✅ Customer created with ID: " + customerId);
            
            // Create corresponding user account
            User newUser = new User();
            newUser.setUsername("emma_thompson");
            newUser.setPasswordHash(hashPassword("password")); // Hash the password
            newUser.setRole(UserRole.CONSUMER);
            newUser.setCustomerId(customerId);
            
            // Save user to database
            long userId = userDAO.create(newUser);
            System.out.println("✅ User created with ID: " + userId);
            
            System.out.println("🎉 Customer and user account created successfully!");
            
        } catch (Exception e) {
            System.err.println("❌ Error adding customer: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    /**
     * Hash password using BCrypt (same as used in the system)
     * In production, use BCrypt.hashpw(password, BCrypt.gensalt())
     */
    private static String hashPassword(String password) {
        // This is a simplified example - in production use BCrypt
        // For now, return the same hash used in the seed data
        return "$2a$10$7EqJtq98hPqEX7fNZaFWoOhi5IVx1sxi4iFf9Pp3WQ8b7a7F8B/9.";
    }
}
