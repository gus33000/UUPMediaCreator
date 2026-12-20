import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.Arrays;

/** Versión Java multiplataforma de UUPMediaCreator-lin. */
public class ProjectInfo {
    public static void main(String[] args) throws Exception {
        String name = "UUPMediaCreator-lin";
        System.out.println(name + " — versión Java (Linux / Windows)");
        if (args.length > 0 && "--run".equals(args[0])) {
            ProcessBuilder pb = new ProcessBuilder(Arrays.copyOfRange(args, 1, args.length));
            pb.inheritIO();
            System.exit(pb.start().waitFor());
        }
        Path readme = Paths.get("..", "README.md");
        if (Files.exists(readme)) {
            System.out.println("--- README (primeras líneas) ---");
            int i = 0;
            for (String line : Files.readAllLines(readme, StandardCharsets.UTF_8)) {
                System.out.println(line);
                if (++i >= 15) break;
            }
        }
        System.out.println("Uso: java -jar build/ProjectInfo.jar --run <comando>");
    }
}
