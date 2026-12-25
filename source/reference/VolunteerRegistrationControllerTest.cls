@IsTest
private class VolunteerRegistrationControllerTest {
    @IsTest static void requiresLastName() {
        VolunteerRegistrationController ctrl = new VolunteerRegistrationController();
        ctrl.registerVolunteer();
        System.assertEquals(ApexPages.Severity.ERROR, ApexPages.getMessages()[0].getSeverity());
    }
    @IsTest static void createsSyntheticContact() {
        VolunteerRegistrationController ctrl = new VolunteerRegistrationController();
        ctrl.firstName = 'Sample'; ctrl.lastName = 'Volunteer'; ctrl.email = 'volunteer@example.invalid';
        Test.startTest();
        ctrl.registerVolunteer();
        Test.stopTest();
        System.assertEquals(1, [SELECT count() FROM Contact WHERE Email = 'volunteer@example.invalid']);
    }
}
