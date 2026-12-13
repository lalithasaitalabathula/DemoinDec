public class AccCntrl {
    public static void fetchCon(){
    List<Account> accountsWithContacts = [
    SELECT Id, Name, Phone, Industry,
           (SELECT Id, FirstName, LastName, Email, Phone FROM Contacts)
    FROM Account
    LIMIT 200
];

for (Account acc : accountsWithContacts) {
    System.debug('Account: ' + acc.Name);
    for (Contact con : acc.Contacts) {
        System.debug('  Contact: ' + con.FirstName + ' ' + con.LastName);
    }
}
    }
}