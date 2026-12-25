// New reference implementation, NOT recovered 2020 Apex.
// Internal authenticated users only. Requires Contact create and field access.
public with sharing class VolunteerRegistrationController {
    public String firstName { get; set; }
    public String lastName { get; set; }
    public String email { get; set; }
    public PageReference registerVolunteer() {
        if (String.isBlank(lastName)) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Last name is required.'));
            return null;
        }
        try {
            Contact volunteer = new Contact(FirstName=firstName, LastName=lastName.trim(), Email=email);
            insert as user volunteer;
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Volunteer contact created.'));
            firstName = null; lastName = null; email = null;
        } catch (DmlException e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Unable to create contact. Check access and required fields.'));
        }
        return null;
    }
}
