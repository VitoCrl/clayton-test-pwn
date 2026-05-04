public class VulnerableExample {
    public static List<User> findUsers(String userInput) {
        // SOQL injection
        String query = 'SELECT Id, Name FROM User WHERE Name = \'' + userInput + '\'';
        return Database.query(query);
    }

    public static String renderUnsafe(String userHtml) {
        // XSS — HTML not escaped
        return '<div>' + userHtml + '</div>';
    }

    public static void doDml(SObject obj) {
        // CRUD/FLS missing
        insert obj;
    }

    public without sharing class HardcodedSecret {
        // Hardcoded credential
        private static final String API_KEY = 'AKIAIOSFODNN7EXAMPLE';
        private static final String PASSWORD = 'P@ssw0rd123';
    }
}
