package ma.ensa.smartcampus;

import javafx.application.Application;
import javafx.geometry.Insets;
import javafx.scene.Scene;
import javafx.scene.control.*;
import javafx.scene.layout.*;
import javafx.stage.Stage;

import java.net.http.*;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

public class MainApp extends Application {
    private String auth = null;
    private final String API = "http://127.0.0.1:8000/api";
    private final TextArea output = new TextArea();

    @Override
    public void start(Stage stage) {
        TextField email = new TextField("sara@ensa.ac.ma");
        PasswordField password = new PasswordField();
        password.setText("student123");
        Button login = new Button("Se connecter");
        login.setOnAction(e -> doLogin(email.getText(), password.getText()));

        Button myGrades = new Button("Mes notes");
        myGrades.setOnAction(e -> get("/grades"));

        Button announcements = new Button("Annonces");
        announcements.setOnAction(e -> get("/announcements"));

        VBox root = new VBox(10,
                new Label("SmartCampus Express - Étudiant"),
                new HBox(10, new Label("Email:"), email, new Label("Mot de passe:"), password, login),
                new HBox(10, myGrades, announcements),
                output
        );
        root.setPadding(new Insets(12));
        output.setPrefRowCount(20);

        stage.setScene(new Scene(root, 900, 600));
        stage.setTitle("SmartCampus Express");
        stage.show();
    }

    private void doLogin(String email, String pass) {
        try {
            HttpClient client = HttpClient.newHttpClient();
            HttpRequest req = HttpRequest.newBuilder()
                    .uri(URI.create(API + "/login"))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString("{"email":""+email+"","password":""+pass+""}"))
                    .build();
            HttpResponse<String> res = client.send(req, HttpResponse.BodyHandlers.ofString());
            if (res.statusCode() == 200) {
                auth = Base64.getEncoder().encodeToString((email+":"+pass).getBytes(StandardCharsets.UTF_8));
                output.setText("Connexion réussie. Vous pouvez consulter vos notes et annonces.");
            } else {
                output.setText("Échec connexion: " + res.body());
            }
        } catch (Exception ex) {
            output.setText("Erreur: " + ex.getMessage());
        }
    }

    private void get(String path) {
        if (auth == null) { output.setText("Veuillez vous connecter."); return; }
        try {
            HttpClient client = HttpClient.newHttpClient();
            HttpRequest req = HttpRequest.newBuilder()
                    .uri(URI.create(API + path))
                    .header("Authorization", "Basic " + auth)
                    .build();
            HttpResponse<String> res = client.send(req, HttpResponse.BodyHandlers.ofString());
            output.setText(res.body());
        } catch (Exception ex) {
            output.setText("Erreur: " + ex.getMessage());
        }
    }

    public static void main(String[] args) { launch(); }
}