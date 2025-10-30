import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionToFile {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção de divisão por zero
            int result = 10 / 0;
        } catch (ArithmeticException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String fileName = generateRandomFileName();
            
            // Salvando a mensagem da exceção em um arquivo
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção capturada: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                // Escrevendo o stack trace no arquivo
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao salvar a exceção no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        Random random = new Random();
        
        // Gerando um nome aleatório com 10 caracteres
        for (int i = 0; i < 10; i++) {
            fileName.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        // Adicionando extensão .txt
        fileName.append(".txt");
        
        return fileName.toString();
    }
}