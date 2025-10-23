import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class Testyc0JMOfN {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-3, 2));
        
        // Test zero
        assertEquals(7, calculator.add(7, 0));
        assertEquals(4, calculator.add(0, 4));
        
        // Test both zeros
        assertEquals(0, calculator.add(0, 0));
        
        // Test two negative numbers
        assertEquals(-8, calculator.add(-3, -5));
    }
}